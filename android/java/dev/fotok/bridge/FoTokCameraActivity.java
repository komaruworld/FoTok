package dev.fotok.bridge;

import android.Manifest;
import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.media.MediaRecorder;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.util.Range;
import android.util.Size;
import android.view.Gravity;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Records a camera-advertised size and rate directly into the user's video gallery. */
public final class FoTokCameraActivity extends Activity
    implements TextureView.SurfaceTextureListener,
        AdapterView.OnItemSelectedListener,
        View.OnClickListener,
        MediaRecorder.OnErrorListener {
  private final List<Mode> modes = new ArrayList<>();
  private TextureView preview;
  private Spinner selector;
  private Button record;
  private TextView status;
  private CameraManager manager;
  private CameraDevice device;
  private CameraCaptureSession session;
  private Surface surface;
  private MediaRecorder recorder;
  private ParcelFileDescriptor output;
  private Uri video;
  private boolean active;
  private boolean recording;
  private int generation;
  private int sessionGeneration;

  static final class Mode implements Comparable<Mode> {
    final String id;
    final boolean front;
    final int orientation;
    final Size size;
    final Size previewSize;
    final Range<Integer> range;
    final boolean highSpeed;
    final int codec;
    final int bitrate;

    Mode(
        String id,
        boolean front,
        int orientation,
        Size size,
        Size previewSize,
        Range<Integer> range,
        boolean highSpeed,
        int codec,
        int bitrate) {
      this.id = id;
      this.front = front;
      this.orientation = orientation;
      this.size = size;
      this.previewSize = previewSize;
      this.range = range;
      this.highSpeed = highSpeed;
      this.codec = codec;
      this.bitrate = bitrate;
    }

    @Override
    public int compareTo(Mode other) {
      int order = Boolean.compare(front, other.front);
      if (order == 0) order = id.compareTo(other.id);
      if (order == 0) order = Integer.compare(other.size.getWidth(), size.getWidth());
      if (order == 0) order = Integer.compare(other.range.getUpper(), range.getUpper());
      return order;
    }

    @Override
    public String toString() {
      return (front ? "Фронтальная" : "Основная")
          + " "
          + id
          + " · "
          + size.getWidth()
          + "×"
          + size.getHeight()
          + " · "
          + range.getUpper()
          + " FPS";
    }
  }

  static List<Mode> supportedModes(CameraManager manager) throws CameraAccessException {
    List<Mode> result = new ArrayList<>();
    MediaCodecInfo[] codecs = new MediaCodecList(MediaCodecList.REGULAR_CODECS).getCodecInfos();
    for (String id : manager.getCameraIdList()) {
      CameraCharacteristics camera = manager.getCameraCharacteristics(id);
      StreamConfigurationMap map =
          camera.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
      Integer facing = camera.get(CameraCharacteristics.LENS_FACING);
      Integer orientation = camera.get(CameraCharacteristics.SENSOR_ORIENTATION);
      if (map == null || facing == null || orientation == null) continue;
      Size[] sizes = map.getOutputSizes(MediaRecorder.class);
      Size[] previews = map.getOutputSizes(SurfaceTexture.class);
      if (sizes == null || previews == null) continue;
      boolean front = facing == CameraCharacteristics.LENS_FACING_FRONT;
      Range<Integer>[] normal =
          camera.get(CameraCharacteristics.CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES);
      List<Size> highSpeedSizes = Collections.emptyList();
      int[] capabilities = camera.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES);
      if (capabilities != null) {
        for (int capability : capabilities) {
          if (capability
              == CameraCharacteristics
                  .REQUEST_AVAILABLE_CAPABILITIES_CONSTRAINED_HIGH_SPEED_VIDEO) {
            highSpeedSizes = Arrays.asList(map.getHighSpeedVideoSizes());
            break;
          }
        }
      }
      for (Size size : sizes) {
        if (!((size.getWidth() == 3840 && size.getHeight() == 2160)
            || (size.getWidth() == 1920 && size.getHeight() == 1080)
            || (size.getWidth() == 1280 && size.getHeight() == 720))) continue;
        Size previewSize = null;
        for (Size candidate : previews) {
          if (candidate.getWidth() > Math.min(size.getWidth(), 1920)
              || candidate.getWidth() * size.getHeight() != size.getWidth() * candidate.getHeight())
            continue;
          if (previewSize == null || candidate.getWidth() > previewSize.getWidth())
            previewSize = candidate;
        }
        if (normal != null && previewSize != null) {
          long frameNs =
              Math.max(
                  map.getOutputMinFrameDuration(MediaRecorder.class, size),
                  map.getOutputMinFrameDuration(SurfaceTexture.class, previewSize));
          for (Range<Integer> rate : normal) {
            int fps = rate.getUpper();
            // Sensor timings are rounded to whole nanoseconds.
            if (fps > 60 || (frameNs > 0 && frameNs * fps > 1_010_000_000L)) continue;
            addMode(result, codecs, id, front, orientation, size, previewSize, rate, false);
          }
        }
        if (highSpeedSizes.contains(size) && Arrays.asList(previews).contains(size)) {
          for (Range<Integer> rate : map.getHighSpeedVideoFpsRangesFor(size)) {
            if (rate.getUpper() > 60) {
              addMode(result, codecs, id, front, orientation, size, size, rate, true);
            }
          }
        }
      }
    }
    Collections.sort(result);
    return result;
  }

  private static void addMode(
      List<Mode> modes,
      MediaCodecInfo[] codecs,
      String id,
      boolean front,
      int orientation,
      Size size,
      Size previewSize,
      Range<Integer> range,
      boolean highSpeed) {
    int fps = range.getUpper();
    if (fps < 24 || fps > 240 || range.getLower() != fps) return;
    for (String mime : new String[] {"video/avc", "video/hevc"}) {
      for (MediaCodecInfo info : codecs) {
        if (!info.isEncoder() || !Arrays.asList(info.getSupportedTypes()).contains(mime)) continue;
        if ((highSpeed || size.getWidth() > 1920)
            && Build.VERSION.SDK_INT >= 29
            && !info.isHardwareAccelerated()) continue;
        MediaCodecInfo.VideoCapabilities video =
            info.getCapabilitiesForType(mime).getVideoCapabilities();
        if (video == null || !video.areSizeAndRateSupported(size.getWidth(), size.getHeight(), fps))
          continue;
        int bitrate =
            video
                .getBitrateRange()
                .clamp((int) ((long) size.getWidth() * size.getHeight() * fps / 7));
        int codec =
            mime.equals("video/avc")
                ? MediaRecorder.VideoEncoder.H264
                : MediaRecorder.VideoEncoder.HEVC;
        modes.add(
            new Mode(id, front, orientation, size, previewSize, range, highSpeed, codec, bitrate));
        return;
      }
    }
  }

  @Override
  public void onCreate(Bundle state) {
    super.onCreate(state);
    setTitle("Запись Camera2");
    getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    manager = (CameraManager) getSystemService(Context.CAMERA_SERVICE);
    LinearLayout layout = new LinearLayout(this);
    layout.setOrientation(LinearLayout.VERTICAL);
    selector = new Spinner(this);
    layout.addView(selector);
    FrameLayout frame = new FrameLayout(this);
    preview = new TextureView(this);
    frame.addView(preview, new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER));
    layout.addView(frame, new LinearLayout.LayoutParams(-1, 0, 1));
    status = new TextView(this);
    layout.addView(status);
    record = new Button(this);
    record.setText("Запись");
    record.setEnabled(false);
    layout.addView(record);
    setContentView(layout);
    record.setOnClickListener(this);
    preview.setSurfaceTextureListener(this);
    selector.setOnItemSelectedListener(this);
    List<String> needed = new ArrayList<>();
    for (String permission :
        new String[] {Manifest.permission.CAMERA, Manifest.permission.RECORD_AUDIO}) {
      if (checkSelfPermission(permission) != PackageManager.PERMISSION_GRANTED)
        needed.add(permission);
    }
    if (Build.VERSION.SDK_INT < 29
        && checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
            != PackageManager.PERMISSION_GRANTED) {
      needed.add(Manifest.permission.WRITE_EXTERNAL_STORAGE);
    }
    if (!needed.isEmpty()) requestPermissions(needed.toArray(new String[0]), 1);
  }

  @Override
  public void onRequestPermissionsResult(int code, String[] permissions, int[] results) {
    super.onRequestPermissionsResult(code, permissions, results);
    openPreview();
  }

  @Override
  protected void onResume() {
    super.onResume();
    active = true;
    openPreview();
  }

  @Override
  protected void onPause() {
    active = false;
    closeCamera();
    super.onPause();
  }

  private void openPreview() {
    closeCamera();
    if (!active || !preview.isAvailable()) return;
    if (checkSelfPermission(Manifest.permission.CAMERA) != PackageManager.PERMISSION_GRANTED) {
      status.setText("Требуется доступ к камере");
      return;
    }
    try {
      if (modes.isEmpty()) {
        modes.addAll(supportedModes(manager));
        if (modes.isEmpty()) {
          status.setText("Камера и видеокодер не предложили совместимый режим");
          return;
        }
        selector.setAdapter(
            new ArrayAdapter<Mode>(this, android.R.layout.simple_spinner_dropdown_item, modes));
        return; // onItemSelected opens the selected camera.
      }
      final Mode mode = (Mode) selector.getSelectedItem();
      if (mode == null) return;
      final int opening = generation;
      preview
          .getSurfaceTexture()
          .setDefaultBufferSize(mode.previewSize.getWidth(), mode.previewSize.getHeight());
      surface = new Surface(preview.getSurfaceTexture());
      sizePreview(mode);
      manager.openCamera(
          mode.id,
          new CameraDevice.StateCallback() {
            @Override
            public void onOpened(CameraDevice camera) {
              if (opening != generation) {
                camera.close();
                return;
              }
              device = camera;
              configure(mode, false);
            }

            @Override
            public void onDisconnected(CameraDevice camera) {
              onError(camera, 0);
            }

            @Override
            public void onError(CameraDevice camera, int error) {
              camera.close();
              if (opening == generation) fail("Камера недоступна (" + error + ")");
            }
          },
          null);
    } catch (CameraAccessException | RuntimeException error) {
      fail(error.toString());
    }
  }

  private void sizePreview(Mode mode) {
    FrameLayout frame = (FrameLayout) preview.getParent();
    int rotation = getWindowManager().getDefaultDisplay().getRotation() * 90;
    boolean vertical = (mode.orientation - rotation) % 180 != 0;
    double aspect = (double) mode.size.getWidth() / mode.size.getHeight();
    if (vertical) aspect = 1 / aspect;
    int width = Math.min(frame.getWidth(), (int) (frame.getHeight() * aspect));
    if (width > 0)
      preview.setLayoutParams(
          new FrameLayout.LayoutParams(width, (int) Math.round(width / aspect), Gravity.CENTER));
  }

  @Override
  public void onClick(View view) {
    if (recording) {
      openPreview();
      return;
    }
    if (device == null) {
      openPreview();
      return;
    }
    Mode mode = (Mode) selector.getSelectedItem();
    record.setEnabled(false);
    selector.setEnabled(false);
    try {
      prepareRecorder(mode);
      configure(mode, true);
    } catch (IOException | RuntimeException error) {
      fail(error.toString());
    }
  }

  private void prepareRecorder(Mode mode) throws IOException {
    ContentValues values = new ContentValues();
    values.put(MediaStore.Video.Media.DISPLAY_NAME, "FoTok-" + System.currentTimeMillis() + ".mp4");
    values.put(MediaStore.Video.Media.MIME_TYPE, "video/mp4");
    if (Build.VERSION.SDK_INT >= 29) {
      values.put(MediaStore.Video.Media.RELATIVE_PATH, Environment.DIRECTORY_MOVIES + "/FoTok");
      values.put(MediaStore.Video.Media.IS_PENDING, 1);
    }
    video = getContentResolver().insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, values);
    if (video == null) throw new IOException("Не удалось создать видео");
    output = getContentResolver().openFileDescriptor(video, "rw");
    if (output == null) throw new IOException("Не удалось открыть файл видео");
    recorder = new MediaRecorder();
    boolean audio =
        checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED;
    if (audio) recorder.setAudioSource(MediaRecorder.AudioSource.CAMCORDER);
    recorder.setVideoSource(MediaRecorder.VideoSource.SURFACE);
    recorder.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
    recorder.setVideoEncoder(mode.codec);
    recorder.setVideoSize(mode.size.getWidth(), mode.size.getHeight());
    recorder.setVideoFrameRate(mode.range.getUpper());
    recorder.setVideoEncodingBitRate(mode.bitrate);
    if (audio) {
      recorder.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
      recorder.setAudioSamplingRate(48000);
      recorder.setAudioEncodingBitRate(128000);
    }
    int rotation = getWindowManager().getDefaultDisplay().getRotation() * 90;
    recorder.setOrientationHint(
        (mode.orientation + (mode.front ? rotation : -rotation) + 360) % 360);
    recorder.setOutputFile(output.getFileDescriptor());
    recorder.setOnErrorListener(this);
    recorder.prepare();
  }

  private void configure(final Mode mode, final boolean capture) {
    final int attempt = ++sessionGeneration;
    try {
      if (session != null) {
        session.close();
        session = null;
      }
      List<Surface> surfaces = new ArrayList<>();
      surfaces.add(surface);
      if (capture) surfaces.add(recorder.getSurface());
      final CaptureRequest.Builder request =
          device.createCaptureRequest(
              capture ? CameraDevice.TEMPLATE_RECORD : CameraDevice.TEMPLATE_PREVIEW);
      for (Surface target : surfaces) request.addTarget(target);
      if (capture) request.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, mode.range);
      CameraCaptureSession.StateCallback callback =
          new CameraCaptureSession.StateCallback() {
            @Override
            public void onConfigured(CameraCaptureSession ready) {
              if (attempt != sessionGeneration) {
                ready.close();
                return;
              }
              session = ready;
              try {
                if (capture && mode.highSpeed) {
                  CameraConstrainedHighSpeedCaptureSession high =
                      (CameraConstrainedHighSpeedCaptureSession) ready;
                  high.setRepeatingBurst(
                      high.createHighSpeedRequestList(request.build()), null, null);
                } else {
                  ready.setRepeatingRequest(request.build(), null, null);
                }
                if (capture) {
                  recorder.start();
                  recording = true;
                  record.setText("Остановить");
                  status.setText("Идёт запись");
                }
                record.setEnabled(true);
              } catch (CameraAccessException | RuntimeException error) {
                fail(error.toString());
              }
            }

            @Override
            public void onConfigureFailed(CameraCaptureSession failed) {
              failed.close();
              if (attempt == sessionGeneration) fail("Камера отклонила выбранный режим");
            }
          };
      if (capture && mode.highSpeed)
        device.createConstrainedHighSpeedCaptureSession(surfaces, callback, null);
      else device.createCaptureSession(surfaces, callback, null);
    } catch (CameraAccessException | RuntimeException error) {
      fail(error.toString());
    }
  }

  @Override
  public void onError(MediaRecorder failed, int what, int extra) {
    if (failed == recorder) fail("Ошибка видеозаписи (" + what + ", " + extra + ")");
  }

  private void fail(String message) {
    closeCamera();
    status.setText(message);
    record.setEnabled(true);
    record.setText("Повторить");
  }

  private void closeCamera() {
    generation++;
    sessionGeneration++;
    if (session != null) {
      try {
        session.stopRepeating();
      } catch (CameraAccessException | IllegalStateException ignored) {
      }
      session.close();
      session = null;
    }
    boolean saved = false;
    if (recorder != null) {
      try {
        if (recording) {
          recorder.stop();
          saved = true;
        }
      } catch (RuntimeException error) {
        status.setText("Запись прервана");
      } finally {
        recorder.release();
        recorder = null;
      }
    }
    recording = false;
    if (device != null) {
      device.close();
      device = null;
    }
    if (surface != null) {
      surface.release();
      surface = null;
    }
    if (output != null) {
      try {
        output.close();
      } catch (IOException ignored) {
      }
      output = null;
    }
    if (video != null) {
      try {
        if (!saved) getContentResolver().delete(video, null, null);
        else {
          if (Build.VERSION.SDK_INT >= 29) {
            ContentValues values = new ContentValues();
            values.put(MediaStore.Video.Media.IS_PENDING, 0);
            getContentResolver().update(video, values, null, null);
          }
          status.setText("Сохранено в галерею");
        }
      } catch (RuntimeException error) {
        status.setText("Ошибка сохранения: " + error.getLocalizedMessage());
      } finally {
        video = null;
      }
    }
    selector.setEnabled(true);
    record.setText("Запись");
    record.setEnabled(false);
  }

  @Override
  public void onItemSelected(AdapterView<?> parent, View view, int position, long id) {
    openPreview();
  }

  @Override
  public void onNothingSelected(AdapterView<?> parent) {}

  @Override
  public void onSurfaceTextureAvailable(SurfaceTexture texture, int width, int height) {
    openPreview();
  }

  @Override
  public void onSurfaceTextureSizeChanged(SurfaceTexture texture, int width, int height) {}

  @Override
  public boolean onSurfaceTextureDestroyed(SurfaceTexture texture) {
    closeCamera();
    return true;
  }

  @Override
  public void onSurfaceTextureUpdated(SurfaceTexture texture) {}
}
