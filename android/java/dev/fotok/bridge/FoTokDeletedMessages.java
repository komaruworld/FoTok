package dev.fotok.bridge;

import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.Application;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import android.widget.TextView;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

/** Stores message snapshots so recalled messages can retain their original content. */
public final class FoTokDeletedMessages {
  private static final String TAG = "FoTokDeletedMessages";
  private static final String DATABASE_NAME = "fotok_deleted_messages.db";
  private static final String DATABASE_DIRECTORY = "fotok_deleted";
  private static final String MEDIA_DIRECTORY = "media";
  private static final String PREFS_NAME = "fotok";
  private static final String PREF_ENABLED = "fotok.deleted.enabled";
  private static final String PREF_RETENTION = "fotok.deleted.retention_days";
  private static final String PREF_CACHE_STICKERS = "fotok.deleted.cache_stickers";
  private static final String PREF_CACHE_VOICE = "fotok.deleted.cache_voice";
  private static final int DEFAULT_RETENTION_DAYS = 30;
  private static final int STAGING_RETENTION_DAYS = 90;
  private static final int MAX_MEMORY_SNAPSHOTS = 1024;
  private static final long MAX_STICKER_BYTES = 8L * 1024L * 1024L;
  private static final long MAX_VOICE_BYTES = 64L * 1024L * 1024L;
  private static final long MAX_MEDIA_CACHE_BYTES = 256L * 1024L * 1024L;
  private static final int MAX_STICKER_PREVIEW_DP = 64;
  private static final int LEGACY_IMAGE_MESSAGE_TYPE = 0x2;
  private static final int LEGACY_AUDIO_MESSAGE_TYPE = 0x3;
  private static final int LEGACY_VIDEO_MESSAGE_TYPE = 0x4;
  private static final int LEGACY_STICKER_MESSAGE_TYPE = 0x5;
  private static final int HELLO_STICKER_MESSAGE_TYPE = 0xf;
  private static final int TEMPLATE_IMAGE_MESSAGE_TYPE = 0x709;
  private static final int TEMPLATE_PICTURE_MESSAGE_TYPE = 0x70a;
  private static final int TEMPLATE_VIDEO_MESSAGE_TYPE = 0x70b;
  private static final int TEMPLATE_STICKER_MESSAGE_TYPE = 0x70d;
  private static final int TEMPLATE_SHARED_VIDEO_MESSAGE_TYPE = 0x711;
  private static final int TEMPLATE_AUDIO_MESSAGE_TYPE = 0x715;
  private static final int STICKER_MESSAGE_TYPE = 0x2712;
  private static final int IMAGE_MESSAGE_TYPE = 0x2713;
  private static final int VIDEO_MESSAGE_TYPE = 0x2714;
  private static final int AUDIO_MESSAGE_TYPE = 0x2716;
  private static final int GSDK_AUDIO_MESSAGE_TYPE = 0x271b;
  private static final int RECALL_MESSAGE_TYPE = 0xc365;
  private static final String LEGACY_PREVIEW_MARKER = "\n↳ ";
  private static final String PREVIEW_MARKER = "\n\u2063";
  private static final String TEXT_PREVIEW_PREFIX = "↳ ";

  private static final ExecutorService DATABASE_EXECUTOR = Executors.newSingleThreadExecutor();
  private static final ExecutorService MEDIA_EXECUTOR = Executors.newSingleThreadExecutor();
  private static final ConcurrentHashMap<String, Snapshot> MEMORY =
      new ConcurrentHashMap<String, Snapshot>();
  private static final ConcurrentHashMap<String, Boolean> MEDIA_DOWNLOADS =
      new ConcurrentHashMap<String, Boolean>();
  private static final ConcurrentHashMap<String, StickerBinding> STICKER_BINDINGS =
      new ConcurrentHashMap<String, StickerBinding>();

  private static volatile Context context;
  private static volatile boolean mainProcess;
  private static volatile SQLiteDatabase database;
  private static volatile MediaPlayer mediaPlayer;
  private static volatile String cachedAccountUid;
  private static volatile long cachedAccountAtMs;

  private FoTokDeletedMessages() {}

  /** Initializes process-local state and schedules retention cleanup. */
  public static void init(Context inputContext) {
    if (inputContext == null) {
      return;
    }
    Context applicationContext = inputContext.getApplicationContext();
    context = applicationContext != null ? applicationContext : inputContext;
    mainProcess = isMainProcess(context);
    if (!mainProcess || !isEnabled(context)) {
      return;
    }
    DATABASE_EXECUTOR.execute(WorkerTask.prune());
  }

  /** Queue a copy before the host can replace its contents during recall. */
  public static void observe(Object message) {
    try {
      Context currentContext = context;
      if (message == null || !mainProcess || currentContext == null || !isEnabled(currentContext)) {
        return;
      }
      String account = currentAccountUid();
      if (account != null) {
        FoTokMessageJson.submitArchive(DATABASE_EXECUTOR, account, message);
      }
    } catch (Throwable error) {
      Log.w(TAG, "Unable to observe direct message", error);
    }
  }

  static void processOnWorker(Object message, String account) {
    Context currentContext = context;
    if (currentContext == null || !isEnabled(currentContext) || !mainProcess) {
      return;
    }
    MessageIdentity identity = MessageIdentity.from(message, account);
    if (identity == null) {
      return;
    }
    int type = intValue(invoke(message, "getMsgType"));
    boolean recalled = type == RECALL_MESSAGE_TYPE
        || booleanValue(invoke(message, "isRecalled"))
        || booleanValue(invoke(message, "isDeleted"));
    try {
      if (type != RECALL_MESSAGE_TYPE) {
        capture(message, identity);
      }
    } finally {
      if (recalled) {
        persistRecall(identity);
      }
    }
  }

  private static void capture(Object message, MessageIdentity identity) {
    Snapshot snapshot = Snapshot.from(message, identity);
    if (snapshot == null || snapshot.messageType == RECALL_MESSAGE_TYPE) {
      return;
    }

    if (MEMORY.size() >= MAX_MEMORY_SNAPSHOTS) {
      MEMORY.clear();
    }
    Snapshot existing = MEMORY.putIfAbsent(snapshot.cacheKey(), snapshot);
    if (existing != null) {
      if (snapshot.payloadJson.length() <= existing.payloadJson.length()) {
        return;
      }
      if (existing.localRelativePath != null && snapshot.localRelativePath == null) {
        snapshot =
            snapshot.withCachedMedia(
                existing.localRelativePath, existing.mimeType, existing.byteCount);
      }
      if (!MEMORY.replace(snapshot.cacheKey(), existing, snapshot)) {
        return;
      }
    }

    // Already on the database executor. Re-enqueuing would let recalls overtake saves.
    persist(snapshot);
  }

  /** Marks the matching snapshot as recalled before TikTok deletes its own row. */
  public static void markRecalled(Object message) {
    Context currentContext = context;
    if (currentContext == null || !isEnabled(currentContext) || !mainProcess) {
      return;
    }
    MessageIdentity identity = MessageIdentity.from(message, currentAccountUid());
    if (identity == null) {
      return;
    }
    DATABASE_EXECUTOR.execute(WorkerTask.recall(identity));
  }

  /** Adds a subdued original preview to TikTok's stock recalled-message row. */
  public static void bindRecall(TextView textView, Object message) {
    try {
      bindRecallInternal(textView, message);
    } catch (Throwable error) {
      Log.w(TAG, "Unable to bind recalled message", error);
    }
  }

  private static void bindRecallInternal(TextView textView, Object message) {
    if (textView == null || message == null) {
      return;
    }
    Context currentContext = context;
    if (currentContext == null || !isEnabled(currentContext) || !mainProcess) {
      return;
    }
    clearStickerPreview(textView);
    MessageIdentity identity = MessageIdentity.from(message, currentAccountUid());
    if (identity == null) {
      return;
    }

    Snapshot snapshot = MEMORY.get(identity.cacheKey());
    if (snapshot == null) {
      snapshot = findSnapshot(identity);
      if (snapshot != null) {
        MEMORY.put(snapshot.cacheKey(), snapshot);
      }
    }
    if (snapshot != null && "sticker".equals(snapshot.mediaKind)) {
      discardInvalidStickerMedia(snapshot);
    }
    if (snapshot != null
        && "sticker".equals(snapshot.mediaKind)
        && resolveRelativeMedia(snapshot.localRelativePath) == null) {
      Snapshot storedSnapshot = findSnapshot(identity);
      if (storedSnapshot != null
          && resolveRelativeMedia(storedSnapshot.localRelativePath) != null) {
        snapshot = storedSnapshot;
        MEMORY.put(snapshot.cacheKey(), snapshot);
      }
    }
    if (snapshot != null
        && "sticker".equals(snapshot.mediaKind)
        && resolveRelativeMedia(snapshot.localRelativePath) == null) {
      snapshot = enrichRecalledSticker(message, identity, snapshot, currentContext);
    }
    if (snapshot == null) {
      Log.d(TAG, "No recalled snapshot for " + diagnosticKey(identity));
      return;
    }
    if (snapshot.preview.length() == 0) {
      return;
    }

    CharSequence stockText = textView.getText();
    SpannableStringBuilder display = new SpannableStringBuilder();
    if (stockText != null) {
      display.append(stockText);
      String existingText = display.toString();
      int oldPreviewStart =
          Math.max(
              existingText.lastIndexOf(PREVIEW_MARKER),
              existingText.lastIndexOf(LEGACY_PREVIEW_MARKER));
      if (oldPreviewStart >= 0) {
        display.delete(oldPreviewStart, display.length());
      }
    }
    BitmapDrawable stickerPreview = stickerPreviewDrawable(textView, snapshot);
    int previewStart;
    if (stickerPreview == null) {
      display.append(PREVIEW_MARKER);
      previewStart = display.length();
      display.append(TEXT_PREVIEW_PREFIX).append(limitPreview(snapshot.preview));
    } else {
      previewStart = 0;
    }
    int previewEnd = display.length();

    int currentColor = textView.getCurrentTextColor();
    int mutedColor = (currentColor & 0x00ffffff) | 0x99000000;
    display.setSpan(
        new ForegroundColorSpan(mutedColor), 0, previewEnd, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
    if (snapshot.canOpen()) {
      display.setSpan(
          new OpenSpan(snapshot, mutedColor),
          previewStart,
          previewEnd,
          Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
      textView.setMovementMethod(LinkMovementMethod.getInstance());
      textView.setLinksClickable(true);
    }
    textView.setMaxLines(5);
    textView.setText(display);
    if (stickerPreview != null) {
      applyStickerPreview(textView, stickerPreview);
      reserveStickerPreviewSpace(textView, stickerPreview);
    }
    if (stickerPreview == null
        && "sticker".equals(snapshot.mediaKind)
        && snapshot.shouldCacheMedia(currentContext)) {
      watchSticker(textView, message, snapshot, display.toString());
    }
  }

  private static Snapshot enrichRecalledSticker(
      Object message, MessageIdentity identity, Snapshot snapshot, Context currentContext) {
    Snapshot recalledSnapshot = Snapshot.from(message, identity);
    Snapshot enrichedSnapshot = snapshot;
    if (recalledSnapshot != null && !recalledSnapshot.urls.isEmpty()) {
      enrichedSnapshot = snapshot.withRemoteMedia(recalledSnapshot);
      if (enrichedSnapshot != snapshot) {
        MEMORY.put(enrichedSnapshot.cacheKey(), enrichedSnapshot);
        DATABASE_EXECUTOR.execute(WorkerTask.mediaMetadata(enrichedSnapshot));
      }
    }
    scheduleMediaCache(enrichedSnapshot, currentContext);
    return enrichedSnapshot;
  }

  private static void discardInvalidStickerMedia(Snapshot snapshot) {
    File stickerFile = resolveRelativeMedia(snapshot.localRelativePath);
    if (stickerFile == null) {
      return;
    }
    BitmapFactory.Options bounds = new BitmapFactory.Options();
    bounds.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(stickerFile.getAbsolutePath(), bounds);
    if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
      stickerFile.delete();
    }
  }

  private static BitmapDrawable stickerPreviewDrawable(TextView textView, Snapshot snapshot) {
    if (!"sticker".equals(snapshot.mediaKind)) {
      return null;
    }
    File stickerFile = resolveRelativeMedia(snapshot.localRelativePath);
    if (stickerFile == null) {
      return null;
    }

    BitmapFactory.Options bounds = new BitmapFactory.Options();
    bounds.inJustDecodeBounds = true;
    BitmapFactory.decodeFile(stickerFile.getAbsolutePath(), bounds);
    if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
      return null;
    }

    float density = textView.getResources().getDisplayMetrics().density;
    int maximumSize = Math.max(1, Math.round(MAX_STICKER_PREVIEW_DP * density));
    int sampleSize = 1;
    while (bounds.outWidth / sampleSize > maximumSize * 2
        || bounds.outHeight / sampleSize > maximumSize * 2) {
      sampleSize *= 2;
    }
    BitmapFactory.Options options = new BitmapFactory.Options();
    options.inSampleSize = sampleSize;
    Bitmap bitmap = BitmapFactory.decodeFile(stickerFile.getAbsolutePath(), options);
    if (bitmap == null || bitmap.getWidth() <= 0 || bitmap.getHeight() <= 0) {
      return null;
    }

    float scale =
        Math.min(
            1.0f,
            Math.min(
                maximumSize / (float) bitmap.getWidth(), maximumSize / (float) bitmap.getHeight()));
    int width = Math.max(1, Math.round(bitmap.getWidth() * scale));
    int height = Math.max(1, Math.round(bitmap.getHeight() * scale));
    BitmapDrawable drawable = new BitmapDrawable(textView.getResources(), bitmap);
    drawable.setBounds(0, 0, width, height);
    return drawable;
  }

  private static void clearStickerPreview(TextView textView) {
    Drawable[] drawables = textView.getCompoundDrawablesRelative();
    if (drawables[3] != null) {
      textView.setCompoundDrawablesRelative(drawables[0], drawables[1], drawables[2], null);
    }
    textView.setCompoundDrawablePadding(0);
    textView.setMinHeight(0);
  }

  private static void applyStickerPreview(TextView textView, BitmapDrawable stickerPreview) {
    Drawable[] drawables = textView.getCompoundDrawablesRelative();
    textView.setCompoundDrawablesRelative(drawables[0], drawables[1], drawables[2], stickerPreview);
    float density = textView.getResources().getDisplayMetrics().density;
    textView.setCompoundDrawablePadding(Math.max(1, Math.round(8.0f * density)));
  }

  private static void reserveStickerPreviewSpace(TextView textView, BitmapDrawable stickerPreview) {
    int previewHeight = stickerPreview.getBounds().height();
    float density = textView.getResources().getDisplayMetrics().density;
    int spacing = Math.max(1, Math.round(8.0f * density));
    int minimumHeight =
        textView.getPaddingTop()
            + textView.getLineHeight()
            + spacing
            + previewHeight
            + textView.getPaddingBottom();
    textView.setMinHeight(minimumHeight);

    View currentView = textView;
    for (int depth = 0; depth < 3; depth++) {
      ViewGroup.LayoutParams layoutParams = currentView.getLayoutParams();
      if (layoutParams != null && layoutParams.height != ViewGroup.LayoutParams.WRAP_CONTENT) {
        layoutParams.height = ViewGroup.LayoutParams.WRAP_CONTENT;
        currentView.setLayoutParams(layoutParams);
      }
      ViewParent parent = currentView.getParent();
      if (!(parent instanceof View)) {
        break;
      }
      currentView = (View) parent;
    }
    textView.requestLayout();
  }

  private static void watchSticker(
      TextView textView, Object message, Snapshot snapshot, String expectedText) {
    StickerBinding binding = new StickerBinding(textView, message, expectedText);
    STICKER_BINDINGS.put(snapshot.cacheKey(), binding);
    Snapshot latestSnapshot = MEMORY.get(snapshot.cacheKey());
    if (latestSnapshot != null
        && resolveRelativeMedia(latestSnapshot.localRelativePath) != null
        && STICKER_BINDINGS.remove(snapshot.cacheKey(), binding)) {
      textView.post(binding);
    }
  }

  private static void notifyStickerBinding(Snapshot snapshot) {
    StickerBinding binding = STICKER_BINDINGS.remove(snapshot.cacheKey());
    if (binding == null) {
      return;
    }
    TextView textView = binding.textView.get();
    if (textView != null) {
      textView.post(binding);
    }
  }

  private static void clearStickerBinding(String cacheKey) {
    STICKER_BINDINGS.remove(cacheKey);
  }

  public static boolean isEnabled(Context inputContext) {
    return preferences(inputContext).getBoolean(PREF_ENABLED, false);
  }

  public static int retentionDays(Context inputContext) {
    return preferences(inputContext).getInt(PREF_RETENTION, DEFAULT_RETENTION_DAYS);
  }

  public static String retentionLabel(Context inputContext) {
    int days = retentionDays(inputContext);
    if (days == 0) {
      return "Навсегда";
    }
    if (days == 7) {
      return "7 дней";
    }
    if (days == 90) {
      return "90 дней";
    }
    return "30 дней";
  }

  public static void setRetentionDays(Context inputContext, int days) {
    if (days != 0 && days != 7 && days != 30 && days != 90) {
      return;
    }
    preferences(inputContext).edit().putInt(PREF_RETENTION, days).apply();
    DATABASE_EXECUTOR.execute(WorkerTask.prune());
  }

  public static void clearCurrentAccount(Context inputContext) {
    init(inputContext);
    String accountUid = currentAccountUid();
    if (accountUid == null) {
      postToast("Не удалось определить текущий аккаунт");
      return;
    }
    FoTokArchiveTask.clear();
    DATABASE_EXECUTOR.execute(WorkerTask.clear(accountUid));
  }

  public static void exportTo(Context inputContext, Uri destination) {
    init(inputContext);
    if (destination == null) {
      return;
    }
    String accountUid = currentAccountUid();
    if (accountUid == null) {
      postToast("Не удалось определить текущий аккаунт");
      return;
    }
    DATABASE_EXECUTOR.execute(WorkerTask.export(accountUid, destination));
  }

  private static SharedPreferences preferences(Context inputContext) {
    Context resolved = inputContext != null ? inputContext : context;
    if (resolved == null) {
      throw new IllegalStateException("FoTok deleted-message context is unavailable");
    }
    return resolved.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
  }

  private static synchronized SQLiteDatabase database() {
    if (database != null && database.isOpen()) {
      return database;
    }
    Context currentContext = context;
    if (currentContext == null) {
      return null;
    }
    File directory = new File(currentContext.getNoBackupFilesDir(), DATABASE_DIRECTORY);
    if (!directory.exists() && !directory.mkdirs()) {
      Log.w(TAG, "Unable to create deleted-message database directory");
      return null;
    }
    File databaseFile = new File(directory, DATABASE_NAME);
    SQLiteDatabase opened = null;
    try {
      int openFlags =
          SQLiteDatabase.CREATE_IF_NECESSARY | SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
      opened = SQLiteDatabase.openDatabase(databaseFile.getPath(), null, openFlags);
      createArchiveSchema(opened);
      database = opened;
      Log.i(TAG, "Deleted-message database opened with WAL");
      return opened;
    } catch (Throwable error) {
      Log.e(TAG, "Unable to open deleted-message database", error);
      if (opened != null) {
        try {
          opened.close();
        } catch (Throwable closeError) {
          Log.w(TAG, "Unable to close failed database connection", closeError);
        }
      }
      database = null;
      return null;
    }
  }

  private static void createArchiveSchema(SQLiteDatabase opened) {
    opened.execSQL(
        "CREATE TABLE IF NOT EXISTS message_snapshots ("
            + "id INTEGER PRIMARY KEY,"
            + "account_uid TEXT NOT NULL,"
            + "conversation_id TEXT NOT NULL,"
            + "message_key TEXT NOT NULL,"
            + "server_message_id TEXT,"
            + "client_message_id TEXT,"
            + "sender_uid TEXT,"
            + "message_type INTEGER NOT NULL,"
            + "sent_at_ms INTEGER NOT NULL,"
            + "captured_at_ms INTEGER NOT NULL,"
            + "recalled_at_ms INTEGER,"
            + "payload_json TEXT NOT NULL,"
            + "preview TEXT NOT NULL,"
            + "media_kind TEXT,"
            + "remote_url TEXT,"
            + "local_relative_path TEXT,"
            + "mime_type TEXT,"
            + "byte_count INTEGER,"
            + "UNIQUE(account_uid, conversation_id, message_key))");
    opened.execSQL(
        "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_server "
            + "ON message_snapshots(account_uid, server_message_id, captured_at_ms DESC)");
    opened.execSQL(
        "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_recalled_at "
            + "ON message_snapshots(recalled_at_ms) WHERE recalled_at_ms IS NOT NULL");
    opened.execSQL(
        "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_staging "
            + "ON message_snapshots(captured_at_ms) WHERE recalled_at_ms IS NULL");
    opened.execSQL(
        "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_local_media "
            + "ON message_snapshots(local_relative_path) "
            + "WHERE local_relative_path IS NOT NULL");
  }

  private static void persist(Snapshot snapshot) {
    SQLiteDatabase currentDatabase = database();
    if (currentDatabase == null) {
      return;
    }
    ContentValues values = snapshot.toValues();
    currentDatabase.insertWithOnConflict(
        "message_snapshots", null, values, SQLiteDatabase.CONFLICT_IGNORE);
    ContentValues richerValues = snapshot.toValues();
    currentDatabase.update(
        "message_snapshots",
        richerValues,
        "account_uid=? AND conversation_id=? AND message_key=? "
            + "AND recalled_at_ms IS NULL AND length(payload_json) < ?",
        new String[] {
          snapshot.accountUid,
          snapshot.conversationId,
          snapshot.messageKey,
          String.valueOf(snapshot.payloadJson.length())
        });
    Context currentContext = context;
    if (currentContext != null
        && snapshot.shouldCacheMedia(currentContext)
        && !hasCachedMedia(currentDatabase, snapshot)) {
      scheduleMediaCache(snapshot, currentContext);
    }
  }

  private static void scheduleMediaCache(Snapshot snapshot, Context currentContext) {
    if (snapshot == null
        || currentContext == null
        || !snapshot.shouldCacheMedia(currentContext)
        || resolveRelativeMedia(snapshot.localRelativePath) != null) {
      return;
    }
    String taskKey = snapshot.cacheKey() + '\u0002' + sha256(snapshot.urls.toString());
    if (MEDIA_DOWNLOADS.putIfAbsent(taskKey, Boolean.TRUE) != null) {
      return;
    }
    try {
      MEDIA_EXECUTOR.execute(new MediaTask(snapshot, taskKey));
    } catch (RuntimeException ignored) {
      MEDIA_DOWNLOADS.remove(taskKey);
    }
  }

  private static boolean hasCachedMedia(SQLiteDatabase currentDatabase, Snapshot snapshot) {
    Cursor cursor = null;
    try {
      cursor =
          currentDatabase.query(
              "message_snapshots",
              new String[] {"local_relative_path"},
              "account_uid=? AND conversation_id=? AND message_key=?",
              new String[] {snapshot.accountUid, snapshot.conversationId, snapshot.messageKey},
              null,
              null,
              null,
              "1");
      if (!cursor.moveToFirst() || cursor.isNull(0)) {
        return false;
      }
      return resolveRelativeMedia(cursor.getString(0)) != null;
    } catch (Throwable ignored) {
      return false;
    } finally {
      if (cursor != null) {
        cursor.close();
      }
    }
  }

  private static void persistRecall(MessageIdentity identity) {
    SQLiteDatabase currentDatabase = database();
    if (currentDatabase == null) {
      return;
    }
    ContentValues values = new ContentValues();
    values.put("recalled_at_ms", System.currentTimeMillis());
    int updated =
        currentDatabase.update(
            "message_snapshots",
            values,
            "account_uid=? AND conversation_id=? AND message_key=?",
            new String[] {identity.accountUid, identity.conversationId, identity.messageKey});
    if (updated == 0 && identity.serverMessageId.length() > 0) {
      currentDatabase.update(
          "message_snapshots",
          values,
          "account_uid=? AND server_message_id=?",
          new String[] {identity.accountUid, identity.serverMessageId});
    }
  }

  private static void persistMediaMetadata(Snapshot snapshot) {
    SQLiteDatabase currentDatabase = database();
    if (currentDatabase == null) {
      return;
    }
    ContentValues values = new ContentValues();
    values.put("payload_json", snapshot.payloadJson);
    values.put("media_kind", snapshot.mediaKind);
    values.put("remote_url", snapshot.remoteUrl);
    int updated =
        currentDatabase.update(
            "message_snapshots",
            values,
            "account_uid=? AND conversation_id=? AND message_key=?",
            new String[] {snapshot.accountUid, snapshot.conversationId, snapshot.messageKey});
    if (updated == 0 && snapshot.serverMessageId.length() > 0) {
      currentDatabase.update(
          "message_snapshots",
          values,
          "account_uid=? AND server_message_id=?",
          new String[] {snapshot.accountUid, snapshot.serverMessageId});
    }
  }

  private static Snapshot findSnapshot(MessageIdentity identity) {
    SQLiteDatabase currentDatabase = database();
    if (currentDatabase == null) {
      return null;
    }
    Snapshot snapshot =
        querySnapshot(
            currentDatabase,
            "account_uid=? AND conversation_id=? AND message_key=?",
            new String[] {identity.accountUid, identity.conversationId, identity.messageKey});
    if (snapshot != null || identity.serverMessageId.length() == 0) {
      return snapshot;
    }
    return querySnapshot(
        currentDatabase,
        "account_uid=? AND server_message_id=?",
        new String[] {identity.accountUid, identity.serverMessageId});
  }

  private static Snapshot querySnapshot(
      SQLiteDatabase currentDatabase, String selection, String[] selectionArguments) {
    Cursor cursor = null;
    try {
      cursor =
          currentDatabase.query(
              "message_snapshots",
              Snapshot.COLUMNS,
              selection,
              selectionArguments,
              null,
              null,
              "captured_at_ms DESC",
              "1");
      return cursor.moveToFirst() ? Snapshot.fromCursor(cursor) : null;
    } catch (Throwable ignored) {
      return null;
    } finally {
      if (cursor != null) {
        cursor.close();
      }
    }
  }

  private static void prune() {
    SQLiteDatabase currentDatabase = database();
    Context currentContext = context;
    if (currentDatabase == null || currentContext == null) {
      return;
    }
    long now = System.currentTimeMillis();
    long stagingCutoff = now - STAGING_RETENTION_DAYS * 86_400_000L;
    int retention = retentionDays(currentContext);
    if (retention > 0) {
      long recalledCutoff = now - retention * 86_400_000L;
      currentDatabase.delete(
          "message_snapshots",
          "(recalled_at_ms IS NULL AND captured_at_ms < ?)"
              + " OR (recalled_at_ms IS NOT NULL AND recalled_at_ms < ?)",
          new String[] {String.valueOf(stagingCutoff), String.valueOf(recalledCutoff)});
    } else {
      currentDatabase.delete(
          "message_snapshots",
          "recalled_at_ms IS NULL AND captured_at_ms < ?",
          new String[] {String.valueOf(stagingCutoff)});
    }
    sweepOrphanMedia(currentDatabase);
  }

  private static void clearAccount(String accountUid) {
    SQLiteDatabase currentDatabase = database();
    if (currentDatabase == null) {
      return;
    }
    Cursor cursor = null;
    try {
      cursor =
          currentDatabase.query(
              "message_snapshots",
              new String[] {"local_relative_path"},
              "account_uid=? AND local_relative_path IS NOT NULL",
              new String[] {accountUid},
              null,
              null,
              null);
      while (cursor.moveToNext()) {
        deleteRelativeMedia(cursor.getString(0));
      }
    } finally {
      if (cursor != null) {
        cursor.close();
      }
    }
    currentDatabase.delete("message_snapshots", "account_uid=?", new String[] {accountUid});
    Iterator<Map.Entry<String, Snapshot>> iterator = MEMORY.entrySet().iterator();
    while (iterator.hasNext()) {
      if (accountUid.equals(iterator.next().getValue().accountUid)) {
        iterator.remove();
      }
    }
    postToast("Архив удалённых сообщений очищен");
  }

  private static void exportAccount(String accountUid, Uri destination) {
    Context currentContext = context;
    SQLiteDatabase currentDatabase = database();
    if (currentContext == null || currentDatabase == null) {
      return;
    }
    Cursor cursor = null;
    OutputStream output = null;
    BufferedWriter writer = null;
    try {
      output = currentContext.getContentResolver().openOutputStream(destination, "w");
      if (output == null) {
        throw new IOException("Unable to open export destination");
      }
      writer = new BufferedWriter(new OutputStreamWriter(output, StandardCharsets.UTF_8));
      writer.write("{\"schema\":\"fotok.deleted_messages.v1\",\"exported_at_ms\":");
      writer.write(String.valueOf(System.currentTimeMillis()));
      writer.write(",\"account_uid\":");
      writer.write(JSONObject.quote(accountUid));
      writer.write(",\"messages\":[");

      cursor =
          currentDatabase.query(
              "message_snapshots",
              Snapshot.COLUMNS,
              "account_uid=? AND recalled_at_ms IS NOT NULL",
              new String[] {accountUid},
              null,
              null,
              "sent_at_ms ASC, id ASC");
      boolean first = true;
      while (cursor.moveToNext()) {
        Snapshot snapshot = Snapshot.fromCursor(cursor);
        JSONObject entry = new JSONObject(snapshot.payloadJson);
        JSONObject archive = new JSONObject();
        archive.put("recalled_at_ms", snapshot.recalledAtMs);
        archive.put("media_kind", nullableJson(snapshot.mediaKind));
        archive.put("remote_url", nullableJson(snapshot.remoteUrl));
        archive.put(
            "cached",
            snapshot.localRelativePath != null
                && resolveRelativeMedia(snapshot.localRelativePath) != null);
        entry.put("archive", archive);
        if (!first) {
          writer.write(',');
        }
        first = false;
        writer.write(entry.toString());
      }
      writer.write("]}");
      writer.flush();
      postToast("JSON экспортирован");
    } catch (Throwable ignored) {
      postToast("Не удалось экспортировать JSON");
    } finally {
      if (cursor != null) {
        cursor.close();
      }
      closeQuietly(writer);
      closeQuietly(output);
    }
  }

  private static Object nullableJson(String value) {
    return value == null ? JSONObject.NULL : value;
  }

  private static void updateCachedMedia(
      Snapshot snapshot, String relativePath, String mimeType, long byteCount) {
    SQLiteDatabase currentDatabase = database();
    if (currentDatabase == null) {
      return;
    }
    ContentValues values = new ContentValues();
    values.put("local_relative_path", relativePath);
    values.put("mime_type", mimeType);
    values.put("byte_count", byteCount);
    int updated =
        currentDatabase.update(
            "message_snapshots",
            values,
            "account_uid=? AND conversation_id=? AND message_key=?",
            new String[] {snapshot.accountUid, snapshot.conversationId, snapshot.messageKey});
    if (updated == 0) {
      deleteRelativeMedia(relativePath);
      return;
    }
    Snapshot cached = snapshot.withCachedMedia(relativePath, mimeType, byteCount);
    MEMORY.put(cached.cacheKey(), cached);
    if ("sticker".equals(cached.mediaKind)) {
      notifyStickerBinding(cached);
    }
  }

  private static File mediaRoot() {
    Context currentContext = context;
    if (currentContext == null) {
      return null;
    }
    File databaseDirectory = new File(currentContext.getNoBackupFilesDir(), DATABASE_DIRECTORY);
    File root = new File(databaseDirectory, MEDIA_DIRECTORY);
    if (!root.exists() && !root.mkdirs()) {
      return null;
    }
    return root;
  }

  private static File resolveRelativeMedia(String relativePath) {
    if (relativePath == null || relativePath.length() == 0) {
      return null;
    }
    File root = mediaRoot();
    if (root == null) {
      return null;
    }
    try {
      File resolved = new File(root, relativePath).getCanonicalFile();
      String rootPath = root.getCanonicalPath() + File.separator;
      return resolved.getPath().startsWith(rootPath) && resolved.isFile() ? resolved : null;
    } catch (IOException ignored) {
      return null;
    }
  }

  private static void deleteRelativeMedia(String relativePath) {
    File file = resolveRelativeMedia(relativePath);
    if (file != null) {
      file.delete();
    }
  }

  private static void sweepOrphanMedia(SQLiteDatabase currentDatabase) {
    File root = mediaRoot();
    if (root == null) {
      return;
    }
    List<File> files = listFiles(root);
    for (File file : files) {
      String relative = relativePath(root, file);
      Cursor cursor = null;
      boolean referenced = false;
      try {
        cursor =
            currentDatabase.query(
                "message_snapshots",
                new String[] {"id"},
                "local_relative_path=?",
                new String[] {relative},
                null,
                null,
                null,
                "1");
        referenced = cursor.moveToFirst();
      } finally {
        if (cursor != null) {
          cursor.close();
        }
      }
      if (!referenced || file.getName().endsWith(".part")) {
        file.delete();
      }
    }
  }

  private static void trimMediaCache() {
    File root = mediaRoot();
    if (root == null) {
      return;
    }
    List<File> files = listFiles(root);
    long total = 0L;
    for (File file : files) {
      total += file.length();
    }
    if (total <= MAX_MEDIA_CACHE_BYTES) {
      return;
    }
    Collections.sort(
        files,
        new Comparator<File>() {
          @Override
          public int compare(File left, File right) {
            return Long.compare(left.lastModified(), right.lastModified());
          }
        });
    for (File file : files) {
      if (total <= MAX_MEDIA_CACHE_BYTES) {
        break;
      }
      long length = file.length();
      if (file.delete()) {
        total -= length;
      }
    }
  }

  private static List<File> listFiles(File root) {
    List<File> result = new ArrayList<File>();
    File[] children = root.listFiles();
    if (children == null) {
      return result;
    }
    for (File child : children) {
      if (child.isDirectory()) {
        result.addAll(listFiles(child));
      } else {
        result.add(child);
      }
    }
    return result;
  }

  private static String relativePath(File root, File file) {
    try {
      String rootPath = root.getCanonicalPath() + File.separator;
      String filePath = file.getCanonicalPath();
      return filePath.startsWith(rootPath) ? filePath.substring(rootPath.length()) : "";
    } catch (IOException ignored) {
      return "";
    }
  }

  private static String currentAccountUid() {
    long now = System.currentTimeMillis();
    String cached = cachedAccountUid;
    if (cached != null && now - cachedAccountAtMs < 2000L) {
      return cached;
    }

    String accountUid = currentAccountUidFromProvider();
    if (accountUid == null) {
      accountUid = currentAccountUidFromServiceManager();
    }
    if (accountUid == null) {
      return null;
    }
    cachedAccountUid = accountUid;
    cachedAccountAtMs = now;
    return accountUid;
  }

  private static String currentAccountUidFromProvider() {
    try {
      Class<?> providerClass = Class.forName("X.0AUo");
      Method uidMethod = providerClass.getDeclaredMethod("LIZIZ");
      return normalizeAccountUid(uidMethod.invoke(null));
    } catch (Throwable ignored) {
      return null;
    }
  }

  private static String currentAccountUidFromServiceManager() {
    try {
      Class<?> managerClass =
          Class.forName("com.ss.android.ugc.aweme.framework.services.ServiceManager");
      Object manager = managerClass.getMethod("get").invoke(null);
      Class<?> accountServiceClass = Class.forName("com.ss.android.ugc.aweme.IAccountService");
      Object accountService =
          managerClass.getMethod("getService", Class.class).invoke(manager, accountServiceClass);
      Object userService = invoke(accountService, "LJIIJ");
      return normalizeAccountUid(invoke(userService, "getCurUserId"));
    } catch (Throwable ignored) {
      return null;
    }
  }

  private static String normalizeAccountUid(Object value) {
    if (value == null) {
      return null;
    }
    String accountUid = String.valueOf(value);
    return accountUid.length() == 0 || "0".equals(accountUid) ? null : accountUid;
  }

  private static boolean isMainProcess(Context inputContext) {
    if (inputContext == null) {
      return false;
    }
    String packageName = inputContext.getPackageName();
    if (android.os.Build.VERSION.SDK_INT >= 28) {
      return packageName.equals(Application.getProcessName());
    }
    Object service = inputContext.getSystemService(Context.ACTIVITY_SERVICE);
    if (!(service instanceof ActivityManager)) {
      return true;
    }
    List<ActivityManager.RunningAppProcessInfo> processes =
        ((ActivityManager) service).getRunningAppProcesses();
    if (processes == null) {
      return true;
    }
    int pid = Process.myPid();
    for (ActivityManager.RunningAppProcessInfo process : processes) {
      if (process.pid == pid) {
        return packageName.equals(process.processName);
      }
    }
    return true;
  }

  private static void openSnapshot(Context inputContext, Snapshot snapshot) {
    File localFile = resolveRelativeMedia(snapshot.localRelativePath);
    if (localFile != null && "sticker".equals(snapshot.mediaKind)) {
      showImage(inputContext, localFile);
      return;
    }
    if (localFile != null && "voice".equals(snapshot.mediaKind)) {
      playVoice(inputContext, localFile);
      return;
    }
    if (snapshot.remoteUrl == null || snapshot.remoteUrl.length() == 0) {
      return;
    }
    try {
      Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(snapshot.remoteUrl));
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      inputContext.startActivity(intent);
    } catch (Throwable ignored) {
      FoTokFont.toast(inputContext, "Не удалось открыть вложение");
    }
  }

  private static void showImage(Context inputContext, File file) {
    Bitmap bitmap = BitmapFactory.decodeFile(file.getAbsolutePath());
    if (bitmap == null) {
      FoTokFont.toast(inputContext, "Стикер недоступен");
      return;
    }
    ImageView image = new ImageView(inputContext);
    image.setAdjustViewBounds(true);
    image.setImageBitmap(bitmap);
    new AlertDialog.Builder(inputContext)
        .setTitle("Удалённый стикер")
        .setView(image)
        .setPositiveButton("Закрыть", null)
        .show();
  }

  private static synchronized void playVoice(Context inputContext, File file) {
    try {
      if (mediaPlayer != null) {
        mediaPlayer.release();
      }
      MediaPlayer player = new MediaPlayer();
      mediaPlayer = player;
      player.setDataSource(file.getAbsolutePath());
      player.setOnCompletionListener(new PlayerCleanup());
      player.setOnErrorListener(new PlayerCleanup());
      player.prepare();
      player.start();
      FoTokFont.toast(inputContext, "Воспроизведение голосового сообщения");
    } catch (Throwable ignored) {
      FoTokFont.toast(inputContext, "Голосовое сообщение недоступно");
    }
  }

  private static String limitPreview(String preview) {
    String normalized = preview.replace('\n', ' ').replace('\r', ' ').trim();
    return normalized.length() <= 240 ? normalized : normalized.substring(0, 237) + "…";
  }

  private static void postToast(String message) {
    new Handler(Looper.getMainLooper()).post(new ToastTask(message));
  }

  private static void closeQuietly(java.io.Closeable closeable) {
    if (closeable == null) {
      return;
    }
    try {
      closeable.close();
    } catch (IOException ignored) {
      // Best effort only.
    }
  }

  private static Object invoke(Object target, String methodName) {
    if (target == null) {
      return null;
    }
    try {
      Method method = target.getClass().getMethod(methodName);
      return method.invoke(target);
    } catch (Throwable ignored) {
      return null;
    }
  }

  private static String stringValue(Object value) {
    return value == null ? "" : String.valueOf(value);
  }

  private static long longValue(Object value) {
    return value instanceof Number ? ((Number) value).longValue() : 0L;
  }

  private static int intValue(Object value) {
    return value instanceof Number ? ((Number) value).intValue() : 0;
  }

  private static boolean booleanValue(Object value) {
    return value instanceof Boolean && ((Boolean) value).booleanValue();
  }

  private static String messageKey(String serverMessageId, String clientMessageId) {
    if (serverMessageId.length() > 0 && !"0".equals(serverMessageId)) {
      return "s:" + serverMessageId;
    }
    return clientMessageId.length() > 0 ? "c:" + clientMessageId : "";
  }

  private static String diagnosticKey(MessageIdentity identity) {
    String digest = sha256(identity.cacheKey());
    return digest.length() <= 12 ? digest : digest.substring(0, 12);
  }

  private static String detectMediaKind(
      JSONObject content, JSONObject apiMessage, int messageType) {
    String keys = collectKeys(content).toLowerCase(Locale.ROOT);
    if (keys.contains("sticker_id")
        || keys.contains("sticker_url")
        || keys.contains("sticker_type")
        || keys.contains("animated_url")) {
      return "sticker";
    }
    if (keys.contains("voice_url")
        || keys.contains("audio_url")
        || keys.contains("audio_waveform")
        || keys.contains("voice_duration")) {
      return "voice";
    }
    if (keys.contains("live_url")
        || keys.contains("live_room")
        || keys.contains("room_id")
        || keys.contains("stream_url")) {
      return "live";
    }
    if (keys.contains("video_url")
        || keys.contains("play_addr")
        || keys.contains("video_cover")
        || keys.contains("aweme_id")) {
      return "video";
    }
    if (keys.contains("image_url") || keys.contains("image_list") || keys.contains("picture_url")) {
      return "image";
    }
    String allKeys = collectKeys(apiMessage).toLowerCase(Locale.ROOT);
    if (allKeys.contains("sticker")) {
      return "sticker";
    }
    return mediaKindForMessageType(messageType);
  }

  private static String mediaKindForMessageType(int messageType) {
    switch (messageType) {
      case LEGACY_STICKER_MESSAGE_TYPE:
      case HELLO_STICKER_MESSAGE_TYPE:
      case TEMPLATE_STICKER_MESSAGE_TYPE:
      case STICKER_MESSAGE_TYPE:
        return "sticker";
      case LEGACY_AUDIO_MESSAGE_TYPE:
      case TEMPLATE_AUDIO_MESSAGE_TYPE:
      case AUDIO_MESSAGE_TYPE:
      case GSDK_AUDIO_MESSAGE_TYPE:
        return "voice";
      case LEGACY_IMAGE_MESSAGE_TYPE:
      case TEMPLATE_IMAGE_MESSAGE_TYPE:
      case TEMPLATE_PICTURE_MESSAGE_TYPE:
      case IMAGE_MESSAGE_TYPE:
        return "image";
      case LEGACY_VIDEO_MESSAGE_TYPE:
      case TEMPLATE_VIDEO_MESSAGE_TYPE:
      case TEMPLATE_SHARED_VIDEO_MESSAGE_TYPE:
      case VIDEO_MESSAGE_TYPE:
        return "video";
      default:
        return "";
    }
  }

  private static String collectKeys(Object value) {
    StringBuilder result = new StringBuilder();
    collectKeys(value, result, 0);
    return result.toString();
  }

  private static void collectKeys(Object value, StringBuilder result, int depth) {
    if (value == null || depth > 10) {
      return;
    }
    if (value instanceof JSONObject) {
      JSONObject object = (JSONObject) value;
      Iterator<String> keys = object.keys();
      while (keys.hasNext()) {
        String key = keys.next();
        result.append(' ').append(key);
        collectKeys(object.opt(key), result, depth + 1);
      }
    } else if (value instanceof JSONArray) {
      JSONArray array = (JSONArray) value;
      for (int index = 0; index < array.length(); index++) {
        collectKeys(array.opt(index), result, depth + 1);
      }
    } else if (value instanceof String) {
      Object nestedValue = nestedJsonValue((String) value);
      if (nestedValue != null) {
        collectKeys(nestedValue, result, depth + 1);
      }
    }
  }

  private static List<String> collectUrls(
      JSONObject content, JSONObject apiMessage, Object contentPb) {
    List<String> urls = new ArrayList<String>();
    collectUrls(content, urls, 0);
    collectUrls(apiMessage, urls, 0);
    collectBinaryUrls(contentPb, urls);
    return urls;
  }

  private static List<String> wireStickerUrls(Object contentPb) {
    List<String> urls = new ArrayList<String>();
    byte[] bytes = binaryValue(contentPb);
    if (bytes == null || bytes.length == 0) {
      return urls;
    }
    try {
      Class<?> templateClass = Class.forName("X.1I3c");
      Field adapterField = templateClass.getField("ADAPTER");
      Object adapter = adapterField.get(null);
      Method decodeMethod = adapter.getClass().getMethod("decode", byte[].class);
      Object template = decodeMethod.invoke(adapter, new Object[] {bytes});
      Object stickerCard = publicFieldValue(template, "sticker_card");
      Object sticker = publicFieldValue(stickerCard, "sticker");
      Object urlList = publicFieldValue(sticker, "url_list");
      if (!(urlList instanceof List<?>)) {
        return urls;
      }
      for (Object value : (List<?>) urlList) {
        addUniqueUrl(urls, stringValue(value));
      }
    } catch (Throwable ignored) {
      // The manual protobuf reader remains available for other TikTok builds.
    }
    return urls;
  }

  private static Object publicFieldValue(Object target, String fieldName) {
    if (target == null) {
      return null;
    }
    try {
      return target.getClass().getField(fieldName).get(target);
    } catch (Throwable ignored) {
      return null;
    }
  }

  private static List<String> prioritizeUrl(List<String> urls, String preferredUrl) {
    List<String> prioritizedUrls = new ArrayList<String>();
    addUniqueUrl(prioritizedUrls, preferredUrl);
    for (String url : urls) {
      addUniqueUrl(prioritizedUrls, url);
    }
    return prioritizedUrls;
  }

  private static void addUniqueUrl(List<String> urls, String candidate) {
    if (candidate == null
        || !isOpenableUri(candidate)
        || urls.size() >= 32
        || urls.contains(candidate)) {
      return;
    }
    urls.add(candidate);
  }

  private static void collectBinaryUrls(Object contentPb, List<String> urls) {
    byte[] bytes = binaryValue(contentPb);
    if (bytes == null) {
      return;
    }
    collectBinaryUrls(bytes, 0, bytes.length, urls, 0);
  }

  private static byte[] binaryValue(Object contentPb) {
    Object rawBytes = invoke(contentPb, "toByteArray");
    return rawBytes instanceof byte[] ? (byte[]) rawBytes : null;
  }

  private static void collectBinaryUrls(
      byte[] bytes, int start, int limit, List<String> urls, int depth) {
    if (depth > 12 || start >= limit || urls.size() >= 32) {
      return;
    }
    int[] cursor = {start};
    while (cursor[0] < limit && urls.size() < 32) {
      long key = readVarint(bytes, limit, cursor);
      if (key <= 0L) {
        return;
      }
      int wireType = (int) (key & 7L);
      if (wireType == 0) {
        if (readVarint(bytes, limit, cursor) < 0L) {
          return;
        }
      } else if (wireType == 1) {
        cursor[0] += 8;
      } else if (wireType == 2) {
        long byteCount = readVarint(bytes, limit, cursor);
        if (byteCount < 0L || byteCount > limit - cursor[0]) {
          return;
        }
        int valueStart = cursor[0];
        int valueLimit = valueStart + (int) byteCount;
        collectUrlsFromText(bytes, valueStart, valueLimit, urls);
        collectBinaryUrls(bytes, valueStart, valueLimit, urls, depth + 1);
        cursor[0] = valueLimit;
      } else if (wireType == 5) {
        cursor[0] += 4;
      } else {
        return;
      }
      if (cursor[0] < 0 || cursor[0] > limit) {
        return;
      }
    }
  }

  private static long readVarint(byte[] bytes, int limit, int[] cursor) {
    long value = 0L;
    for (int shift = 0; shift < 64 && cursor[0] < limit; shift += 7) {
      int current = bytes[cursor[0]++] & 0xff;
      value |= (long) (current & 0x7f) << shift;
      if ((current & 0x80) == 0) {
        return value;
      }
    }
    return -1L;
  }

  private static void collectUrlsFromText(byte[] bytes, int start, int limit, List<String> urls) {
    collectUrlsFromText(new String(bytes, start, limit - start, StandardCharsets.UTF_8), urls);
  }

  private static void collectUrlsFromText(String rawValue, List<String> urls) {
    if (rawValue == null) {
      return;
    }
    String value = rawValue.replace("\\/", "/");
    String[] prefixes = {"https://", "snssdk1233://", "sslocal://", "aweme://", "tiktok://"};
    for (String prefix : prefixes) {
      int urlStart = value.indexOf(prefix);
      while (urlStart >= 0 && urls.size() < 32) {
        int urlLimit = urlStart + prefix.length();
        while (urlLimit < value.length() && isUrlCharacter(value.charAt(urlLimit))) {
          urlLimit++;
        }
        String url = value.substring(urlStart, urlLimit);
        if (url.length() > prefix.length() && !urls.contains(url)) {
          urls.add(url);
        }
        urlStart = value.indexOf(prefix, urlLimit);
      }
    }
  }

  private static boolean isUrlCharacter(char value) {
    return Character.isLetterOrDigit(value) || "-._~:/?#[]@!$&()*+,;=%".indexOf(value) >= 0;
  }

  private static boolean isOpenableUri(String value) {
    return value != null
        && (value.startsWith("https://")
            || value.startsWith("snssdk1233://")
            || value.startsWith("sslocal://")
            || value.startsWith("aweme://")
            || value.startsWith("tiktok://"));
  }

  private static String preferredVideoRemoteUrl(
      JSONObject content, JSONObject apiMessage, Object contentPb, List<String> urls) {
    String[] navigationKeys = {"share_url", "schema", "deep_link", "deeplink", "web_url"};
    String navigationUrl = findUrlByKeys(content, navigationKeys, 0);
    if (navigationUrl.length() == 0) {
      navigationUrl = findUrlByKeys(apiMessage, navigationKeys, 0);
    }
    if (navigationUrl.length() == 0) {
      navigationUrl = binaryVideoNavigationUrl(contentPb);
    }
    if (isVideoNavigationUri(navigationUrl)) {
      return navigationUrl;
    }

    String videoId = findItemId(content, 0);
    if (videoId.length() == 0) {
      videoId = findItemId(apiMessage, 0);
    }
    if (videoId.length() == 0) {
      videoId = binaryVideoId(contentPb);
    }
    if (videoId.length() > 0) {
      return "https://www.tiktok.com/@_/video/" + videoId;
    }
    for (String url : urls) {
      if (isVideoNavigationUri(url)) {
        return url;
      }
      videoId = itemIdFromText(url);
      if (videoId.length() > 0) {
        return "https://www.tiktok.com/@_/video/" + videoId;
      }
    }
    return "";
  }

  private static String binaryVideoNavigationUrl(Object contentPb) {
    int[][] paths = {
      {5, 1, 5, 1},
      {5, 3, 1},
      {5, 4, 3, 1}
    };
    for (int[] path : paths) {
      String candidate = findProtoString(contentPb, path);
      if (isVideoNavigationUri(candidate)) {
        return candidate;
      }
    }
    return "";
  }

  private static String binaryVideoId(Object contentPb) {
    return normalizeItemId(findProtoString(contentPb, new int[] {5, 1, 1}));
  }

  private static String binaryStickerUrl(Object contentPb) {
    String candidate = findProtoString(contentPb, new int[] {7, 1, 2});
    return candidate.startsWith("https://") ? candidate : "";
  }

  private static String findProtoString(Object contentPb, int[] path) {
    byte[] bytes = binaryValue(contentPb);
    if (bytes == null || path == null || path.length == 0) {
      return "";
    }
    return findProtoString(bytes, 0, bytes.length, path, 0);
  }

  private static String findProtoString(
      byte[] bytes, int start, int limit, int[] path, int pathIndex) {
    int[] cursor = {start};
    while (cursor[0] < limit) {
      long key = readVarint(bytes, limit, cursor);
      if (key <= 0L) {
        return "";
      }
      int fieldNumber = (int) (key >>> 3);
      int wireType = (int) (key & 7L);
      if (wireType == 0) {
        if (readVarint(bytes, limit, cursor) < 0L) {
          return "";
        }
      } else if (wireType == 1) {
        cursor[0] += 8;
      } else if (wireType == 2) {
        long byteCount = readVarint(bytes, limit, cursor);
        if (byteCount < 0L || byteCount > limit - cursor[0]) {
          return "";
        }
        int valueStart = cursor[0];
        int valueLimit = valueStart + (int) byteCount;
        if (fieldNumber == path[pathIndex]) {
          if (pathIndex == path.length - 1) {
            return new String(bytes, valueStart, valueLimit - valueStart, StandardCharsets.UTF_8);
          }
          String nested = findProtoString(bytes, valueStart, valueLimit, path, pathIndex + 1);
          if (nested.length() > 0) {
            return nested;
          }
        }
        cursor[0] = valueLimit;
      } else if (wireType == 5) {
        cursor[0] += 4;
      } else {
        return "";
      }
      if (cursor[0] < 0 || cursor[0] > limit) {
        return "";
      }
    }
    return "";
  }

  private static String findItemId(Object value, int depth) {
    if (value == null || depth > 12) {
      return "";
    }
    if (value instanceof JSONObject) {
      JSONObject object = (JSONObject) value;
      String[] keys = {"aweme_id", "video_id", "item_id"};
      for (String key : keys) {
        String candidate = normalizeItemId(object.opt(key));
        if (candidate.length() > 0) {
          return candidate;
        }
      }
      Iterator<String> keysIterator = object.keys();
      while (keysIterator.hasNext()) {
        String candidate = findItemId(object.opt(keysIterator.next()), depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
    } else if (value instanceof JSONArray) {
      JSONArray array = (JSONArray) value;
      for (int index = 0; index < array.length(); index++) {
        String candidate = findItemId(array.opt(index), depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
    } else if (value instanceof String) {
      String text = (String) value;
      Object nestedValue = nestedJsonValue(text);
      if (nestedValue != null) {
        String candidate = findItemId(nestedValue, depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
      return itemIdFromText(text);
    }
    return "";
  }

  private static String itemIdFromText(String text) {
    if (text == null) {
      return "";
    }
    String[] markers = {"/video/", "aweme_id=", "item_id=", "video_id="};
    for (String marker : markers) {
      int markerStart = text.indexOf(marker);
      while (markerStart >= 0) {
        int valueStart = markerStart + marker.length();
        int valueEnd = valueStart;
        while (valueEnd < text.length() && Character.isDigit(text.charAt(valueEnd))) {
          valueEnd++;
        }
        String candidate = normalizeItemId(text.substring(valueStart, valueEnd));
        if (candidate.length() > 0) {
          return candidate;
        }
        markerStart = text.indexOf(marker, valueEnd);
      }
    }
    return "";
  }

  private static boolean isVideoNavigationUri(String value) {
    if (value == null || value.length() == 0) {
      return false;
    }
    String normalized = value.toLowerCase(Locale.ROOT);
    if (normalized.startsWith("aweme://")
        || normalized.startsWith("snssdk1233://")
        || normalized.startsWith("sslocal://")) {
      return true;
    }
    return normalized.startsWith("https://")
        && (normalized.contains("tiktok.com/") || normalized.contains("douyin.com/"));
  }

  private static String normalizeItemId(Object value) {
    if (value == null || value == JSONObject.NULL) {
      return "";
    }
    String candidate = String.valueOf(value).trim();
    if (candidate.length() < 10 || candidate.length() > 24) {
      return "";
    }
    for (int index = 0; index < candidate.length(); index++) {
      if (!Character.isDigit(candidate.charAt(index))) {
        return "";
      }
    }
    return candidate;
  }

  private static String preferredRemoteUrl(
      JSONObject content, JSONObject apiMessage, String mediaKind, List<String> urls) {
    String[] preferredKeys;
    if ("live".equals(mediaKind)) {
      preferredKeys = new String[] {"share_url", "live_url", "room_url", "stream_url", "play_url"};
    } else if ("video".equals(mediaKind)) {
      preferredKeys = new String[] {"share_url", "video_url", "play_addr", "download_addr"};
    } else if ("voice".equals(mediaKind)) {
      preferredKeys = new String[] {"voice_url", "audio_url", "play_url"};
    } else if ("sticker".equals(mediaKind)) {
      preferredKeys = new String[] {"sticker_url", "static_url", "animated_url"};
    } else if ("image".equals(mediaKind)) {
      preferredKeys = new String[] {"image_url", "picture_url", "origin_url"};
    } else {
      preferredKeys = new String[0];
    }

    if (preferredKeys.length == 0) {
      return urls.isEmpty() ? null : urls.get(0);
    }
    String preferred = findUrlByKeys(content, preferredKeys, 0);
    if (preferred.length() == 0) {
      preferred = findUrlByKeys(apiMessage, preferredKeys, 0);
    }
    if (preferred.length() > 0) {
      return preferred;
    }
    return urls.isEmpty() ? null : urls.get(0);
  }

  private static String findUrlByKeys(Object value, String[] preferredKeys, int depth) {
    if (value == null || depth > 12) {
      return "";
    }
    if (value instanceof JSONObject) {
      JSONObject object = (JSONObject) value;
      for (String key : preferredKeys) {
        String candidate = firstOpenableUri(object.opt(key), depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
      Iterator<String> keys = object.keys();
      while (keys.hasNext()) {
        String candidate = findUrlByKeys(object.opt(keys.next()), preferredKeys, depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
    } else if (value instanceof JSONArray) {
      JSONArray array = (JSONArray) value;
      for (int index = 0; index < array.length(); index++) {
        String candidate = findUrlByKeys(array.opt(index), preferredKeys, depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
    } else if (value instanceof String) {
      Object nestedValue = nestedJsonValue((String) value);
      if (nestedValue != null) {
        return findUrlByKeys(nestedValue, preferredKeys, depth + 1);
      }
    }
    return "";
  }

  private static String firstOpenableUri(Object value, int depth) {
    if (value == null || depth > 12) {
      return "";
    }
    if (value instanceof String) {
      String candidate = (String) value;
      if (isOpenableUri(candidate)) {
        return candidate;
      }
      Object nestedValue = nestedJsonValue(candidate);
      if (nestedValue != null) {
        return firstOpenableUri(nestedValue, depth + 1);
      }
      List<String> urls = new ArrayList<String>();
      collectUrlsFromText(candidate, urls);
      return urls.isEmpty() ? "" : urls.get(0);
    }
    if (value instanceof JSONObject) {
      JSONObject object = (JSONObject) value;
      Iterator<String> keys = object.keys();
      while (keys.hasNext()) {
        String candidate = firstOpenableUri(object.opt(keys.next()), depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
    } else if (value instanceof JSONArray) {
      JSONArray array = (JSONArray) value;
      for (int index = 0; index < array.length(); index++) {
        String candidate = firstOpenableUri(array.opt(index), depth + 1);
        if (candidate.length() > 0) {
          return candidate;
        }
      }
    }
    return "";
  }

  private static void collectUrls(Object value, List<String> urls, int depth) {
    if (value == null || depth > 12 || urls.size() >= 32) {
      return;
    }
    if (value instanceof JSONObject) {
      JSONObject object = (JSONObject) value;
      Iterator<String> keys = object.keys();
      while (keys.hasNext()) {
        collectUrls(object.opt(keys.next()), urls, depth + 1);
      }
    } else if (value instanceof JSONArray) {
      JSONArray array = (JSONArray) value;
      for (int index = 0; index < array.length(); index++) {
        collectUrls(array.opt(index), urls, depth + 1);
      }
    } else if (value instanceof String) {
      String candidate = (String) value;
      if (isOpenableUri(candidate) && !urls.contains(candidate)) {
        urls.add(candidate);
      }
      Object nestedValue = nestedJsonValue(candidate);
      if (nestedValue != null) {
        collectUrls(nestedValue, urls, depth + 1);
      }
      collectUrlsFromText(candidate, urls);
    }
  }

  private static Object nestedJsonValue(String rawValue) {
    if (rawValue == null) {
      return null;
    }
    String value = rawValue.trim();
    if (!(value.startsWith("{") && value.endsWith("}"))
        && !(value.startsWith("[") && value.endsWith("]"))) {
      return null;
    }
    try {
      Object parsed = new JSONTokener(value).nextValue();
      return parsed instanceof JSONObject || parsed instanceof JSONArray ? parsed : null;
    } catch (JSONException ignored) {
      return null;
    }
  }

  private static String preview(JSONObject content, String mediaKind, int messageType) {
    if ("sticker".equals(mediaKind)) {
      return "Стикер";
    }
    if ("voice".equals(mediaKind)) {
      return "Голосовое сообщение";
    }
    if ("image".equals(mediaKind)) {
      return "Фото";
    }
    if ("video".equals(mediaKind)) {
      return "Видео";
    }
    if ("live".equals(mediaKind)) {
      return "Эфир";
    }
    String text = findText(content, 0);
    if (text.length() > 0) {
      return text;
    }
    return "Сообщение · тип " + messageType;
  }

  private static String findText(Object value, int depth) {
    if (value == null || depth > 8) {
      return "";
    }
    if (value instanceof JSONObject) {
      JSONObject object = (JSONObject) value;
      String[] preferredKeys = {"text", "content", "title", "display_text", "desc"};
      for (String key : preferredKeys) {
        Object candidate = object.opt(key);
        if (candidate instanceof String) {
          String text = ((String) candidate).trim();
          if (text.length() > 0 && !text.startsWith("https://")) {
            return text;
          }
        }
      }
      Iterator<String> keys = object.keys();
      while (keys.hasNext()) {
        String text = findText(object.opt(keys.next()), depth + 1);
        if (text.length() > 0) {
          return text;
        }
      }
    } else if (value instanceof JSONArray) {
      JSONArray array = (JSONArray) value;
      for (int index = 0; index < array.length(); index++) {
        String text = findText(array.opt(index), depth + 1);
        if (text.length() > 0) {
          return text;
        }
      }
    }
    return "";
  }

  private static JSONObject parseObject(String raw) {
    if (raw == null || raw.length() == 0) {
      return new JSONObject();
    }
    try {
      Object value = new JSONTokener(raw).nextValue();
      return value instanceof JSONObject ? (JSONObject) value : new JSONObject();
    } catch (JSONException ignored) {
      return new JSONObject();
    }
  }

  private static String sha256(String value) {
    try {
      byte[] digest =
          MessageDigest.getInstance("SHA-256").digest(value.getBytes(StandardCharsets.UTF_8));
      StringBuilder hex = new StringBuilder(digest.length * 2);
      for (byte current : digest) {
        hex.append(String.format(Locale.ROOT, "%02x", current & 0xff));
      }
      return hex.toString();
    } catch (Throwable ignored) {
      return Integer.toHexString(value.hashCode());
    }
  }

  private static final class MessageIdentity {
    final String accountUid;
    final String conversationId;
    final String messageKey;
    final String serverMessageId;

    MessageIdentity(
        String accountUid, String conversationId, String messageKey, String serverMessageId) {
      this.accountUid = accountUid;
      this.conversationId = conversationId;
      this.messageKey = messageKey;
      this.serverMessageId = serverMessageId;
    }

    static MessageIdentity from(Object message, String accountUid) {
      if (message == null || accountUid == null) {
        return null;
      }
      if (intValue(invoke(message, "getConversationType")) != 1) {
        return null;
      }
      String conversationId = stringValue(invoke(message, "getConversationId"));
      long serverMessageValue = longValue(invoke(message, "getMsgId"));
      String serverMessageId = serverMessageValue > 0L ? String.valueOf(serverMessageValue) : "";
      String clientMessageId = stringValue(invoke(message, "getUuid"));
      String messageKey = messageKey(serverMessageId, clientMessageId);
      if (conversationId.length() == 0 || messageKey.length() == 0) {
        return null;
      }
      return new MessageIdentity(accountUid, conversationId, messageKey, serverMessageId);
    }

    String cacheKey() {
      return accountUid + '\u0001' + conversationId + '\u0001' + messageKey;
    }
  }

  private static final class Snapshot {
    static final String[] COLUMNS = {
      "account_uid",
      "conversation_id",
      "message_key",
      "server_message_id",
      "client_message_id",
      "sender_uid",
      "message_type",
      "sent_at_ms",
      "captured_at_ms",
      "recalled_at_ms",
      "payload_json",
      "preview",
      "media_kind",
      "remote_url",
      "local_relative_path",
      "mime_type",
      "byte_count"
    };

    final String accountUid;
    final String conversationId;
    final String messageKey;
    final String serverMessageId;
    final String clientMessageId;
    final String senderUid;
    final int messageType;
    final long sentAtMs;
    final long capturedAtMs;
    final long recalledAtMs;
    final String payloadJson;
    final String preview;
    final String mediaKind;
    final String remoteUrl;
    final List<String> urls;
    final String localRelativePath;
    final String mimeType;
    final long byteCount;
    final boolean recalled;
    final boolean deleted;

    Snapshot(
        String accountUid,
        String conversationId,
        String messageKey,
        String serverMessageId,
        String clientMessageId,
        String senderUid,
        int messageType,
        long sentAtMs,
        long capturedAtMs,
        long recalledAtMs,
        String payloadJson,
        String preview,
        String mediaKind,
        String remoteUrl,
        List<String> urls,
        String localRelativePath,
        String mimeType,
        long byteCount,
        boolean recalled,
        boolean deleted) {
      this.accountUid = accountUid;
      this.conversationId = conversationId;
      this.messageKey = messageKey;
      this.serverMessageId = serverMessageId;
      this.clientMessageId = clientMessageId;
      this.senderUid = senderUid;
      this.messageType = messageType;
      this.sentAtMs = sentAtMs;
      this.capturedAtMs = capturedAtMs;
      this.recalledAtMs = recalledAtMs;
      this.payloadJson = payloadJson;
      this.preview = preview;
      this.mediaKind = mediaKind;
      this.remoteUrl = remoteUrl;
      this.urls = urls;
      this.localRelativePath = localRelativePath;
      this.mimeType = mimeType;
      this.byteCount = byteCount;
      this.recalled = recalled;
      this.deleted = deleted;
    }

    static Snapshot from(Object message, MessageIdentity identity) {
      String clientMessageId = stringValue(invoke(message, "getUuid"));
      String senderUid = String.valueOf(longValue(invoke(message, "getSender")));
      int messageType = intValue(invoke(message, "getMsgType"));
      long sentAtMs = longValue(invoke(message, "getCreatedAt"));
      boolean recalled = booleanValue(invoke(message, "isRecalled"));
      boolean deleted = booleanValue(invoke(message, "isDeleted"));
      String contentRaw = stringValue(invoke(message, "getContent"));
      JSONObject content = parseObject(contentRaw);
      Object contentPb = invoke(message, "getContentPB");
      String apiJsonRaw = FoTokMessageJson.toApiJson(message);
      JSONObject apiMessage = parseObject(apiJsonRaw);
      String mediaKind = mediaKindForMessageType(messageType);
      if (mediaKind.length() == 0) {
        mediaKind = detectMediaKind(content, apiMessage, messageType);
      }
      List<String> decodedStickerUrls =
          "sticker".equals(mediaKind)
              ? wireStickerUrls(contentPb)
              : Collections.<String>emptyList();
      String stickerUrl = "";
      if ("sticker".equals(mediaKind)) {
        stickerUrl =
            decodedStickerUrls.isEmpty() ? binaryStickerUrl(contentPb) : decodedStickerUrls.get(0);
      }
      List<String> urls = collectUrls(content, apiMessage, contentPb);
      for (String decodedStickerUrl : decodedStickerUrls) {
        addUniqueUrl(urls, decodedStickerUrl);
      }
      collectUrlsFromText(contentRaw, urls);
      collectUrlsFromText(apiJsonRaw, urls);
      String remoteUrl;
      if (stickerUrl.length() > 0) {
        remoteUrl = stickerUrl;
      } else if ("video".equals(mediaKind)) {
        remoteUrl = preferredVideoRemoteUrl(content, apiMessage, contentPb, urls);
      } else {
        remoteUrl = preferredRemoteUrl(content, apiMessage, mediaKind, urls);
      }
      urls = prioritizeUrl(urls, remoteUrl);
      String preview = preview(content, mediaKind, messageType);
      long capturedAtMs = System.currentTimeMillis();
      try {
        JSONObject payload = new JSONObject();
        payload.put("schema", "fotok.deleted_message.snapshot.v1");
        payload.put("captured_at_ms", capturedAtMs);
        payload.put("message", apiMessage);
        JSONObject media = new JSONObject();
        media.put("kind", mediaKind.length() == 0 ? JSONObject.NULL : mediaKind);
        media.put("urls", new JSONArray(urls));
        media.put("local_cached", false);
        payload.put("media", media);
        return new Snapshot(
            identity.accountUid,
            identity.conversationId,
            identity.messageKey,
            identity.serverMessageId,
            clientMessageId,
            senderUid,
            messageType,
            sentAtMs,
            capturedAtMs,
            0L,
            payload.toString(),
            preview,
            mediaKind,
            remoteUrl,
            urls,
            null,
            null,
            0L,
            recalled,
            deleted);
      } catch (JSONException ignored) {
        return null;
      }
    }

    static Snapshot fromCursor(Cursor cursor) {
      String accountUid = cursor.getString(0);
      String conversationId = cursor.getString(1);
      String messageKey = cursor.getString(2);
      String serverMessageId = cursor.getString(3);
      String clientMessageId = cursor.getString(4);
      String senderUid = cursor.getString(5);
      int messageType = cursor.getInt(6);
      long sentAtMs = cursor.getLong(7);
      long capturedAtMs = cursor.getLong(8);
      long recalledAtMs = cursor.isNull(9) ? 0L : cursor.getLong(9);
      String payloadJson = cursor.getString(10);
      String preview = cursor.getString(11);
      String mediaKind = cursor.getString(12);
      String remoteUrl = cursor.getString(13);
      String localRelativePath = cursor.getString(14);
      String mimeType = cursor.getString(15);
      long byteCount = cursor.isNull(16) ? 0L : cursor.getLong(16);
      List<String> urls = new ArrayList<String>();
      JSONObject apiMessage = new JSONObject();
      try {
        JSONObject payload = new JSONObject(payloadJson);
        JSONObject storedMessage = payload.optJSONObject("message");
        if (storedMessage != null) {
          apiMessage = storedMessage;
        }
        JSONObject media = payload.optJSONObject("media");
        JSONArray array = media == null ? null : media.optJSONArray("urls");
        if (array != null) {
          for (int index = 0; index < array.length(); index++) {
            String url = array.optString(index, "");
            if (url.length() > 0) {
              urls.add(url);
            }
          }
        }
      } catch (Throwable ignored) {
        // The primary remote URL remains usable when optional metadata is malformed.
      }
      String storedMediaKind = mediaKind;
      String typeMediaKind = mediaKindForMessageType(messageType);
      if (typeMediaKind.length() > 0) {
        mediaKind = typeMediaKind;
      }
      if (!stringValue(storedMediaKind).equals(mediaKind)) {
        preview = preview(new JSONObject(), mediaKind, messageType);
      }
      if ("video".equals(mediaKind)) {
        String navigationUrl = preferredVideoRemoteUrl(new JSONObject(), apiMessage, null, urls);
        remoteUrl = navigationUrl.length() == 0 ? null : navigationUrl;
        if ("sticker".equals(storedMediaKind)) {
          localRelativePath = null;
          mimeType = null;
          byteCount = 0L;
        }
      }
      urls = prioritizeUrl(urls, remoteUrl);
      return new Snapshot(
          accountUid,
          conversationId,
          messageKey,
          serverMessageId,
          clientMessageId,
          senderUid,
          messageType,
          sentAtMs,
          capturedAtMs,
          recalledAtMs,
          payloadJson,
          preview,
          mediaKind,
          remoteUrl,
          urls,
          localRelativePath,
          mimeType,
          byteCount,
          false,
          false);
    }

    ContentValues toValues() {
      ContentValues values = new ContentValues();
      values.put("account_uid", accountUid);
      values.put("conversation_id", conversationId);
      values.put("message_key", messageKey);
      values.put("server_message_id", serverMessageId);
      values.put("client_message_id", clientMessageId);
      values.put("sender_uid", senderUid);
      values.put("message_type", messageType);
      values.put("sent_at_ms", sentAtMs);
      values.put("captured_at_ms", capturedAtMs);
      values.put("payload_json", payloadJson);
      values.put("preview", preview);
      values.put("media_kind", mediaKind);
      values.put("remote_url", remoteUrl);
      return values;
    }

    String cacheKey() {
      return accountUid + '\u0001' + conversationId + '\u0001' + messageKey;
    }

    MessageIdentity identity() {
      return new MessageIdentity(accountUid, conversationId, messageKey, serverMessageId);
    }

    boolean shouldCacheMedia(Context inputContext) {
      if (urls.isEmpty()) {
        return false;
      }
      SharedPreferences prefs = preferences(inputContext);
      if ("sticker".equals(mediaKind)) {
        return prefs.getBoolean(PREF_CACHE_STICKERS, true);
      }
      if ("voice".equals(mediaKind)) {
        return prefs.getBoolean(PREF_CACHE_VOICE, true);
      }
      return false;
    }

    boolean canOpen() {
      return (localRelativePath != null && localRelativePath.length() > 0)
          || (remoteUrl != null && remoteUrl.length() > 0);
    }

    Snapshot withCachedMedia(String path, String type, long size) {
      return new Snapshot(
          accountUid,
          conversationId,
          messageKey,
          serverMessageId,
          clientMessageId,
          senderUid,
          messageType,
          sentAtMs,
          capturedAtMs,
          recalledAtMs,
          payloadJson,
          preview,
          mediaKind,
          remoteUrl,
          urls,
          path,
          type,
          size,
          recalled,
          deleted);
    }

    Snapshot withRemoteMedia(Snapshot source) {
      List<String> mergedUrls = new ArrayList<String>();
      addUniqueUrl(mergedUrls, source.remoteUrl);
      for (String url : source.urls) {
        addUniqueUrl(mergedUrls, url);
      }
      for (String url : urls) {
        addUniqueUrl(mergedUrls, url);
      }
      if (mergedUrls.isEmpty()) {
        return this;
      }
      String mergedRemoteUrl =
          source.remoteUrl != null && source.remoteUrl.length() > 0 ? source.remoteUrl : remoteUrl;
      if (mergedUrls.equals(urls) && stringValue(mergedRemoteUrl).equals(stringValue(remoteUrl))) {
        return this;
      }
      String mergedPayloadJson = payloadJson;
      try {
        JSONObject payload = new JSONObject(payloadJson);
        JSONObject media = payload.optJSONObject("media");
        if (media == null) {
          media = new JSONObject();
          payload.put("media", media);
        }
        media.put("kind", mediaKind);
        media.put("urls", new JSONArray(mergedUrls));
        mergedPayloadJson = payload.toString();
      } catch (JSONException ignored) {
        // The dedicated columns still preserve the recovered URL.
      }
      return new Snapshot(
          accountUid,
          conversationId,
          messageKey,
          serverMessageId,
          clientMessageId,
          senderUid,
          messageType,
          sentAtMs,
          capturedAtMs,
          recalledAtMs,
          mergedPayloadJson,
          preview,
          mediaKind,
          mergedRemoteUrl,
          mergedUrls,
          localRelativePath,
          mimeType,
          byteCount,
          recalled,
          deleted);
    }
  }

  private static final class WorkerTask implements Runnable {
    private static final int SAVE = 1;
    private static final int RECALL = 2;
    private static final int PRUNE = 3;
    private static final int CLEAR = 4;
    private static final int EXPORT = 5;
    private static final int MEDIA_UPDATE = 6;
    private static final int MEDIA_METADATA = 7;

    final int operation;
    final Snapshot snapshot;
    final MessageIdentity identity;
    final String accountUid;
    final Uri destination;
    final String relativePath;
    final String mimeType;
    final long byteCount;

    WorkerTask(
        int operation,
        Snapshot snapshot,
        MessageIdentity identity,
        String accountUid,
        Uri destination,
        String relativePath,
        String mimeType,
        long byteCount) {
      this.operation = operation;
      this.snapshot = snapshot;
      this.identity = identity;
      this.accountUid = accountUid;
      this.destination = destination;
      this.relativePath = relativePath;
      this.mimeType = mimeType;
      this.byteCount = byteCount;
    }

    static WorkerTask save(Snapshot snapshot) {
      return new WorkerTask(SAVE, snapshot, null, null, null, null, null, 0L);
    }

    static WorkerTask recall(MessageIdentity identity) {
      return new WorkerTask(RECALL, null, identity, null, null, null, null, 0L);
    }

    static WorkerTask prune() {
      return new WorkerTask(PRUNE, null, null, null, null, null, null, 0L);
    }

    static WorkerTask clear(String accountUid) {
      return new WorkerTask(CLEAR, null, null, accountUid, null, null, null, 0L);
    }

    static WorkerTask export(String accountUid, Uri destination) {
      return new WorkerTask(EXPORT, null, null, accountUid, destination, null, null, 0L);
    }

    static WorkerTask mediaUpdate(
        Snapshot snapshot, String relativePath, String mimeType, long byteCount) {
      return new WorkerTask(
          MEDIA_UPDATE, snapshot, null, null, null, relativePath, mimeType, byteCount);
    }

    static WorkerTask mediaMetadata(Snapshot snapshot) {
      return new WorkerTask(MEDIA_METADATA, snapshot, null, null, null, null, null, 0L);
    }

    @Override
    public void run() {
      try {
        if (operation == SAVE) {
          persist(snapshot);
        } else if (operation == RECALL) {
          persistRecall(identity);
        } else if (operation == PRUNE) {
          prune();
        } else if (operation == CLEAR) {
          clearAccount(accountUid);
        } else if (operation == EXPORT) {
          exportAccount(accountUid, destination);
        } else if (operation == MEDIA_UPDATE) {
          updateCachedMedia(snapshot, relativePath, mimeType, byteCount);
        } else if (operation == MEDIA_METADATA) {
          persistMediaMetadata(snapshot);
        }
      } catch (Throwable error) {
        Log.w(TAG, "Deleted-message task failed: " + operation, error);
      }
    }
  }

  private static final class MediaTask implements Runnable {
    final Snapshot snapshot;
    final String taskKey;

    MediaTask(Snapshot snapshot, String taskKey) {
      this.snapshot = snapshot;
      this.taskKey = taskKey;
    }

    @Override
    public void run() {
      try {
        long limit = "voice".equals(snapshot.mediaKind) ? MAX_VOICE_BYTES : MAX_STICKER_BYTES;
        if ("sticker".equals(snapshot.mediaKind)) {
          Log.d(
              TAG,
              "Caching sticker "
                  + diagnosticKey(snapshot.identity())
                  + " with "
                  + snapshot.urls.size()
                  + " candidates");
        }
        for (int index = 0; index < snapshot.urls.size(); index++) {
          String candidate = snapshot.urls.get(index);
          DownloadedMedia downloaded = download(candidate, snapshot, limit);
          if (downloaded == null) {
            continue;
          }
          DATABASE_EXECUTOR.execute(
              WorkerTask.mediaUpdate(
                  snapshot, downloaded.relativePath, downloaded.mimeType, downloaded.byteCount));
          if ("sticker".equals(snapshot.mediaKind)) {
            Log.d(
                TAG,
                "Cached sticker "
                    + diagnosticKey(snapshot.identity())
                    + " as "
                    + downloaded.mimeType);
          }
          trimMediaCache();
          return;
        }
        if ("sticker".equals(snapshot.mediaKind)) {
          Log.w(TAG, "Unable to cache sticker " + diagnosticKey(snapshot.identity()));
        }
      } finally {
        MEDIA_DOWNLOADS.remove(taskKey);
      }
    }

    private static DownloadedMedia download(String candidate, Snapshot snapshot, long limit) {
      File root = mediaRoot();
      if (root == null || candidate == null || !candidate.startsWith("https://")) {
        return null;
      }
      String baseName = sha256(snapshot.cacheKey()) + "-" + snapshot.mediaKind;
      File partial = new File(root, baseName + ".part");
      HttpURLConnection connection = null;
      InputStream input = null;
      OutputStream output = null;
      try {
        URL url = new URL(candidate);
        for (int redirect = 0; redirect < 4; redirect++) {
          connection = (HttpURLConnection) url.openConnection();
          connection.setConnectTimeout(10_000);
          connection.setReadTimeout(20_000);
          connection.setInstanceFollowRedirects(false);
          connection.setRequestProperty("User-Agent", "TikTok 46.2.3 Android");
          int response = connection.getResponseCode();
          if (response >= 300 && response < 400) {
            String location = connection.getHeaderField("Location");
            connection.disconnect();
            connection = null;
            if (location == null) {
              return null;
            }
            url = new URL(url, location);
            if (!"https".equalsIgnoreCase(url.getProtocol())) {
              return null;
            }
            continue;
          }
          if (response < 200 || response >= 300) {
            logStickerDownloadFailure(snapshot, "HTTP " + response);
            return null;
          }
          break;
        }
        if (connection == null) {
          return null;
        }
        long contentLength = connection.getContentLengthLong();
        if (contentLength > limit) {
          logStickerDownloadFailure(snapshot, "response is too large");
          return null;
        }
        String mimeType = connection.getContentType();
        if (!isAllowedMime(snapshot.mediaKind, mimeType)) {
          logStickerDownloadFailure(snapshot, "unsupported MIME type " + mimeType);
          return null;
        }
        input = new BufferedInputStream(connection.getInputStream());
        output = new BufferedOutputStream(new FileOutputStream(partial));
        byte[] buffer = new byte[32 * 1024];
        long total = 0L;
        int read;
        while ((read = input.read(buffer)) != -1) {
          total += read;
          if (total > limit) {
            throw new IOException("Media exceeds private-cache limit");
          }
          output.write(buffer, 0, read);
        }
        output.flush();
        closeQuietly(output);
        output = null;
        String extension = extensionFor(mimeType, snapshot.mediaKind);
        File destination = new File(root, baseName + extension);
        if (!partial.renameTo(destination)) {
          logStickerDownloadFailure(snapshot, "cache file rename failed");
          return null;
        }
        return new DownloadedMedia(destination.getName(), mimeType, total);
      } catch (Throwable error) {
        logStickerDownloadFailure(snapshot, error.getClass().getSimpleName());
        return null;
      } finally {
        closeQuietly(input);
        closeQuietly(output);
        if (connection != null) {
          connection.disconnect();
        }
        if (partial.exists()) {
          partial.delete();
        }
      }
    }

    private static void logStickerDownloadFailure(Snapshot snapshot, String reason) {
      if ("sticker".equals(snapshot.mediaKind)) {
        Log.d(
            TAG,
            "Sticker cache candidate failed for "
                + diagnosticKey(snapshot.identity())
                + ": "
                + reason);
      }
    }

    private static boolean isAllowedMime(String kind, String mimeType) {
      if (mimeType == null || mimeType.length() == 0) {
        return true;
      }
      String normalized = mimeType.toLowerCase(Locale.ROOT);
      if (normalized.startsWith("application/octet-stream")) {
        return true;
      }
      if ("voice".equals(kind)) {
        return normalized.startsWith("audio/") || normalized.startsWith("video/mp4");
      }
      return normalized.startsWith("image/");
    }

    private static String extensionFor(String mimeType, String kind) {
      String normalized = mimeType == null ? "" : mimeType.toLowerCase(Locale.ROOT);
      if (normalized.contains("webp")) {
        return ".webp";
      }
      if (normalized.contains("gif")) {
        return ".gif";
      }
      if (normalized.contains("png")) {
        return ".png";
      }
      if (normalized.contains("jpeg") || normalized.contains("jpg")) {
        return ".jpg";
      }
      if (normalized.contains("ogg")) {
        return ".ogg";
      }
      if (normalized.contains("mpeg")) {
        return ".mp3";
      }
      if (normalized.contains("mp4") || normalized.contains("aac")) {
        return ".m4a";
      }
      return "voice".equals(kind) ? ".audio" : ".image";
    }
  }

  private static final class DownloadedMedia {
    final String relativePath;
    final String mimeType;
    final long byteCount;

    DownloadedMedia(String relativePath, String mimeType, long byteCount) {
      this.relativePath = relativePath;
      this.mimeType = mimeType;
      this.byteCount = byteCount;
    }
  }

  private static final class StickerBinding implements Runnable {
    final WeakReference<TextView> textView;
    final WeakReference<Object> message;
    final String expectedText;

    StickerBinding(TextView textView, Object message, String expectedText) {
      this.textView = new WeakReference<TextView>(textView);
      this.message = new WeakReference<Object>(message);
      this.expectedText = expectedText;
    }

    @Override
    public void run() {
      TextView currentTextView = textView.get();
      Object currentMessage = message.get();
      if (currentTextView == null
          || currentMessage == null
          || !expectedText.equals(String.valueOf(currentTextView.getText()))) {
        return;
      }
      bindRecallInternal(currentTextView, currentMessage);
    }
  }

  private static final class OpenSpan extends ClickableSpan {
    final Snapshot snapshot;
    final int color;

    OpenSpan(Snapshot snapshot, int color) {
      this.snapshot = snapshot;
      this.color = color;
    }

    @Override
    public void onClick(View widget) {
      openSnapshot(widget.getContext(), snapshot);
    }

    @Override
    public void updateDrawState(TextPaint drawState) {
      drawState.setColor(color);
      drawState.setUnderlineText(false);
    }
  }

  private static final class PlayerCleanup
      implements MediaPlayer.OnCompletionListener, MediaPlayer.OnErrorListener {
    @Override
    public void onCompletion(MediaPlayer player) {
      cleanup(player);
    }

    @Override
    public boolean onError(MediaPlayer player, int what, int extra) {
      cleanup(player);
      return true;
    }

    private void cleanup(MediaPlayer player) {
      try {
        player.release();
      } catch (Throwable ignored) {
        // Already released.
      }
      if (mediaPlayer == player) {
        mediaPlayer = null;
      }
    }
  }

  private static final class ToastTask implements Runnable {
    final String message;

    ToastTask(String message) {
      this.message = message;
    }

    @Override
    public void run() {
      Context currentContext = context;
      if (currentContext != null) {
        FoTokFont.toast(currentContext, message);
      }
    }
  }
}
