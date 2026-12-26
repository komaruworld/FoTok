package dev.fotok.bridge;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.BitmapFactory;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;

/** Downloads a sticker candidate, converts it, and publishes it to the media gallery. */
public final class FoTokStickerDownloadTask implements Runnable {
  private static final int BUFFER_SIZE = 8192;
  private static final int MAX_DOWNLOAD_BYTES = 32 * 1024 * 1024;
  private static final String TAG = "FoTokStickerDownload";

  private final Context context;
  private final String id;
  private final String sourceFormat;
  private final List<String> urls;
  private final String[] original;

  public FoTokStickerDownloadTask(
      Context context, List<String> urls, String id, String sourceFormat) {
    this.context = context;
    this.urls = urls;
    this.id = id;
    this.sourceFormat = sourceFormat;
    this.original = FoTokStickerOriginal.snapshot(urls);
  }

  @Override
  public void run() {
    if (saveOriginal()) {
      return;
    }
    Throwable lastError = null;
    for (String url : urls) {
      File converted = null;
      try {
        byte[] source =
            FoTokPhotoDownloader.decryptForUrl(
                url, download(FoTokPhotoDownloader.stripUrlKey(url)));
        converted = FoTokStickerTranscoder.convert(context, source);
        String targetFormat = FoTokStickerTranscoder.formatOf(converted);
        publish(converted, targetFormat);
        FoTokFont.toast(context, "Стикер сохранён как ." + targetFormat);
        return;
      } catch (FoTokDownloadFolder.Unavailable error) {
        FoTokDownloadFolder.showError(context);
        return;
      } catch (Throwable error) {
        lastError = error;
        Log.w(TAG, "Sticker CDN candidate failed: " + url, error);
      } finally {
        if (converted != null && !converted.delete()) {
          Log.w(TAG, "Unable to delete temporary sticker export " + converted);
        }
      }
    }
    Log.e(TAG, "Every sticker candidate failed; source format=" + sourceFormat, lastError);
    FoTokFont.toast(context, "Не удалось скачать или преобразовать стикер");
  }

  private boolean saveOriginal() {
    try {
      for (String url : FoTokStickerOriginal.resolve(original)) {
        File temporary = null;
        try {
          byte[] bytes = download(url);
          BitmapFactory.Options bounds = new BitmapFactory.Options();
          bounds.inJustDecodeBounds = true;
          BitmapFactory.decodeByteArray(bytes, 0, bytes.length, bounds);
          String format = originalFormat(bounds.outMimeType);
          if (format == null || bounds.outWidth <= 0 || bounds.outHeight <= 0) {
            continue;
          }
          long stickerPixels = (long) Integer.parseInt(original[4]) * Integer.parseInt(original[5]);
          if ((long) bounds.outWidth * bounds.outHeight < stickerPixels) {
            continue;
          }
          temporary = File.createTempFile("sticker-original-", "." + format, context.getCacheDir());
          try (FileOutputStream stream = new FileOutputStream(temporary)) {
            stream.write(bytes);
          }
          publish(temporary, format, bounds.outMimeType, "original_");
          FoTokFont.toast(context, "Фото сохранено");
          return true;
        } catch (FoTokDownloadFolder.Unavailable error) {
          FoTokDownloadFolder.showError(context);
          return true;
        } catch (Exception error) {
          Log.w(TAG, "Original photo unavailable; retaining sticker fallback");
        } finally {
          if (temporary != null) {
            temporary.delete();
          }
        }
      }
    } catch (Exception error) {
      Log.w(TAG, "Original photo lookup unavailable; retaining sticker fallback");
    }
    return false;
  }

  private static String originalFormat(String mime) {
    if ("image/jpeg".equals(mime)) {
      return "jpg";
    }
    if ("image/png".equals(mime)) {
      return "png";
    }
    if ("image/webp".equals(mime)) {
      return "webp";
    }
    if ("image/heif".equals(mime) || "image/heic".equals(mime)) {
      return "heic";
    }
    if ("image/avif".equals(mime)) {
      return "avif";
    }
    return null;
  }

  private static void copy(InputStream input, OutputStream output) throws IOException {
    byte[] buffer = new byte[BUFFER_SIZE];
    int read;
    while ((read = input.read(buffer)) != -1) {
      output.write(buffer, 0, read);
    }
  }

  private static byte[] download(String urlString) throws IOException {
    HttpURLConnection connection = null;
    InputStream input = null;
    try {
      connection = (HttpURLConnection) new URL(urlString).openConnection();
      connection.setConnectTimeout(15_000);
      connection.setReadTimeout(20_000);
      connection.setInstanceFollowRedirects(true);
      connection.setRequestProperty("User-Agent", "TikTok");
      int status = connection.getResponseCode();
      if (status < 200 || status >= 300) {
        throw new IOException("Sticker request failed with HTTP " + status);
      }
      input = connection.getInputStream();
      ByteArrayOutputStream output = new ByteArrayOutputStream();
      byte[] buffer = new byte[BUFFER_SIZE];
      int read;
      int total = 0;
      while ((read = input.read(buffer)) != -1) {
        total += read;
        if (total > MAX_DOWNLOAD_BYTES) {
          throw new IOException("Sticker exceeds the 32 MiB safety limit");
        }
        output.write(buffer, 0, read);
      }
      return output.toByteArray();
    } finally {
      if (input != null) {
        try {
          input.close();
        } catch (Throwable ignored) {
          // Preserve the original download failure.
        }
      }
      if (connection != null) {
        connection.disconnect();
      }
    }
  }

  private void publish(File source, String format) throws IOException {
    publish(source, format, FoTokStickerFormat.mimeType(format), "");
  }

  private void publish(File source, String format, String mimeType, String kind)
      throws IOException {
    String name =
        "FoTok_sticker_" + kind + sanitizeId(id) + "_" + System.currentTimeMillis() + "." + format;
    Uri folder = FoTokDownloadFolder.selected(context, FoTokDownloadFolder.STICKERS);
    if (folder != null) {
      try (InputStream input = new FileInputStream(source)) {
        FoTokDownloadFolder.save(context, folder, name, mimeType, input);
      }
    } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
      publishWithMediaStore(source, name, mimeType, format);
    } else {
      publishLegacy(source, name, mimeType, format);
    }
  }

  private void publishLegacy(File source, String name, String mimeType, String format)
      throws IOException {
    String directoryName =
        FoTokStickerFormat.isVideo(format)
            ? Environment.DIRECTORY_MOVIES
            : Environment.DIRECTORY_PICTURES;
    File directory =
        new File(Environment.getExternalStoragePublicDirectory(directoryName), "FoTok/Stickers");
    if (!directory.exists() && !directory.mkdirs()) {
      throw new IOException("Unable to create the sticker gallery directory");
    }
    File destination = new File(directory, name);
    copyFile(source, destination);
    MediaScannerConnection.scanFile(
        context, new String[] {destination.getAbsolutePath()}, new String[] {mimeType}, null);
  }

  private void publishWithMediaStore(File source, String name, String mimeType, String format)
      throws IOException {
    ContentValues values = new ContentValues();
    values.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
    values.put(MediaStore.MediaColumns.MIME_TYPE, mimeType);
    values.put(MediaStore.MediaColumns.RELATIVE_PATH, FoTokStickerFormat.relativeDirectory(format));
    values.put(MediaStore.MediaColumns.IS_PENDING, 1);

    ContentResolver resolver = context.getContentResolver();
    Uri destination = resolver.insert(FoTokStickerFormat.mediaCollection(format), values);
    if (destination == null) {
      throw new IOException("MediaStore insert returned null");
    }
    boolean success = false;
    try {
      InputStream input = new FileInputStream(source);
      OutputStream output = resolver.openOutputStream(destination, "w");
      if (output == null) {
        input.close();
        throw new IOException("MediaStore output stream returned null");
      }
      try {
        copy(input, output);
        output.flush();
      } finally {
        try {
          input.close();
        } finally {
          output.close();
        }
      }
      ContentValues ready = new ContentValues();
      ready.put(MediaStore.MediaColumns.IS_PENDING, 0);
      if (resolver.update(destination, ready, null, null) <= 0) {
        throw new IOException("MediaStore did not publish the sticker");
      }
      success = true;
    } finally {
      if (!success) {
        resolver.delete(destination, null, null);
      }
    }
  }

  private static void copyFile(File source, File destination) throws IOException {
    InputStream input = new FileInputStream(source);
    OutputStream output = new FileOutputStream(destination, false);
    try {
      copy(input, output);
      output.flush();
    } finally {
      try {
        input.close();
      } finally {
        output.close();
      }
    }
  }

  private static String sanitizeId(String value) {
    if (value == null || value.isEmpty()) {
      return "sticker";
    }
    String safe = value.replaceAll("[^A-Za-z0-9_-]", "_");
    if (safe.isEmpty()) {
      return "sticker";
    }
    return safe.length() > 48 ? safe.substring(0, 48) : safe;
  }
}
