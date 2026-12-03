package dev.fotok.bridge;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import java.lang.reflect.Method;

/** Decodes sticker frames with TikTok's bundled Fresco GIF/WebP decoders. */
final class FoTokStickerAnimation implements AutoCloseable {
  private static final int DEFAULT_FRAME_DURATION_MS = 100;
  private static final int MAX_DIMENSION = 2048;
  private static final int MAX_FRAMES = 600;

  private final Bitmap canvasBitmap;
  private final Canvas canvas;
  private final int[] durations;
  private final Method disposeImage;
  private final Method getFrame;
  private final Object image;
  private final boolean gif;
  private final Paint paint;
  private final Bitmap staticBitmap;

  private FoTokStickerAnimation(
      Object image,
      Method getFrame,
      Method disposeImage,
      boolean gif,
      int width,
      int height,
      int[] durations,
      Bitmap staticBitmap) {
    this.image = image;
    this.getFrame = getFrame;
    this.disposeImage = disposeImage;
    this.gif = gif;
    this.durations = durations;
    this.staticBitmap = staticBitmap;
    this.canvasBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
    this.canvas = new Canvas(canvasBitmap);
    this.paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
  }

  public static FoTokStickerAnimation decode(byte[] data) throws Exception {
    boolean gif = isGif(data);
    String className =
        gif ? "com.facebook.animated.gif.GifImage" : "com.facebook.animated.webp.WebPImage";
    String factoryName = gif ? "createFromByteArray" : "create";
    try {
      Class<?> imageClass = Class.forName(className);
      Method factory = imageClass.getMethod(factoryName, byte[].class);
      Object image = factory.invoke(null, new Object[] {data});
      int width = integer(imageClass.getMethod("getWidth").invoke(image));
      int height = integer(imageClass.getMethod("getHeight").invoke(image));
      int frameCount = integer(imageClass.getMethod("getFrameCount").invoke(image));
      validateDimensions(width, height, frameCount);
      int[] durations = (int[]) imageClass.getMethod("getFrameDurations").invoke(image);
      return new FoTokStickerAnimation(
          image,
          imageClass.getMethod("getFrame", int.class),
          imageClass.getMethod("dispose"),
          gif,
          width,
          height,
          normalizeDurations(durations, frameCount),
          null);
    } catch (Throwable decoderError) {
      Bitmap bitmap = BitmapFactory.decodeByteArray(data, 0, data.length);
      if (bitmap == null) {
        throw new IllegalArgumentException("Unsupported sticker image", decoderError);
      }
      validateDimensions(bitmap.getWidth(), bitmap.getHeight(), 1);
      return new FoTokStickerAnimation(
          null, null, null, false, bitmap.getWidth(), bitmap.getHeight(), new int[] {1000}, bitmap);
    }
  }

  public int frameCount() {
    return durations.length;
  }

  public int frameDurationMs(int index) {
    return durations[index];
  }

  public int height() {
    return canvasBitmap.getHeight();
  }

  public Bitmap renderFrame(int index) throws Exception {
    if (staticBitmap != null) {
      clearCanvas();
      canvas.drawBitmap(staticBitmap, 0, 0, paint);
      return canvasBitmap.copy(Bitmap.Config.ARGB_8888, false);
    }

    Object frame = getFrame.invoke(image, index);
    Class<?> frameClass = frame.getClass();
    Method disposeFrame = frameClass.getMethod("dispose");
    Bitmap restoreBitmap = null;
    try {
      int frameWidth = integer(frameClass.getMethod("getWidth").invoke(frame));
      int frameHeight = integer(frameClass.getMethod("getHeight").invoke(frame));
      int xOffset = integer(frameClass.getMethod("getXOffset").invoke(frame));
      int yOffset = integer(frameClass.getMethod("getYOffset").invoke(frame));
      Rect frameRect = new Rect(xOffset, yOffset, xOffset + frameWidth, yOffset + frameHeight);

      int gifDisposal = 0;
      boolean blendWithPrevious = true;
      boolean disposeToBackground = false;
      if (gif) {
        gifDisposal = integer(frameClass.getMethod("LIZ").invoke(frame));
        if (gifDisposal == 3) {
          restoreBitmap = canvasBitmap.copy(Bitmap.Config.ARGB_8888, false);
        }
      } else {
        blendWithPrevious = (Boolean) frameClass.getMethod("LIZ").invoke(frame);
        disposeToBackground = (Boolean) frameClass.getMethod("LIZIZ").invoke(frame);
        if (!blendWithPrevious) {
          clearRect(frameRect);
        }
      }

      Bitmap frameBitmap = Bitmap.createBitmap(frameWidth, frameHeight, Bitmap.Config.ARGB_8888);
      try {
        frameClass
            .getMethod("renderFrame", int.class, int.class, Bitmap.class)
            .invoke(frame, frameWidth, frameHeight, frameBitmap);
        canvas.drawBitmap(frameBitmap, xOffset, yOffset, paint);
      } finally {
        frameBitmap.recycle();
      }

      Bitmap rendered = canvasBitmap.copy(Bitmap.Config.ARGB_8888, false);
      if (disposeToBackground || gifDisposal == 2) {
        clearRect(frameRect);
      } else if (gifDisposal == 3 && restoreBitmap != null) {
        clearCanvas();
        canvas.drawBitmap(restoreBitmap, 0, 0, paint);
      }
      return rendered;
    } finally {
      if (restoreBitmap != null) {
        restoreBitmap.recycle();
      }
      disposeFrame.invoke(frame);
    }
  }

  public int width() {
    return canvasBitmap.getWidth();
  }

  @Override
  public void close() {
    canvasBitmap.recycle();
    if (staticBitmap != null) {
      staticBitmap.recycle();
    }
    if (image != null && disposeImage != null) {
      try {
        disposeImage.invoke(image);
      } catch (Throwable ignored) {
        // Native decoder cleanup is best-effort during failure handling.
      }
    }
  }

  private static int integer(Object value) {
    return ((Integer) value).intValue();
  }

  private static boolean isGif(byte[] data) {
    return data.length >= 6 && data[0] == 'G' && data[1] == 'I' && data[2] == 'F' && data[3] == '8';
  }

  private static int[] normalizeDurations(int[] durations, int frameCount) {
    if (frameCount == 1) {
      return new int[] {1000};
    }
    int[] normalized = new int[frameCount];
    for (int index = 0; index < frameCount; index++) {
      int duration =
          durations != null && index < durations.length
              ? durations[index]
              : DEFAULT_FRAME_DURATION_MS;
      normalized[index] = Math.max(20, Math.min(duration, 10_000));
    }
    return normalized;
  }

  private static void validateDimensions(int width, int height, int frameCount) {
    if (width <= 0
        || height <= 0
        || width > MAX_DIMENSION
        || height > MAX_DIMENSION
        || frameCount <= 0
        || frameCount > MAX_FRAMES) {
      throw new IllegalArgumentException(
          "Unsafe sticker dimensions: " + width + "x" + height + ", frames=" + frameCount);
    }
  }

  private void clearCanvas() {
    canvas.drawColor(0, PorterDuff.Mode.CLEAR);
  }

  private void clearRect(Rect rect) {
    Paint clearPaint = new Paint();
    clearPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
    canvas.drawRect(rect, clearPaint);
  }
}
