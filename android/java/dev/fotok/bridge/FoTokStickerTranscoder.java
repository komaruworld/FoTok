package dev.fotok.bridge;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/** Converts downloaded sticker bytes into the selected static or animated format. */
public final class FoTokStickerTranscoder {
  private FoTokStickerTranscoder() {}

  public static File convert(Context context, byte[] data) throws Exception {
    File directory = new File(context.getCacheDir(), "fotok-sticker-export");
    if (!directory.exists() && !directory.mkdirs()) {
      throw new IOException("Unable to create sticker conversion directory");
    }

    FoTokStickerAnimation animation = FoTokStickerAnimation.decode(data);
    boolean animated = animation.frameCount() > 1;
    String format = FoTokStickerFormat.selected(context, animated);
    File output = File.createTempFile("sticker-", "." + format, directory);
    boolean success = false;
    try {
      if (matchesFormat(data, format)) {
        writeBytes(output, data);
      } else if (!animated) {
        writeStatic(output, animation, format);
      } else if (FoTokStickerFormat.GIF.equals(format)) {
        writeGif(output, animation);
      } else {
        FoTokVideoEncoder.write(animation, output, format);
      }
      success = true;
      return output;
    } finally {
      animation.close();
      if (!success) {
        output.delete();
      }
    }
  }

  public static String formatOf(File export) throws IOException {
    String name = export.getName();
    int separator = name.lastIndexOf('.');
    if (separator < 0 || separator == name.length() - 1) {
      throw new IOException("Sticker export has no file extension");
    }
    return name.substring(separator + 1);
  }

  private static boolean matchesFormat(byte[] data, String format) {
    if (FoTokStickerFormat.GIF.equals(format)) {
      return data.length >= 4
          && data[0] == 'G'
          && data[1] == 'I'
          && data[2] == 'F'
          && data[3] == '8';
    }
    if (FoTokStickerFormat.PNG.equals(format)) {
      return data.length >= 8
          && (data[0] & 0xff) == 0x89
          && data[1] == 'P'
          && data[2] == 'N'
          && data[3] == 'G';
    }
    if (FoTokStickerFormat.JPG.equals(format) || FoTokStickerFormat.JPEG.equals(format)) {
      return data.length >= 3
          && (data[0] & 0xff) == 0xff
          && (data[1] & 0xff) == 0xd8
          && (data[2] & 0xff) == 0xff;
    }
    if (FoTokStickerFormat.MP4.equals(format)) {
      return data.length >= 12
          && data[4] == 'f'
          && data[5] == 't'
          && data[6] == 'y'
          && data[7] == 'p';
    }
    if (FoTokStickerFormat.WEBM.equals(format)) {
      return data.length >= 4
          && (data[0] & 0xff) == 0x1a
          && (data[1] & 0xff) == 0x45
          && (data[2] & 0xff) == 0xdf
          && (data[3] & 0xff) == 0xa3;
    }
    return false;
  }

  private static void writeBytes(File output, byte[] data) throws IOException {
    OutputStream stream = new FileOutputStream(output, false);
    try {
      stream.write(data);
      stream.flush();
    } finally {
      stream.close();
    }
  }

  private static void writeGif(File output, FoTokStickerAnimation animation) throws Exception {
    OutputStream stream = new FileOutputStream(output, false);
    try {
      FoTokGifEncoder encoder = new FoTokGifEncoder(stream, animation.width(), animation.height());
      for (int index = 0; index < animation.frameCount(); index++) {
        Bitmap frame = animation.renderFrame(index);
        try {
          encoder.addFrame(frame, animation.frameDurationMs(index));
        } finally {
          frame.recycle();
        }
      }
      encoder.finish();
    } finally {
      stream.close();
    }
  }

  private static void writeStatic(File output, FoTokStickerAnimation animation, String format)
      throws Exception {
    Bitmap frame = animation.renderFrame(0);
    Bitmap encoded = frame;
    try {
      Bitmap.CompressFormat compressFormat = Bitmap.CompressFormat.PNG;
      if (FoTokStickerFormat.JPG.equals(format) || FoTokStickerFormat.JPEG.equals(format)) {
        encoded = Bitmap.createBitmap(frame.getWidth(), frame.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(encoded);
        canvas.drawColor(Color.BLACK);
        canvas.drawBitmap(frame, 0, 0, null);
        compressFormat = Bitmap.CompressFormat.JPEG;
      }

      OutputStream stream = new FileOutputStream(output, false);
      try {
        if (!encoded.compress(compressFormat, 100, stream)) {
          throw new IOException("Android failed to encode the static sticker");
        }
        stream.flush();
      } finally {
        stream.close();
      }
    } finally {
      if (encoded != frame) {
        encoded.recycle();
      }
      frame.recycle();
    }
  }
}
