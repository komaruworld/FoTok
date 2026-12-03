package dev.fotok.bridge;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.media.MediaCodec;
import android.media.MediaCodecInfo;
import android.media.MediaFormat;
import android.media.MediaMuxer;
import java.io.File;
import java.io.IOException;
import java.nio.ByteBuffer;

/** Encodes decoded sticker frames as MP4/H.264 or WebM/VP8. */
final class FoTokVideoEncoder {
  private static final long CODEC_TIMEOUT_US = 10_000;
  private static final int MAX_CODEC_IDLE_ATTEMPTS = 1_000;

  private FoTokVideoEncoder() {}

  public static void write(FoTokStickerAnimation animation, File output, String format)
      throws Exception {
    String mime = FoTokStickerFormat.MP4.equals(format) ? "video/avc" : "video/x-vnd.on2.vp8";
    int muxerFormat =
        FoTokStickerFormat.MP4.equals(format)
            ? MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4
            : MediaMuxer.OutputFormat.MUXER_OUTPUT_WEBM;
    int width = even(animation.width());
    int height = even(animation.height());

    MediaCodec codec = MediaCodec.createEncoderByType(mime);
    MediaMuxer muxer = null;
    boolean codecStarted = false;
    EncoderState state = new EncoderState();
    try {
      int colorFormat = selectColorFormat(codec, mime);
      MediaFormat mediaFormat = MediaFormat.createVideoFormat(mime, width, height);
      mediaFormat.setInteger(MediaFormat.KEY_COLOR_FORMAT, colorFormat);
      mediaFormat.setInteger(MediaFormat.KEY_BIT_RATE, Math.max(256_000, width * height * 6));
      mediaFormat.setInteger(MediaFormat.KEY_FRAME_RATE, 30);
      mediaFormat.setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 1);
      codec.configure(mediaFormat, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE);
      codec.start();
      codecStarted = true;

      muxer = new MediaMuxer(output.getAbsolutePath(), muxerFormat);
      long presentationUs = 0;
      Bitmap lastFrame = null;
      try {
        for (int index = 0; index < animation.frameCount(); index++) {
          Bitmap frame = animation.renderFrame(index);
          Bitmap encodedFrame = padToEven(frame, width, height);
          if (encodedFrame != frame) {
            frame.recycle();
          }
          if (lastFrame != null) {
            lastFrame.recycle();
          }
          lastFrame = encodedFrame;
          queueFrame(codec, muxer, state, encodedFrame, colorFormat, presentationUs);
          presentationUs += animation.frameDurationMs(index) * 1000L;
        }
        if (lastFrame == null) {
          throw new IOException("Sticker has no frames");
        }
        queueFrame(codec, muxer, state, lastFrame, colorFormat, presentationUs);
        queueEndOfStream(codec, muxer, state, presentationUs + 1);
        drain(codec, muxer, state, true);
        if (!state.started) {
          throw new IOException("Video encoder produced no track");
        }
      } finally {
        if (lastFrame != null) {
          lastFrame.recycle();
        }
      }
    } finally {
      if (codecStarted) {
        try {
          codec.stop();
        } catch (Throwable ignored) {
          // Preserve the original conversion failure.
        }
      }
      codec.release();
      if (muxer != null) {
        if (state.started) {
          try {
            muxer.stop();
          } catch (Throwable ignored) {
            // Preserve the original conversion failure.
          }
        }
        muxer.release();
      }
    }
  }

  private static int clamp(int value) {
    return Math.max(0, Math.min(value, 255));
  }

  private static void drain(
      MediaCodec codec, MediaMuxer muxer, EncoderState state, boolean waitForEnd) throws Exception {
    MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
    int idleAttempts = 0;
    while (true) {
      int outputIndex = codec.dequeueOutputBuffer(info, waitForEnd ? CODEC_TIMEOUT_US : 0);
      if (outputIndex == MediaCodec.INFO_TRY_AGAIN_LATER) {
        if (waitForEnd) {
          idleAttempts++;
          if (idleAttempts >= MAX_CODEC_IDLE_ATTEMPTS) {
            throw new IOException("Video encoder timed out while draining output");
          }
          continue;
        }
        return;
      }
      idleAttempts = 0;
      if (outputIndex == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
        if (state.started) {
          throw new IOException("Video output format changed twice");
        }
        state.trackIndex = muxer.addTrack(codec.getOutputFormat());
        muxer.start();
        state.started = true;
        continue;
      }
      if (outputIndex < 0) {
        continue;
      }

      ByteBuffer encoded = codec.getOutputBuffer(outputIndex);
      if (encoded == null) {
        throw new IOException("Video encoder returned a null output buffer");
      }
      if ((info.flags & MediaCodec.BUFFER_FLAG_CODEC_CONFIG) != 0) {
        info.size = 0;
      }
      if (info.size > 0) {
        if (!state.started) {
          throw new IOException("Video sample arrived before the output format");
        }
        encoded.position(info.offset);
        encoded.limit(info.offset + info.size);
        muxer.writeSampleData(state.trackIndex, encoded, info);
      }
      codec.releaseOutputBuffer(outputIndex, false);
      if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) {
        return;
      }
    }
  }

  private static int even(int value) {
    return (value + 1) & ~1;
  }

  private static Bitmap padToEven(Bitmap bitmap, int width, int height) {
    if (bitmap.getWidth() == width && bitmap.getHeight() == height) {
      return bitmap;
    }
    Bitmap padded = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
    new Canvas(padded).drawBitmap(bitmap, 0, 0, null);
    return padded;
  }

  private static void queueEndOfStream(
      MediaCodec codec, MediaMuxer muxer, EncoderState state, long presentationUs)
      throws Exception {
    int idleAttempts = 0;
    while (true) {
      int inputIndex = codec.dequeueInputBuffer(CODEC_TIMEOUT_US);
      if (inputIndex >= 0) {
        codec.queueInputBuffer(
            inputIndex, 0, 0, presentationUs, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
        return;
      }
      drain(codec, muxer, state, false);
      idleAttempts++;
      if (idleAttempts >= MAX_CODEC_IDLE_ATTEMPTS) {
        throw new IOException("Video encoder timed out before end of stream");
      }
    }
  }

  private static void queueFrame(
      MediaCodec codec,
      MediaMuxer muxer,
      EncoderState state,
      Bitmap bitmap,
      int colorFormat,
      long presentationUs)
      throws Exception {
    byte[] yuv = toYuv420(bitmap, colorFormat);
    int idleAttempts = 0;
    while (true) {
      int inputIndex = codec.dequeueInputBuffer(CODEC_TIMEOUT_US);
      if (inputIndex >= 0) {
        ByteBuffer input = codec.getInputBuffer(inputIndex);
        if (input == null || input.capacity() < yuv.length) {
          throw new IOException("Video encoder input buffer is too small");
        }
        input.clear();
        input.put(yuv);
        codec.queueInputBuffer(inputIndex, 0, yuv.length, presentationUs, 0);
        drain(codec, muxer, state, false);
        return;
      }
      drain(codec, muxer, state, false);
      idleAttempts++;
      if (idleAttempts >= MAX_CODEC_IDLE_ATTEMPTS) {
        throw new IOException("Video encoder timed out while queuing a frame");
      }
    }
  }

  private static int selectColorFormat(MediaCodec codec, String mime) throws IOException {
    int fallback = 0;
    for (int colorFormat : codec.getCodecInfo().getCapabilitiesForType(mime).colorFormats) {
      if (colorFormat == MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420Planar) {
        return colorFormat;
      }
      if (colorFormat == MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420Flexible) {
        fallback = colorFormat;
      } else if (fallback == 0
          && colorFormat == MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420SemiPlanar) {
        fallback = colorFormat;
      }
    }
    if (fallback == 0) {
      throw new IOException("No supported YUV420 encoder format for " + mime);
    }
    return fallback;
  }

  private static byte[] toYuv420(Bitmap bitmap, int colorFormat) {
    int width = bitmap.getWidth();
    int height = bitmap.getHeight();
    int frameSize = width * height;
    int[] pixels = new int[frameSize];
    bitmap.getPixels(pixels, 0, width, 0, 0, width, height);
    byte[] output = new byte[frameSize * 3 / 2];
    boolean semiPlanar =
        colorFormat == MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420SemiPlanar;
    int chromaOffset = frameSize;
    int chromaPlaneSize = frameSize / 4;

    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        int pixel = pixels[y * width + x];
        int alpha = (pixel >>> 24) & 0xff;
        int red = ((pixel >>> 16) & 0xff) * alpha / 255;
        int green = ((pixel >>> 8) & 0xff) * alpha / 255;
        int blue = (pixel & 0xff) * alpha / 255;
        int luminance = ((66 * red + 129 * green + 25 * blue + 128) >> 8) + 16;
        output[y * width + x] = (byte) clamp(luminance);

        if ((x & 1) == 0 && (y & 1) == 0) {
          int chromaIndex = (y / 2) * (width / 2) + (x / 2);
          int u = ((-38 * red - 74 * green + 112 * blue + 128) >> 8) + 128;
          int v = ((112 * red - 94 * green - 18 * blue + 128) >> 8) + 128;
          if (semiPlanar) {
            output[chromaOffset + chromaIndex * 2] = (byte) clamp(u);
            output[chromaOffset + chromaIndex * 2 + 1] = (byte) clamp(v);
          } else {
            output[chromaOffset + chromaIndex] = (byte) clamp(u);
            output[chromaOffset + chromaPlaneSize + chromaIndex] = (byte) clamp(v);
          }
        }
      }
    }
    return output;
  }

  private static final class EncoderState {
    private boolean started;
    private int trackIndex = -1;

    EncoderState() {}
  }
}
