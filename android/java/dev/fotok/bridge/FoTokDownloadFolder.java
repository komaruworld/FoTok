package dev.fotok.bridge;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;

/** Storage Access Framework destinations shared by the FoTok download actions. */
final class FoTokDownloadFolder {
  static final String MEDIA = "fotok.download.media_folder";
  static final String STICKERS = "fotok.download.sticker_folder";
  static final int ACCESS =
      Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;

  private FoTokDownloadFolder() {}

  private static SharedPreferences preferences(Context context) {
    return context.getSharedPreferences("fotok", Context.MODE_PRIVATE);
  }

  static Uri selected(Context context, String key) {
    String value = preferences(context).getString(key, null);
    return value == null ? null : Uri.parse(value);
  }

  static String summary(Context context, String key) {
    return preferences(context).getString(key + ".name", "По умолчанию");
  }

  private static Uri directory(Uri tree) {
    return DocumentsContract.buildDocumentUriUsingTree(
        tree, DocumentsContract.getTreeDocumentId(tree));
  }

  /** Query the provider off the UI thread, before replacing the previous selection. */
  static String writableName(ContentResolver resolver, Uri tree) {
    String[] columns = {Document.COLUMN_DISPLAY_NAME, Document.COLUMN_FLAGS};
    try (Cursor cursor = resolver.query(directory(tree), columns, null, null, null)) {
      if (cursor == null || !cursor.moveToFirst()
          || (cursor.getInt(1) & Document.FLAG_DIR_SUPPORTS_CREATE) == 0) {
        return null;
      }
      if ("com.android.externalstorage.documents".equals(tree.getAuthority())) {
        String id = DocumentsContract.getTreeDocumentId(tree);
        return id.startsWith("primary:") ? id.substring("primary:".length()) : id;
      }
      return cursor.getString(0);
    }
  }

  static void replace(Context context, String key, Uri tree, String name) {
    Uri previous = selected(context, key);
    ContentResolver resolver = context.getContentResolver();
    if (tree != null) {
      resolver.takePersistableUriPermission(tree, ACCESS);
    }
    preferences(context).edit()
        .putString(key, tree == null ? null : tree.toString())
        .putString(key + ".name", name)
        .apply();

    // Both rows may point to the same tree. Release only the last reference.
    String other = MEDIA.equals(key) ? STICKERS : MEDIA;
    if (previous != null && !previous.equals(tree) && !previous.equals(selected(context, other))) {
      try {
        resolver.releasePersistableUriPermission(previous, ACCESS);
      } catch (SecurityException ignored) {
        // Android may already have revoked access.
      }
    }
  }

  static void showError(Context context) {
    FoTokFont.toast(
        context, FoTokLanguage.text(context, "Папка недоступна. Выберите другую папку"));
  }

  /** A different download URL cannot fix a destination error. */
  static final class Unavailable extends IOException {
    Unavailable(Exception cause) {
      super(cause);
    }
  }

  static boolean saveMedia(
      Context context, HttpURLConnection connection, String baseName, String extension, String mime)
      throws IOException {
    Uri tree = selected(context, MEDIA);
    if (tree == null) {
      return false;
    }
    try (InputStream input = connection.getInputStream()) {
      save(context, tree, baseName + extension, mime, input);
    }
    return true;
  }

  static void save(Context context, Uri tree, String name, String mime, InputStream input)
      throws IOException {
    ContentResolver resolver = context.getContentResolver();
    Uri file = null;
    boolean saved = false;
    boolean reading = false;
    try {
      file = DocumentsContract.createDocument(resolver, directory(tree), mime, name);
      if (file == null) {
        throw new IOException("Unable to create document");
      }
      try (OutputStream output = resolver.openOutputStream(file, "w")) {
        if (output == null) {
          throw new IOException("Unable to open document");
        }
        byte[] buffer = new byte[32768];
        boolean empty = true;
        while (true) {
          reading = true;
          int count = input.read(buffer);
          if (count < 0 && empty) {
            throw new IOException("Empty media response");
          }
          reading = false;
          if (count < 0) {
            break;
          }
          output.write(buffer, 0, count);
          empty = false;
        }
      }
      saved = true;
    } catch (IOException | RuntimeException error) {
      if (reading) {
        throw error;
      }
      throw new Unavailable(error);
    } finally {
      if (!saved && file != null) {
        try {
          DocumentsContract.deleteDocument(resolver, file);
        } catch (IOException | RuntimeException ignored) {
          // Preserve the original failure when the provider also rejects cleanup.
        }
      }
    }
  }
}
