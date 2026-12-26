package dev.fotok.bridge;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import com.ss.android.ugc.aweme.base.model.UrlModel;
import com.ss.android.ugc.aweme.comment.model.Comment;
import com.ss.android.ugc.aweme.comment.model.CommentImageStruct;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

public final class FoTokPhotoDownloader {
  private static final int BUFFER_SIZE = 8192;
  private static final String DISPLAY_FULL = "full";
  private static final String DISPLAY_PLAY = "play";
  private static final String DISPLAY_PREVIEW = "preview";
  private static final int GCM_NONCE_BYTES = 12;
  private static final int GCM_TAG_BITS = 128;
  private static final String IMAGE_MEDIA_TYPE = "IMG";
  private static final int MAX_DOWNLOAD_BYTES = 64 * 1024 * 1024;
  private static final String RELATIVE_DIRECTORY = "Pictures/FoTok";
  private static final String TAG = "FoTokPhotoDownload";
  // TikTok appends the decryption key to encrypted DM media URLs after this marker.
  private static final String URL_KEY_MARKER = "%%secretKey=";
  private static final String URL_KEY_SEPARATOR = "%%";

  private FoTokPhotoDownloader() {}

  /** Returns whether the comment carries at least one downloadable photo. */
  public static boolean hasCommentPhotos(Object comment) {
    return !commentPhotos(comment).isEmpty();
  }

  /** Returns whether the direct message carries at least one downloadable photo. */
  public static boolean hasMessagePhotos(Object message) {
    return !messagePhotos(message).isEmpty();
  }

  /** Returns the download URL without the decryption key TikTok appends to it. */
  public static String stripUrlKey(String url) {
    if (url == null) {
      return null;
    }
    int keyStart = url.indexOf(URL_KEY_SEPARATOR);
    return keyStart >= 0 ? url.substring(0, keyStart) : url;
  }

  /** Decrypts media downloaded from a URL that carries a TikTok decryption key. */
  public static byte[] decryptForUrl(String url, byte[] data) throws IOException {
    int keyStart = url == null ? -1 : url.indexOf(URL_KEY_MARKER);
    if (keyStart < 0) {
      return data;
    }
    return decode(data, url.substring(keyStart + URL_KEY_MARKER.length()));
  }

  static void downloadPost(Context context, Object post, List<Photo> photos) {
    String id = sanitize(stringValue(invoke(post, "getAid")), "photo");
    Uri folder = FoTokDownloadFolder.selected(context, FoTokDownloadFolder.MEDIA);
    downloadPhotos(context, photos, "FoTok_" + id + "_photo", folder);
  }

  static void download(Context context, Object target, boolean fromMessage) {
    List<Photo> photos = fromMessage ? messagePhotos(target) : commentPhotos(target);
    Uri folder =
        fromMessage ? null : FoTokDownloadFolder.selected(context, FoTokDownloadFolder.STICKERS);
    downloadPhotos(context, photos, baseName(target, fromMessage), folder);
  }

  private static void downloadPhotos(
      Context context, List<Photo> photos, String baseName, Uri folder) {
    if (photos.isEmpty()) {
      FoTokFont.toast(context, "Не удалось найти фото");
      return;
    }
    int saved = 0;
    for (int index = 0; index < photos.size(); index++) {
      String name = photos.size() > 1 ? baseName + "_" + (index + 1) : baseName;
      try {
        if (save(context, photos.get(index), name, folder)) {
          saved++;
        }
      } catch (FoTokDownloadFolder.Unavailable error) {
        FoTokDownloadFolder.showError(context);
        return;
      }
    }
    if (saved == 0) {
      FoTokFont.toast(context, "Не удалось скачать фото");
    } else if (photos.size() == 1) {
      FoTokFont.toast(context, "Фото сохранено");
    } else {
      FoTokFont.toast(context, "Сохранено фото: " + saved + " из " + photos.size());
    }
  }

  static List<Photo> postPhotos(Object post) {
    List<Photo> photos = new ArrayList<>();
    Object images = invoke(invoke(post, "getPhotoModeImageInfo"), "getImageList");
    if (!(images instanceof Iterable<?>)) {
      return photos;
    }
    for (Object image : (Iterable<?>) images) {
      if (image == null) {
        continue;
      }
      Photo photo = new Photo(null, null);
      photo.addUrls(postImage(image, "displayImageNoWatermark"));
      photo.addUrls(postImage(image, "targetMultiRateImageUrl"));
      photo.addUrls(postImage(image, "dynamicImage"));
      photo.addUrls(postImage(image, "thumbnail"));
      photos.add(photo);
    }
    return photos;
  }

  private static UrlModel postImage(Object image, String field) {
    Object model = readField(image, field);
    return model instanceof UrlModel ? (UrlModel) model : null;
  }

  private static List<Photo> commentPhotos(Object target) {
    List<Photo> photos = new ArrayList<Photo>();
    if (!(target instanceof Comment)) {
      return photos;
    }
    List<?> images = ((Comment) target).getImageList();
    if (images == null) {
      return photos;
    }
    for (Object image : images) {
      if (!(image instanceof CommentImageStruct)) {
        continue;
      }
      CommentImageStruct struct = (CommentImageStruct) image;
      Photo photo = new Photo(null, null);
      photo.addUrls(struct.getOriginUrl());
      photo.addUrls(struct.getCropUrl());
      if (!photo.urls.isEmpty()) {
        photos.add(photo);
      }
    }
    return photos;
  }

  private static List<Photo> messagePhotos(Object message) {
    List<Photo> photos = new ArrayList<Photo>();
    Object attachments = invoke(message, "getAttachments");
    if (!(attachments instanceof List<?>)) {
      return photos;
    }
    List<Object> images = new ArrayList<Object>();
    for (Object attachment : (List<?>) attachments) {
      // Video messages carry a cover image; they are not photo messages.
      if (DISPLAY_PLAY.equals(stringField(attachment, "displayType"))) {
        return photos;
      }
      if (isImageAttachment(attachment)) {
        images.add(attachment);
      }
    }
    for (Object attachment : preferredQuality(images)) {
      Photo photo =
          new Photo(localFile(attachment), stringValue(invoke(attachment, "getSecretKey")));
      Object urlStruct = readField(attachment, "mediaUrlStruct");
      Object urlList = readField(urlStruct, "url_list");
      if (urlList instanceof List<?>) {
        for (Object url : (List<?>) urlList) {
          photo.addUrl(stringValue(url));
        }
      }
      photo.addUrl(stringValue(invoke(attachment, "getEncryptUrl")));
      photo.addUrl(stringField(attachment, "remoteUrl"));
      if (photo.localFile != null || !photo.urls.isEmpty()) {
        photos.add(photo);
      }
    }
    return photos;
  }

  /** Keeps only the best rendition TikTok stored for the message photos. */
  private static List<Object> preferredQuality(List<Object> images) {
    List<Object> full = new ArrayList<Object>();
    List<Object> other = new ArrayList<Object>();
    List<Object> preview = new ArrayList<Object>();
    for (Object image : images) {
      String displayType = stringField(image, "displayType");
      if (DISPLAY_FULL.equals(displayType)) {
        full.add(image);
      } else if (DISPLAY_PREVIEW.equals(displayType)) {
        preview.add(image);
      } else {
        other.add(image);
      }
    }
    if (!full.isEmpty()) {
      return full;
    }
    return other.isEmpty() ? preview : other;
  }

  private static boolean isImageAttachment(Object attachment) {
    Object mediaType = readField(attachment, "mediaType");
    if (mediaType instanceof Enum<?>) {
      return IMAGE_MEDIA_TYPE.equals(((Enum<?>) mediaType).name());
    }
    String mimeType = stringField(attachment, "mimeType");
    return mimeType != null && mimeType.startsWith("image/");
  }

  private static File localFile(Object attachment) {
    String path = stringField(attachment, "localPath");
    if (path == null || path.isEmpty()) {
      return null;
    }
    if (path.startsWith("file://")) {
      path = path.substring("file://".length());
    }
    File file = new File(path);
    return file.isFile() && file.canRead() ? file : null;
  }

  private static String baseName(Object target, boolean fromMessage) {
    if (fromMessage) {
      Object messageId = invoke(target, "getMsgId");
      return "FoTok_dm_" + sanitize(stringValue(messageId), "message") + "_photo";
    }
    String commentId = target instanceof Comment ? ((Comment) target).getCid() : null;
    return "FoTok_comment_" + sanitize(commentId, "comment") + "_photo";
  }

  private static boolean save(Context context, Photo photo, String name, Uri folder)
      throws FoTokDownloadFolder.Unavailable {
    if (photo.localFile != null) {
      try {
        publish(context, readFile(photo.localFile), name, null);
        return true;
      } catch (Throwable error) {
        Log.w(TAG, "Local DM photo copy failed: " + photo.localFile, error);
      }
    }
    for (String url : photo.urls) {
      try {
        byte[] bytes = decode(download(url), photo.secretKey);
        publish(context, bytes, name, folder);
        return true;
      } catch (FoTokDownloadFolder.Unavailable error) {
        throw error;
      } catch (Throwable error) {
        Log.w(TAG, "Photo candidate failed: " + url, error);
      }
    }
    return false;
  }

  /** Decrypts DM images the way TikTok's ImageEncryptUtils does. */
  private static byte[] decode(byte[] data, String secretKey) throws IOException {
    if (secretKey == null || secretKey.isEmpty()) {
      return requireImage(data);
    }
    try {
      byte[] key = hexToBytes(secretKey);
      Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
      cipher.init(
          Cipher.DECRYPT_MODE,
          new SecretKeySpec(key, "AES"),
          new GCMParameterSpec(GCM_TAG_BITS, data, 0, GCM_NONCE_BYTES));
      return requireImage(cipher.doFinal(data, GCM_NONCE_BYTES, data.length - GCM_NONCE_BYTES));
    } catch (Throwable error) {
      // Some CDN renditions are served unencrypted even when a key is attached.
      if (mimeType(data) != null) {
        return data;
      }
      throw new IOException("Unable to decrypt the DM photo", error);
    }
  }

  private static byte[] requireImage(byte[] data) throws IOException {
    if (mimeType(data) == null) {
      throw new IOException("Photo response is not an image");
    }
    return data;
  }

  private static byte[] hexToBytes(String value) {
    int length = value.length() / 2;
    byte[] bytes = new byte[length];
    for (int index = 0; index < length; index++) {
      bytes[index] = (byte) Integer.parseInt(value.substring(index * 2, index * 2 + 2), 16);
    }
    return bytes;
  }

  private static String mimeType(byte[] data) {
    if (data == null || data.length < 12) {
      return null;
    }
    if ((data[0] & 0xff) == 0xff && (data[1] & 0xff) == 0xd8) {
      return "image/jpeg";
    }
    if ((data[0] & 0xff) == 0x89 && data[1] == 'P' && data[2] == 'N' && data[3] == 'G') {
      return "image/png";
    }
    if (data[0] == 'G' && data[1] == 'I' && data[2] == 'F') {
      return "image/gif";
    }
    if (data[0] == 'R'
        && data[1] == 'I'
        && data[2] == 'F'
        && data[3] == 'F'
        && data[8] == 'W'
        && data[9] == 'E'
        && data[10] == 'B'
        && data[11] == 'P') {
      return "image/webp";
    }
    if (data[4] == 'f' && data[5] == 't' && data[6] == 'y' && data[7] == 'p') {
      String brand = new String(data, 8, 4);
      if (brand.startsWith("avi")) {
        return "image/avif";
      }
      if (brand.startsWith("hei") || brand.startsWith("mif") || brand.startsWith("hev")) {
        return "image/heic";
      }
    }
    return null;
  }

  private static String extension(String mimeType) {
    if ("image/png".equals(mimeType)) {
      return ".png";
    }
    if ("image/gif".equals(mimeType)) {
      return ".gif";
    }
    if ("image/webp".equals(mimeType)) {
      return ".webp";
    }
    if ("image/avif".equals(mimeType)) {
      return ".avif";
    }
    if ("image/heic".equals(mimeType)) {
      return ".heic";
    }
    return ".jpg";
  }

  private static byte[] download(String urlString) throws IOException {
    HttpURLConnection connection = null;
    InputStream input = null;
    try {
      connection = (HttpURLConnection) new URL(urlString).openConnection();
      connection.setConnectTimeout(15_000);
      connection.setReadTimeout(20_000);
      connection.setInstanceFollowRedirects(true);
      connection.setRequestProperty("User-Agent", "TikTok Android");
      connection.setRequestProperty("Referer", "https://www.tiktok.com/");
      int status = connection.getResponseCode();
      if (status < 200 || status >= 300) {
        throw new IOException("Photo request failed with HTTP " + status);
      }
      input = connection.getInputStream();
      return readLimited(input);
    } finally {
      closeQuietly(input);
      if (connection != null) {
        connection.disconnect();
      }
    }
  }

  private static byte[] readFile(File file) throws IOException {
    InputStream input = new FileInputStream(file);
    try {
      return requireImage(readLimited(input));
    } finally {
      closeQuietly(input);
    }
  }

  private static byte[] readLimited(InputStream input) throws IOException {
    ByteArrayOutputStream output = new ByteArrayOutputStream();
    byte[] buffer = new byte[BUFFER_SIZE];
    int total = 0;
    int read;
    while ((read = input.read(buffer)) != -1) {
      total += read;
      if (total > MAX_DOWNLOAD_BYTES) {
        throw new IOException("Photo exceeds the 64 MiB safety limit");
      }
      output.write(buffer, 0, read);
    }
    return output.toByteArray();
  }

  private static void publish(Context context, byte[] bytes, String baseName, Uri folder)
      throws IOException {
    String mimeType = mimeType(bytes);
    String name = baseName + "_" + System.currentTimeMillis() + extension(mimeType);
    if (folder != null) {
      FoTokDownloadFolder.save(context, folder, name, mimeType, new ByteArrayInputStream(bytes));
    } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
      publishWithMediaStore(context, bytes, name, mimeType);
    } else {
      publishLegacy(context, bytes, name, mimeType);
    }
  }

  private static void publishWithMediaStore(
      Context context, byte[] bytes, String name, String mimeType) throws IOException {
    ContentValues values = new ContentValues();
    values.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
    values.put(MediaStore.MediaColumns.MIME_TYPE, mimeType);
    values.put(MediaStore.MediaColumns.RELATIVE_PATH, RELATIVE_DIRECTORY);
    values.put(MediaStore.MediaColumns.IS_PENDING, 1);

    ContentResolver resolver = context.getContentResolver();
    Uri destination = resolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values);
    if (destination == null) {
      throw new IOException("MediaStore insert returned null");
    }
    boolean success = false;
    try {
      OutputStream output = resolver.openOutputStream(destination, "w");
      if (output == null) {
        throw new IOException("MediaStore output stream returned null");
      }
      try {
        output.write(bytes);
        output.flush();
      } finally {
        output.close();
      }
      ContentValues ready = new ContentValues();
      ready.put(MediaStore.MediaColumns.IS_PENDING, 0);
      if (resolver.update(destination, ready, null, null) <= 0) {
        throw new IOException("MediaStore did not publish the photo");
      }
      success = true;
    } finally {
      if (!success) {
        resolver.delete(destination, null, null);
      }
    }
  }

  private static void publishLegacy(Context context, byte[] bytes, String name, String mimeType)
      throws IOException {
    File directory =
        new File(
            Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "FoTok");
    if (!directory.exists() && !directory.mkdirs()) {
      throw new IOException("Unable to create the photo gallery directory");
    }
    File destination = new File(directory, name);
    OutputStream output = new FileOutputStream(destination, false);
    try {
      output.write(bytes);
      output.flush();
    } finally {
      output.close();
    }
    MediaScannerConnection.scanFile(
        context, new String[] {destination.getAbsolutePath()}, new String[] {mimeType}, null);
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

  private static Object readField(Object target, String fieldName) {
    if (target == null) {
      return null;
    }
    try {
      Field field = target.getClass().getField(fieldName);
      return field.get(target);
    } catch (Throwable ignored) {
      return null;
    }
  }

  private static String stringField(Object target, String fieldName) {
    Object value = readField(target, fieldName);
    return value instanceof String ? (String) value : null;
  }

  static String stringValue(Object value) {
    return value == null ? null : String.valueOf(value);
  }

  private static String sanitize(String value, String fallback) {
    if (value == null || value.isEmpty()) {
      return fallback;
    }
    String safe = value.replaceAll("[^A-Za-z0-9_-]", "_");
    if (safe.isEmpty()) {
      return fallback;
    }
    return safe.length() > 48 ? safe.substring(0, 48) : safe;
  }

  private static void closeQuietly(InputStream input) {
    if (input == null) {
      return;
    }
    try {
      input.close();
    } catch (Throwable ignored) {
      // Preserve the original download result.
    }
  }

  /** Download candidates for one photo, best source first. */
  static final class Photo {
    final File localFile;
    final String secretKey;
    final List<String> urls = new ArrayList<String>();

    Photo(File localFile, String secretKey) {
      this.localFile = localFile;
      this.secretKey = secretKey;
    }

    void addUrls(UrlModel model) {
      if (model == null) {
        return;
      }
      List<?> urlList = model.getUrlList();
      if (urlList == null) {
        return;
      }
      for (Object url : urlList) {
        addUrl(stringValue(url));
      }
    }

    void addUrl(String url) {
      if (url == null) {
        return;
      }
      String clean = stripUrlKey(url.trim());
      if ((clean.startsWith("https://") || clean.startsWith("http://")) && !urls.contains(clean)) {
        urls.add(clean);
      }
    }
  }
}
