package dev.fotok.bridge;

import android.Manifest;
import android.app.Activity;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.service.notification.StatusBarNotification;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

/** Coordinates background checks, verified downloads, and the system installer. */
public final class FoTokUpdates {
  static final String ACTION_SKIP = "dev.fotok.bridge.ota.SKIP";
  static final String ACTION_INSTALL_RESULT = "dev.fotok.bridge.ota.INSTALL_RESULT";
  static final String EXTRA_CHANNEL = "ota.channel";
  static final String EXTRA_ID = "ota.id";
  static final String STABLE = "stable";
  static final String BETA = "beta";
  static final String NOTIFY = "notify";
  static final String AUTO = "auto";
  static final String MANUAL = "manual";

  private static final String TAG = "FoTokUpdates";
  private static final String NOTIFICATION_CHANNEL = "fotok_updates";
  private static final int NOTICE_ID = 0x464F5480;
  private static final int INSTALL_NOTICE_ID = 0x464F5483;
  private static final int CHECK_JOB_ID = 0x464F5481;
  private static final int DOWNLOAD_JOB_ID = 0x464F5482;
  private static final int MUTABLE_PENDING_INTENT = 0x02000000;
  private static final Handler MAIN = new Handler(Looper.getMainLooper());
  private static final ExecutorService WORK = Executors.newSingleThreadExecutor();
  private static Intent pendingConfirmation;
  private static boolean staging;

  private FoTokUpdates() {}

  public static void start(Context context) {
    try {
      refreshJobs(context);
    } catch (RuntimeException error) {
      Log.w(TAG, "Cannot schedule update checks", error);
    }
  }

  public static void show(Context context) {
    Intent intent = openIntent(context);
    if (!(context instanceof Activity)) {
      intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    }
    context.startActivity(intent);
  }

  static Future<?> run(Runnable task) {
    return WORK.submit(task);
  }

  static void deliver(Runnable task) {
    MAIN.post(task);
  }

  static SharedPreferences preferences(Context context) {
    return context.getSharedPreferences("fotok_updates", Context.MODE_PRIVATE);
  }

  static String channel(Context context) {
    return preferences(context).getString("channel", STABLE);
  }

  static String mode(Context context) {
    return preferences(context).getString("mode", NOTIFY);
  }

  static boolean unmeteredOnly(Context context) {
    return preferences(context).getBoolean("unmetered", true);
  }

  static boolean skipped(Context context, FoTokOtaClient.Update update) {
    return update.id.equals(preferences(context).getString("skipped." + update.channel, ""));
  }

  static void skip(Context context, String channel, String id) {
    if (id == null || (!BETA.equals(channel) && !STABLE.equals(channel))) {
      return;
    }
    preferences(context).edit().putString("skipped." + channel, id).apply();
    if (id.equals(preferences(context).getString("installer.id", ""))) {
      abandonAutomatic(context);
    }
    cancelNotice(context);
  }

  static void unskip(Context context, FoTokOtaClient.Update update) {
    preferences(context).edit().remove("skipped." + update.channel)
        .remove("notified." + update.channel).apply();
  }

  static void changePreferences(Context context) {
    JobScheduler scheduler = context.getSystemService(JobScheduler.class);
    scheduler.cancel(CHECK_JOB_ID);
    scheduler.cancel(DOWNLOAD_JOB_ID);
    if (!AUTO.equals(mode(context))
        || !channel(context).equals(preferences(context).getString("installer.channel", ""))) {
      abandonAutomatic(context);
    }
    cancelNotice(context);
    start(context);
  }

  private static void refreshJobs(Context context) {
    JobScheduler scheduler = context.getSystemService(JobScheduler.class);
    if (!FoTokOtaClient.isConfigured() || MANUAL.equals(mode(context))) {
      scheduler.cancel(CHECK_JOB_ID);
      scheduler.cancel(DOWNLOAD_JOB_ID);
      return;
    }
    long hours = BETA.equals(channel(context)) ? 1 : 6;
    if (!hasJob(scheduler, CHECK_JOB_ID)) {
      scheduler.schedule(new JobInfo.Builder(CHECK_JOB_ID, jobName(context))
          .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY)
          .setPeriodic(TimeUnit.HOURS.toMillis(hours))
          .setPersisted(true)
          .build());
    }
  }

  private static ComponentName jobName(Context context) {
    return new ComponentName(context, FoTokUpdatesJob.class);
  }

  private static void waitForUnmetered(Context context) {
    JobScheduler scheduler = context.getSystemService(JobScheduler.class);
    if (!hasJob(scheduler, DOWNLOAD_JOB_ID)) {
      scheduler.schedule(new JobInfo.Builder(DOWNLOAD_JOB_ID, jobName(context))
          .setRequiredNetworkType(JobInfo.NETWORK_TYPE_UNMETERED)
          .setRequiresStorageNotLow(true)
          .build());
    }
  }

  private static boolean hasJob(JobScheduler scheduler, int id) {
    for (JobInfo job : scheduler.getAllPendingJobs()) {
      if (job.getId() == id) {
        return true;
      }
    }
    return false;
  }

  static Future<?> checkInBackground(Context context, Runnable finished) {
    return run(() -> {
      try {
        String channel = channel(context);
        if (MANUAL.equals(mode(context)) || Thread.currentThread().isInterrupted()) {
          return;
        }
        FoTokOtaClient.Update update = FoTokOtaClient.check(context, channel,
            () -> !shouldContinue(context, channel));
        if (update == null || skipped(context, update) || !shouldContinue(context, channel)) {
          return;
        }
        boolean ready = readyApk(context, update) != null;
        if (!ready && AUTO.equals(mode(context)) && update.canDownloadAutomatically()) {
          if (networkAllowed(context)) {
            try {
              File apk = FoTokOtaClient.download(context, update, false,
                  () -> !shouldContinue(context, channel) || !AUTO.equals(mode(context))
                      || !networkAllowed(context) || skipped(context, update));
              if (shouldContinue(context, channel) && AUTO.equals(mode(context))
                  && !skipped(context, update)) {
                saveReady(context, update, apk);
                ready = true;
              } else {
                apk.delete();
              }
            } catch (Exception error) {
              if (!shouldContinue(context, channel)) {
                return;
              }
              Log.d(TAG, "Automatic download failed", error);
            }
          } else if (unmeteredOnly(context)) {
            waitForUnmetered(context);
          }
        }
        if (ready && automaticInstall(context, update, channel)) {
          return;
        }
        if (shouldContinue(context, channel) && !skipped(context, update)) {
          postUpdate(context, update, ready);
        }
      } catch (Exception error) {
        if (!Thread.currentThread().isInterrupted()) {
          Log.d(TAG, "Background update check failed", error);
        }
      } finally {
        deliver(finished);
      }
    });
  }

  private static boolean automaticInstall(Context context, FoTokOtaClient.Update update,
      String channel) {
    SharedPreferences settings = preferences(context);
    if (Build.VERSION.SDK_INT < 34 || !update.canDownloadAutomatically() || !networkAllowed(context)
        || !AUTO.equals(mode(context)) || !shouldContinue(context, channel) || skipped(context, update)
        || !context.getPackageManager().canRequestPackageInstalls()
        || update.id.equals(settings.getString("installer.autoAttempt", ""))) {
      return false;
    }
    File file = readyApk(context, update);
    if (file == null || !beginInstall(context)) {
      return false;
    }
    try {
      settings.edit().putString("installer.autoAttempt", update.id).apply();
      install(context, update, file, true);
      return true;
    } catch (Exception error) {
      Log.d(TAG, "Cannot stage automatic installation", error);
      return false;
    } finally {
      endStaging();
    }
  }

  private static boolean shouldContinue(Context context, String channel) {
    return !Thread.currentThread().isInterrupted() && channel.equals(channel(context))
        && !MANUAL.equals(mode(context));
  }

  private static boolean networkAllowed(Context context) {
    ConnectivityManager manager = context.getSystemService(ConnectivityManager.class);
    NetworkCapabilities network = manager.getNetworkCapabilities(manager.getActiveNetwork());
    return network != null && (!unmeteredOnly(context)
        || network.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_METERED));
  }

  static File readyApk(Context context, FoTokOtaClient.Update update) {
    SharedPreferences settings = preferences(context);
    if (!update.id.equals(settings.getString("ready.id", ""))) {
      return null;
    }
    File file = savedFile(context, settings);
    return file != null && file.isFile() ? file : null;
  }

  private static File savedFile(Context context, SharedPreferences settings) {
    String name = settings.getString("ready.file", "");
    if (name.isEmpty() || name.contains("/") || ".".equals(name) || "..".equals(name)) {
      return null;
    }
    return new File(new File(context.getCacheDir(), "fotok-ota"), name);
  }

  static void saveReady(Context context, FoTokOtaClient.Update update, File file) {
    SharedPreferences settings = preferences(context);
    File previous = savedFile(context, settings);
    settings.edit().putString("ready.id", update.id)
        .putString("ready.file", file.getName()).apply();
    if (previous != null && !previous.equals(file)) {
      previous.delete();
    }
  }

  static void discardReady(Context context) {
    SharedPreferences settings = preferences(context);
    File file = savedFile(context, settings);
    settings.edit().remove("ready.id").remove("ready.file").apply();
    if (file != null) {
      file.delete();
    }
  }

  static boolean mayNotify(Context context) {
    NotificationManager manager = context.getSystemService(NotificationManager.class);
    return manager.areNotificationsEnabled()
        && (Build.VERSION.SDK_INT < 33 || context.checkSelfPermission(
            Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED);
  }

  private static void postUpdate(Context context, FoTokOtaClient.Update update, boolean ready) {
    String marker = "notified." + update.channel;
    String identity = update.id + (ready ? ":ready" : ":available");
    SharedPreferences settings = preferences(context);
    if (!mayNotify(context) || identity.equals(settings.getString(marker, ""))) {
      return;
    }
    Intent skip = new Intent(context, FoTokUpdatesReceiver.class).setAction(ACTION_SKIP)
        .putExtra(EXTRA_CHANNEL, update.channel).putExtra(EXTRA_ID, update.id);
    PendingIntent dismiss = PendingIntent.getBroadcast(context, update.id.hashCode(), skip,
        PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
    String title = ready ? "Обновление FoTok готово" : "Доступно обновление FoTok";
    Notification.Builder notice = notification(context, title, update.version);
    notice.addAction(new Notification.Action.Builder(null, text(context, "Пропустить версию"),
        dismiss).build());
    context.getSystemService(NotificationManager.class).notify(NOTICE_ID, notice.build());
    settings.edit().putString(marker, identity).apply();
  }

  private static Notification.Builder notification(Context context, String title, String detail) {
    NotificationManager manager = context.getSystemService(NotificationManager.class);
    Notification.Builder builder;
    if (Build.VERSION.SDK_INT >= 26) {
      manager.createNotificationChannel(new NotificationChannel(NOTIFICATION_CHANNEL,
          text(context, "Обновления FoTok"), NotificationManager.IMPORTANCE_DEFAULT));
      builder = new Notification.Builder(context, NOTIFICATION_CHANNEL);
    } else {
      builder = new Notification.Builder(context);
    }
    PendingIntent open = PendingIntent.getActivity(context, 0, openIntent(context),
        PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
    return builder.setSmallIcon(android.R.drawable.stat_sys_download_done)
        .setContentTitle(text(context, title)).setContentText(detail)
        .setContentIntent(open).setAutoCancel(true);
  }

  private static Intent openIntent(Context context) {
    return new Intent(context, FoTokUpdatesActivity.class)
        .addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_SINGLE_TOP);
  }

  private static void cancelNotice(Context context) {
    context.getSystemService(NotificationManager.class).cancel(NOTICE_ID);
  }

  static synchronized boolean beginInstall(Context context) {
    if (installPending(context)) {
      return false;
    }
    staging = true;
    return true;
  }

  static synchronized void endStaging() {
    staging = false;
  }

  static synchronized boolean installPending(Context context) {
    if (staging || pendingConfirmation != null) {
      return true;
    }
    SharedPreferences settings = preferences(context);
    int id = settings.getInt("installer.session", -1);
    if (id < 0) {
      return false;
    }
    PackageInstaller installer = context.getPackageManager().getPackageInstaller();
    if (installer.getSessionInfo(id) != null) {
      return true;
    }
    clearInstaller(settings);
    return false;
  }

  private static void clearInstaller(SharedPreferences settings) {
    settings.edit().remove("installer.session").remove("installer.auto")
        .remove("installer.id").remove("installer.channel").remove("installer.confirmation").apply();
  }

  private static synchronized void abandonAutomatic(Context context) {
    SharedPreferences settings = preferences(context);
    int id = settings.getInt("installer.session", -1);
    if (id >= 0 && settings.getBoolean("installer.auto", false)) {
      abandon(context.getPackageManager().getPackageInstaller(), id);
      clearInstaller(settings);
      pendingConfirmation = null;
      context.getSystemService(NotificationManager.class).cancel(INSTALL_NOTICE_ID);
    }
  }

  private static void abandon(PackageInstaller installer, int id) {
    try {
      installer.abandonSession(id);
    } catch (IllegalStateException | SecurityException error) {
      Log.d(TAG, "Installation session already closed", error);
    }
  }

  static void install(Context context, FoTokOtaClient.Update update, File apk, boolean automatic)
      throws Exception {
    FoTokOtaClient.verifyReadyApk(context, apk, update.sha256, update.order);
    PackageInstaller installer = context.getPackageManager().getPackageInstaller();
    PackageInstaller.SessionParams params =
        new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
    params.setAppPackageName(context.getPackageName());
    params.setSize(apk.length());
    if (Build.VERSION.SDK_INT >= 31) {
      params.setRequireUserAction(automatic
          ? PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED
          : PackageInstaller.SessionParams.USER_ACTION_REQUIRED);
    }
    int sessionId = installer.createSession(params);
    try (PackageInstaller.Session session = installer.openSession(sessionId);
        FileInputStream input = new FileInputStream(apk);
        OutputStream output = session.openWrite("base.apk", 0, apk.length())) {
      byte[] buffer = new byte[128 * 1024];
      int count;
      while ((count = input.read(buffer)) != -1) {
        if (Thread.currentThread().isInterrupted()) {
          throw new IOException("Installation cancelled");
        }
        output.write(buffer, 0, count);
      }
      session.fsync(output);
    } catch (Exception error) {
      abandon(installer, sessionId);
      throw error;
    }

    try (PackageInstaller.Session session = installer.openSession(sessionId)) {
      Intent callback = new Intent(context, FoTokUpdatesReceiver.class)
          .setAction(ACTION_INSTALL_RESULT);
      int flags = PendingIntent.FLAG_UPDATE_CURRENT;
      if (Build.VERSION.SDK_INT >= 31) {
        flags |= MUTABLE_PENDING_INTENT;
      }
      PendingIntent result = PendingIntent.getBroadcast(context, sessionId, callback, flags);
      synchronized (FoTokUpdates.class) {
        if (Thread.currentThread().isInterrupted() || (automatic &&
            (!AUTO.equals(mode(context)) || !update.channel.equals(channel(context))
                || skipped(context, update) || !networkAllowed(context)))) {
          throw new IOException("Installation cancelled");
        }
        preferences(context).edit().putInt("installer.session", sessionId)
            .putBoolean("installer.auto", automatic).putString("installer.id", update.id)
            .putString("installer.channel", update.channel).commit();
        if (automatic && Build.VERSION.SDK_INT >= 34) {
          installer.commitSessionAfterInstallConstraintsAreMet(sessionId, result.getIntentSender(),
              new PackageInstaller.InstallConstraints.Builder()
                  .setAppNotForegroundRequired().build(), TimeUnit.MINUTES.toMillis(30));
        } else {
          session.commit(result.getIntentSender());
        }
      }
    } catch (Exception error) {
      clearInstaller(preferences(context));
      abandon(installer, sessionId);
      throw error;
    }
  }

  static synchronized boolean confirmationPending(Context context) {
    return preferences(context).getBoolean("installer.confirmation", false);
  }

  static synchronized boolean confirmInstall(Activity activity) {
    Intent confirmation = pendingConfirmation;
    pendingConfirmation = null;
    NotificationManager manager = activity.getSystemService(NotificationManager.class);
    if (confirmation != null) {
      activity.startActivity(confirmation);
      manager.cancel(INSTALL_NOTICE_ID);
      return true;
    }
    for (StatusBarNotification notice : manager.getActiveNotifications()) {
      if (notice.getId() == INSTALL_NOTICE_ID && notice.getNotification().contentIntent != null) {
        try {
          notice.getNotification().contentIntent.send();
          manager.cancel(INSTALL_NOTICE_ID);
          return true;
        } catch (PendingIntent.CanceledException error) {
          Log.d(TAG, "Installer confirmation expired", error);
        }
      }
    }
    SharedPreferences settings = preferences(activity);
    if (settings.getBoolean("installer.confirmation", false)) {
      int id = settings.getInt("installer.session", -1);
      abandon(activity.getPackageManager().getPackageInstaller(), id);
      clearInstaller(settings);
    }
    return false;
  }

  static synchronized void onInstallResult(Context context, Intent intent) {
    SharedPreferences settings = preferences(context);
    int session = settings.getInt("installer.session", -1);
    if (session < 0 || intent.getIntExtra(PackageInstaller.EXTRA_SESSION_ID, -1) != session) {
      return;
    }
    int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
    if (status == PackageInstaller.STATUS_PENDING_USER_ACTION) {
      pendingConfirmation = Build.VERSION.SDK_INT >= 33
          ? intent.getParcelableExtra(Intent.EXTRA_INTENT, Intent.class)
          : intent.getParcelableExtra(Intent.EXTRA_INTENT);
      if (pendingConfirmation != null) {
        settings.edit().putBoolean("installer.confirmation", true).apply();
        boolean opensImmediately = !settings.getBoolean("installer.auto", false)
            && FoTokUpdatesActivity.presentConfirmation();
        if (!opensImmediately && mayNotify(context)) {
          PendingIntent open = PendingIntent.getActivity(context, session, pendingConfirmation,
              PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
          context.getSystemService(NotificationManager.class).notify(INSTALL_NOTICE_ID,
              notification(context, "Подтвердите установку FoTok",
                  text(context, "Откройте установщик Android")).setContentIntent(open).build());
        }
        return;
      }
    }
    boolean automatic = settings.getBoolean("installer.auto", false);
    clearInstaller(settings);
    pendingConfirmation = null;
    context.getSystemService(NotificationManager.class).cancel(INSTALL_NOTICE_ID);
    if (status == PackageInstaller.STATUS_SUCCESS) {
      discardReady(context);
      cancelNotice(context);
    } else if (automatic) {
      abandon(context.getPackageManager().getPackageInstaller(), session);
      if (mayNotify(context)) {
        context.getSystemService(NotificationManager.class).notify(NOTICE_ID,
            notification(context, "Обновление FoTok готово",
                text(context, "Откройте установщик Android")).build());
      }
    }
    FoTokUpdatesActivity.finishedInstalling(status);
  }

  static String text(Context context, String source) {
    return FoTokUpdatesText.text(context, source);
  }
}
