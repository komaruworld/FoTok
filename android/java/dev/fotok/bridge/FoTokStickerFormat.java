package dev.fotok.bridge;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.provider.MediaStore;

/** Stores and validates the requested static and animated sticker export formats. */
public final class FoTokStickerFormat {
  public static final String GIF = "gif";
  public static final String JPEG = "jpeg";
  public static final String JPG = "jpg";
  public static final String MP4 = "mp4";
  public static final String PNG = "png";
  public static final String WEBM = "webm";

  private static final String KEY_ANIMATED = "fotok.sticker.animated_format";
  private static final String KEY_LEGACY = "fotok.sticker.download_format";
  private static final String KEY_STATIC = "fotok.sticker.static_format";
  private static final String PREFERENCES = "fotok";

  private FoTokStickerFormat() {}

  public static String fromIndex(int index, boolean animated) {
    if (animated) {
      if (index == 1) {
        return MP4;
      }
      if (index == 2) {
        return WEBM;
      }
      return GIF;
    }
    if (index == 1) {
      return JPG;
    }
    if (index == 2) {
      return JPEG;
    }
    return PNG;
  }

  public static int indexOf(String format, boolean animated) {
    if (animated) {
      if (MP4.equals(format)) {
        return 1;
      }
      if (WEBM.equals(format)) {
        return 2;
      }
      return 0;
    }
    if (JPG.equals(format)) {
      return 1;
    }
    if (JPEG.equals(format)) {
      return 2;
    }
    return 0;
  }

  public static boolean isVideo(String format) {
    return MP4.equals(format) || WEBM.equals(format);
  }

  public static String mimeType(String format) {
    if (MP4.equals(format)) {
      return "video/mp4";
    }
    if (WEBM.equals(format)) {
      return "video/webm";
    }
    if (JPG.equals(format) || JPEG.equals(format)) {
      return "image/jpeg";
    }
    if (PNG.equals(format)) {
      return "image/png";
    }
    return "image/gif";
  }

  public static Uri mediaCollection(String format) {
    if (isVideo(format)) {
      return MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
    }
    return MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
  }

  public static String relativeDirectory(String format) {
    if (isVideo(format)) {
      return "Movies/FoTok/Stickers";
    }
    return "Pictures/FoTok/Stickers";
  }

  public static void save(Context context, String format, boolean animated) {
    SharedPreferences preferences = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    String key = animated ? KEY_ANIMATED : KEY_STATIC;
    preferences.edit().putString(key, normalize(format, animated)).apply();
  }

  public static String selected(Context context, boolean animated) {
    SharedPreferences preferences = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    if (!animated) {
      return normalize(preferences.getString(KEY_STATIC, PNG), false);
    }
    String selected = preferences.getString(KEY_ANIMATED, null);
    if (selected == null) {
      selected = preferences.getString(KEY_LEGACY, GIF);
    }
    return normalize(selected, true);
  }

  public static String summary(Context context, boolean animated) {
    return "Сохранять как ." + selected(context, animated);
  }

  private static String normalize(String format, boolean animated) {
    if (animated) {
      if (MP4.equals(format)) {
        return MP4;
      }
      if (WEBM.equals(format)) {
        return WEBM;
      }
      return GIF;
    }
    if (JPG.equals(format)) {
      return JPG;
    }
    if (JPEG.equals(format)) {
      return JPEG;
    }
    return PNG;
  }
}
