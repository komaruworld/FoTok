package dev.fotok.bridge;

import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CaptureRequest;
import android.os.Handler;
import android.util.Log;
import android.util.Range;
import android.view.Surface;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/** Keeps TikTok's own texture, capture callbacks and render pipeline for high-speed video. */
public final class FoTokNativeCamera {
  private static final String TAG = "FoTokCamera";
  private static final Map<CameraDevice, Range<Integer>> rates = new WeakHashMap<>();
  private static volatile FoTokCameraActivity.Mode planned;

  private FoTokNativeCamera() {}

  static void plan(FoTokCameraActivity.Mode mode) {
    planned = mode;
  }

  static FoTokCameraActivity.Mode current() {
    return planned;
  }

  public static boolean deferred(boolean original) {
    FoTokCameraActivity.Mode mode = planned;
    return original && (mode == null || !mode.highSpeed);
  }

  public static boolean tryHighSpeed(
      CameraDevice device,
      CaptureRequest.Builder request,
      List<Surface> outputs,
      CameraCaptureSession.StateCallback callback,
      Handler handler) {
    FoTokCameraActivity.Mode mode = planned;
    if (device == null || request == null) return false;
    synchronized (rates) {
      rates.remove(device);
    }
    if (mode == null || !mode.id.equals(device.getId()) || !FoTokAbOverrides.camera2Enabled())
      return false;
    Log.i(TAG, "Native session " + mode + " outputs=" + outputs.size());
    if (outputs.size() != 1 || !outputs.get(0).isValid()) return false;
    if (!mode.highSpeed) {
      synchronized (rates) {
        rates.put(device, mode.range);
      }
      request.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, mode.range);
      return false;
    }
    final FoTokDirectVideo direct = FoTokDirectVideo.prepare(mode);
    try {
      device.createConstrainedHighSpeedCaptureSession(
          direct == null ? outputs : direct.outputs(outputs),
          new CameraCaptureSession.StateCallback() {
            @Override
            public void onConfigured(CameraCaptureSession session) {
              if (direct != null) direct.attach(session);
              synchronized (rates) {
                rates.put(device, mode.range);
              }
              Log.i(TAG, "High-speed session configured " + mode);
              callback.onConfigured(session);
            }

            @Override
            public void onConfigureFailed(CameraCaptureSession session) {
              if (direct != null) direct.close();
              try {
                device.createCaptureSession(outputs, callback, handler);
              } catch (CameraAccessException | RuntimeException error) {
                callback.onConfigureFailed(session);
              }
            }

            @Override
            public void onReady(CameraCaptureSession session) {
              callback.onReady(session);
            }

            @Override
            public void onActive(CameraCaptureSession session) {
              callback.onActive(session);
            }

            @Override
            public void onClosed(CameraCaptureSession session) {
              if (direct != null) direct.close();
              callback.onClosed(session);
            }

            @Override
            public void onSurfacePrepared(CameraCaptureSession session, Surface surface) {
              callback.onSurfacePrepared(session, surface);
            }
          },
          handler);
      return true;
    } catch (CameraAccessException | RuntimeException error) {
      if (direct != null) direct.close();
      Log.w(TAG, "Using regular session", error);
      return false;
    }
  }

  private static CaptureRequest build(
      CameraCaptureSession session, CaptureRequest.Builder builder) {
    Range<Integer> rate;
    synchronized (rates) {
      rate = rates.get(session.getDevice());
    }
    if (rate != null
        && (session instanceof CameraConstrainedHighSpeedCaptureSession || rate.getUpper() <= 60)) {
      builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, rate);
    }
    return builder.build();
  }

  public static int repeat(
      CameraCaptureSession session,
      CaptureRequest.Builder builder,
      CameraCaptureSession.CaptureCallback callback,
      Handler handler)
      throws CameraAccessException {
    CaptureRequest request = build(session, builder);
    if (!(session instanceof CameraConstrainedHighSpeedCaptureSession))
      return session.setRepeatingRequest(request, callback, handler);
    CameraConstrainedHighSpeedCaptureSession high =
        (CameraConstrainedHighSpeedCaptureSession) session;
    return FoTokDirectVideo.repeat(high, builder, callback, handler);
  }

  public static int capture(
      CameraCaptureSession session,
      CaptureRequest.Builder builder,
      CameraCaptureSession.CaptureCallback callback,
      Handler handler)
      throws CameraAccessException {
    CaptureRequest request = build(session, builder);
    if (!(session instanceof CameraConstrainedHighSpeedCaptureSession))
      return session.capture(request, callback, handler);
    CameraConstrainedHighSpeedCaptureSession high =
        (CameraConstrainedHighSpeedCaptureSession) session;
    return high.captureBurst(high.createHighSpeedRequestList(request), callback, handler);
  }
}
