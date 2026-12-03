package dev.fotok.bridge;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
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

  private static synchronized List<FoTokCameraActivity.Mode> modes(CameraManager manager)
      throws CameraAccessException {
    if (modes != null) return modes;
    List<FoTokCameraActivity.Mode> normal = new ArrayList<>();
    for (FoTokCameraActivity.Mode mode : FoTokCameraActivity.supportedModes(manager)) {
      if (mode.highSpeed || mode.range.getUpper() > 60) continue;
      StreamConfigurationMap map =
          manager
              .getCameraCharacteristics(mode.id)
              .get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
      // TikTok sends one camera texture through its effects pipeline, including for stories.
      if (map == null
          || !Arrays.asList(map.getOutputSizes(SurfaceTexture.class)).contains(mode.size)) continue;
      long interval = map.getOutputMinFrameDuration(SurfaceTexture.class, mode.size);
      if (interval > 0 && interval * mode.range.getUpper() <= 1_010_000_000L) normal.add(mode);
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
        || type.getField("mbDualCameraExpansionScheme").getBoolean(settings)
        || type.getField("mFps").getInt(settings) > 60) return null;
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
      if (explicit ? id.equals(mode.id) : mode.front == front) return mode;
    }
    return null;
  }

  private static Object cameraSettings(Object owner) throws IllegalAccessException {
    if (owner == null) return null;
    for (Field field : owner.getClass().getFields()) {
      if (field.getType().getName().equals(SETTINGS)) return field.get(owner);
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
    } catch (ReflectiveOperationException | CameraAccessException | RuntimeException e) {
      Log.w(TAG, "Cannot select capture quality", e);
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
