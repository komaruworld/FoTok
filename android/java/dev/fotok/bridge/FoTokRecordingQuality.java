package dev.fotok.bridge;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.os.Build;
import android.util.Log;
import android.util.Size;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/** Selects a normal-session camera stream for VESDK's effects and encoder pipeline. */
public final class FoTokRecordingQuality {
  private static final String SETTINGS = "com.ss.android.vesdk.VECameraSettings";
  private static final String TAG = "FoTokCamera";
  private static List<FoTokCameraActivity.Mode> modes;

  private FoTokRecordingQuality() {}

  private static Object read(Object object, String method) throws ReflectiveOperationException {
    return object.getClass().getMethod(method).invoke(object);
  }

  private static MediaCodecInfo.VideoCapabilities videoEncoder(String mime, Size size, int fps) {
    for (MediaCodecInfo info : new MediaCodecList(MediaCodecList.REGULAR_CODECS).getCodecInfos()) {
      if (!info.isEncoder() || !Arrays.asList(info.getSupportedTypes()).contains(mime)) continue;
      if (Build.VERSION.SDK_INT >= 29 && !info.isHardwareAccelerated()) continue;
      MediaCodecInfo.CodecCapabilities capabilities = info.getCapabilitiesForType(mime);
      MediaCodecInfo.VideoCapabilities video = capabilities.getVideoCapabilities();
      if (video == null || !video.areSizeAndRateSupported(size.getWidth(), size.getHeight(), fps))
        continue;
      for (int format : capabilities.colorFormats) {
        if (format == MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface) return video;
      }
    }
    return null;
  }

  /** Shared export configuration for stories and regular video posts. */
  public static void story(Object model, Object encoder) {
    if (model == null || encoder == null || !FoTokAbOverrides.camera2Enabled()) return;
    try {
      Class<?> type = encoder.getClass();
      if (type.getField("enableHdr10BitEncode").getBoolean(encoder)) return;
      Object preview = read(model, "getPreviewInfo");
      if (preview == null) return;
      List<?> clips = (List<?>) read(preview, "getVideoList");
      if (clips == null || clips.isEmpty()) return;
      int fps = 0;
      int width = 0;
      int height = 0;
      int bitrate = 0;
      for (Object clip : clips) {
        if ((boolean) read(clip, "isImage")) continue;
        Object cut = read(clip, "getVideoCutInfo");
        if (cut != null && (float) read(cut, "getSpeed") != 1f) return;
        Object info = read(clip, "getVideoFileInfo");
        if (info == null) return;
        int w = (int) read(info, "getWidth");
        int h = (int) read(info, "getHeight");
        int rate = (int) read(info, "getFps");
        if (w <= 0 || h <= 0 || rate <= 0) return;
        if ((long) w * h > (long) width * height) {
          width = Math.max(w, h);
          height = Math.min(w, h);
        }
        fps = Math.max(fps, rate);
        bitrate = Math.max(bitrate, (int) read(info, "getBitrate"));
      }
      if (fps == 0) return;
      if (clips.size() == 1) {
        // VESDK still checks edits, rotation and codec compatibility before copying packets.
        type.getField("enableRemuxVideo").setBoolean(encoder, true);
      }
      configureExport(encoder, new Size(width, height), fps, bitrate);
    } catch (ReflectiveOperationException | RuntimeException error) {
      Log.w(TAG, "Cannot preserve export quality", error);
    }
  }

  private static void configureExport(Object encoder, Size source, int fps, int bitrate)
      throws ReflectiveOperationException {
    Class<?> type = encoder.getClass();
    Field output = type.getField("outputSize");
    Object target = size(encoder, output, source, true);
    if (target == null) return;
    Class<?> dimensions = output.getType();
    Field width = dimensions.getField("width");
    Field height = dimensions.getField("height");
    Object original = output.get(encoder);
    if (width.getInt(target) < width.getInt(original)
        || height.getInt(target) < height.getInt(original)) {
      target = original;
    }
    int standard = type.getField("encodeStandard").getInt(encoder);
    if (standard != 0 && standard != 1) return;
    String mime = standard == 0 ? "video/avc" : "video/hevc";
    Size size = new Size(width.getInt(target), height.getInt(target));
    MediaCodecInfo.VideoCapabilities video = videoEncoder(mime, size, fps);
    if (video == null && target != original) {
      target = original;
      size = new Size(width.getInt(target), height.getInt(target));
      video = videoEncoder(mime, size, fps);
    }
    if (video == null) return;
    Field bps = type.getField("bps");
    Field hardware = type.getField("HwBps");
    Field rate = type.getField("frameRate");
    // The single-argument setter clears the separate publishFps downsampling override.
    type.getMethod("setFps", int.class).invoke(encoder, fps);
    rate.setInt(encoder, fps);
    output.set(encoder, target);
    if (bitrate > 0) {
      int supported = video.getBitrateRange().clamp(bitrate);
      bps.setInt(encoder, Math.max(supported, bps.getInt(encoder)));
      hardware.setInt(encoder, Math.max(supported, hardware.getInt(encoder)));
      type.getField("ignoreJsonBitrate").setBoolean(encoder, true);
    }
    Log.i(TAG, "Video export requested " + size + " at " + fps + " FPS");
  }

  private static synchronized List<FoTokCameraActivity.Mode> modes(CameraManager manager)
      throws CameraAccessException {
    if (modes != null) return modes;
    List<FoTokCameraActivity.Mode> normal = new ArrayList<>();
    for (FoTokCameraActivity.Mode mode : FoTokCameraActivity.supportedModes(manager)) {
      if (!mode.range.getLower().equals(mode.range.getUpper())
          || mode.size.getWidth() * 9 != mode.size.getHeight() * 16) continue;
      if (mode.highSpeed) {
        if (mode.range.getUpper() == 120 && mode.size.getWidth() >= 1920) normal.add(mode);
        continue;
      }
      StreamConfigurationMap map =
          manager
              .getCameraCharacteristics(mode.id)
              .get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
      if (map == null
          || !Arrays.asList(map.getOutputSizes(SurfaceTexture.class)).contains(mode.size)) continue;
      long interval = map.getOutputMinFrameDuration(SurfaceTexture.class, mode.size);
      if (interval > 0 && FoTokCameraActivity.supportsRate(interval, mode.range.getUpper())) {
        normal.add(mode);
      }
    }
    if (!normal.isEmpty()) modes = normal;
    return normal;
  }

  private static FoTokCameraActivity.Mode select(Object settings)
      throws ReflectiveOperationException, CameraAccessException {
    if (settings == null || !FoTokAbOverrides.camera2Enabled()) return null;
    Context context = FoTokLanguage.context();
    if (context == null) return null;
    Class<?> type = settings.getClass();
    Enum<?> scene = (Enum<?>) type.getField("mCameraMode").get(settings);
    if (scene == null || !scene.name().equals("VIDEO_MODE")) return null;
    if (type.getField("mEnableHDR10BitRecord").getBoolean(settings)
        || type.getField("mbDualCameraExpansionScheme").getBoolean(settings)) return null;
    int requested = type.getField("mFps").getInt(settings);
    Enum<?> facing = (Enum<?>) type.getField("mCameraFacing").get(settings);
    if (facing == null) return null;
    String id = (String) type.getField("mStrCameraHardwareID").get(settings);
    boolean explicit =
        type.getField("mPreferOpenCameraByCameraId").getBoolean(settings)
            && id != null
            && !id.isEmpty()
            && !id.equals("-1");
    boolean front = facing.name().equals("FACING_FRONT");
    if (!explicit && !front && !facing.name().equals("FACING_BACK")) return null;

    CameraManager manager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
    for (FoTokCameraActivity.Mode mode : modes(manager)) {
      if (requested > 60 && requested != mode.range.getUpper()) continue;
      if (explicit ? id.equals(mode.id) : mode.front == front) return mode;
    }
    return null;
  }

  private static Object cameraSettings(Object owner) throws IllegalAccessException {
    if (owner == null) return null;
    Object capture = null;
    for (Field field : owner.getClass().getFields()) {
      if (field.getType().getName().equals(SETTINGS) && field.get(owner) != null)
        return field.get(owner);
      if (field.getType().getName().equals("com.ss.android.vesdk.VECameraCapture"))
        capture = field.get(owner);
    }
    if (capture != null) {
      for (Field field : capture.getClass().getFields()) {
        if (field.getType().getName().equals(SETTINGS)) return field.get(capture);
      }
    }
    return null;
  }

  private static Object size(Object owner, Field field, Size target, boolean crop)
      throws ReflectiveOperationException {
    Class<?> type = field.getType();
    Object current = field.get(owner);
    if (current == null) return null;
    int w = type.getField("width").getInt(current);
    int h = type.getField("height").getInt(current);
    if (w <= 0 || h <= 0) return null;
    int width = target.getWidth();
    int height = target.getHeight();
    if (crop) {
      double scale = Math.min((double) width / Math.max(w, h), (double) height / Math.min(w, h));
      width = (int) (Math.max(w, h) * scale) & ~1;
      height = (int) (Math.min(w, h) * scale) & ~1;
      if (width < 2 || height < 2) return null;
    }
    return type.getConstructor(int.class, int.class)
        .newInstance(w < h ? height : width, w < h ? width : height);
  }

  public static void capture(Object settings) {
    FoTokNativeCamera.plan(null);
    try {
      FoTokCameraActivity.Mode mode = select(settings);
      if (mode == null) return;
      Class<?> type = settings.getClass();
      Field preview = type.getField("mPreviewSize");
      Object target = size(settings, preview, mode.size, false);
      if (target == null) return;
      int fps = mode.range.getUpper();
      Field fpsField = type.getField("mFps");
      Field limit = type.getField("mFpsMaxLimit");
      Field range = type.getField("mFpsRange");
      Field sixty = type.getField("mEnableRecord60Fps");
      preview.set(settings, target);
      fpsField.setInt(settings, fps);
      limit.setInt(settings, fps);
      range.set(settings, new int[] {fps, fps});
      sixty.setBoolean(settings, fps == 60);
      FoTokNativeCamera.plan(mode);
      Log.i(TAG, "Camera requested " + mode);
    } catch (ReflectiveOperationException | CameraAccessException | RuntimeException e) {
      Log.w(TAG, "Cannot select capture quality", e);
    }
  }

  public static void commitEncoder(Object encoder) {
    FoTokCameraActivity.Mode mode = FoTokNativeCamera.current();
    if (mode == null || !FoTokAbOverrides.camera2Enabled()) return;
    try {
      encode(mode, encoder);
    } catch (ReflectiveOperationException | RuntimeException error) {
      Log.w(TAG, "Cannot configure native encoder", error);
    }
  }

  private static void encode(FoTokCameraActivity.Mode mode, Object encoder)
      throws ReflectiveOperationException {
    if (encoder == null) return;
    Class<?> type = encoder.getClass();
    if (type.getField("enableHdr10BitEncode").getBoolean(encoder)) return;
    Field output = type.getField("outputSize");
    Object target = size(encoder, output, mode.size, true);
    if (target == null) return;
    Field fps = type.getField("fps");
    Field rate = type.getField("frameRate");
    Field bps = type.getField("bps");
    Field hwBps = type.getField("HwBps");
    Field standard = type.getField("encodeStandard");
    output.set(encoder, target);
    fps.setInt(encoder, mode.range.getUpper());
    rate.setInt(encoder, mode.range.getUpper());
    bps.setInt(encoder, mode.bitrate);
    hwBps.setInt(encoder, mode.bitrate);
    type.getField("ignoreJsonBitrate").setBoolean(encoder, true);
    type.getField("publishFps").setInt(encoder, -1);
    standard.setInt(encoder, mode.codec == android.media.MediaRecorder.VideoEncoder.H264 ? 0 : 1);
    Log.i(TAG, "Recorder requested " + mode);
  }

  private static void render(Object settings, String fieldName, Size target)
      throws ReflectiveOperationException {
    Field field = settings.getClass().getField(fieldName);
    Object dimensions = size(settings, field, target, true);
    if (dimensions != null) field.set(settings, dimensions);
  }

  public static void begin(Object capture, Object encoder, Object audio, Object preview) {
    try {
      FoTokCameraActivity.Mode mode = select(cameraSettings(capture));
      if (mode == null) return;
      encode(mode, encoder);
      if (preview != null) {
        render(preview, "mRenderSize", mode.size);
        render(preview, "mCanvasSize", mode.size);
        Object display = preview.getClass().getField("mDisplaySettings").get(preview);
        if (display != null) {
          render(display, "mRenderSize", mode.size);
          render(display, "mCanvasSize", mode.size);
        }
      }
    } catch (ReflectiveOperationException | CameraAccessException | RuntimeException e) {
      Log.w(TAG, "Cannot configure recording quality", e);
    }
  }

  public static void update(Object recorder, Object encoder) {
    try {
      FoTokCameraActivity.Mode mode = select(cameraSettings(recorder));
      if (mode != null) {
        encode(mode, encoder);
        for (Field field : recorder.getClass().getFields()) {
          if (field.getType().getName().equals("com.ss.android.vesdk.VEPreviewSettings")) {
            Object preview = field.get(recorder);
            if (preview != null) {
              render(preview, "mRenderSize", mode.size);
              render(preview, "mCanvasSize", mode.size);
            }
          }
        }
      }
    } catch (ReflectiveOperationException | CameraAccessException | RuntimeException e) {
      Log.w(TAG, "Cannot update recording quality", e);
    }
  }
}
