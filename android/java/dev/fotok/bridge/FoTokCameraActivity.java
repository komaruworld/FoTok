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
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaRecorder;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.util.Log;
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
import android.widget.CheckBox;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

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
  private CheckBox sound;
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
  private int resultGeneration;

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
      if (order == 0)
        order = Boolean.compare(other.range.getUpper() == 120, range.getUpper() == 120);
      if (order == 0) order = Integer.compare(other.size.getWidth(), size.getWidth());
      if (order == 0) order = Integer.compare(other.size.getHeight(), size.getHeight());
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
          + (range.getLower().equals(range.getUpper()) ? " · " : " · до ")
          + range.getUpper()
          + " FPS";
    }
  }

  static List<Mode> supportedModes(CameraManager manager) throws CameraAccessException {
    List<Mode> result = new ArrayList<>();
    MediaCodecInfo[] codecs = new MediaCodecList(MediaCodecList.REGULAR_CODECS).getCodecInfos();
    for (String id : manager.getCameraIdList()) {
      CameraCharacteristics camera;
      try {
        camera = manager.getCameraCharacteristics(id);
      } catch (CameraAccessException | IllegalArgumentException error) {
        Log.w("FoTokCamera", "Skipping unavailable camera " + id, error);
        continue;
      }
      StreamConfigurationMap map =
          camera.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
      Integer facing = camera.get(CameraCharacteristics.LENS_FACING);
      Integer orientation = camera.get(CameraCharacteristics.SENSOR_ORIENTATION);
      if (map == null || facing == null || orientation == null) continue;
      Size[] sizes = map.getOutputSizes(MediaRecorder.class);
      Size[] previews = map.getOutputSizes(SurfaceTexture.class);
      boolean front = facing == CameraCharacteristics.LENS_FACING_FRONT;
      Range<Integer>[] normal =
          camera.get(CameraCharacteristics.CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES);
      if (sizes != null && previews != null && normal != null) {
        for (Size size : sizes) {
          long frameNs = map.getOutputMinFrameDuration(MediaRecorder.class, size);
          for (Range<Integer> rate : normal) {
            int fps = rate.getUpper();
            if (fps < 24 || !supportsRate(frameNs, fps)) continue;
            Size previewSize = selectPreview(map, previews, size, fps);
            if (previewSize != null) {
              addMode(result, codecs, id, front, orientation, size, previewSize, rate, false);
            }
          }
        }
      }
      // High-speed streams have a separate size/rate table and require equal surface sizes.
      int[] capabilities = camera.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES);
      if (capabilities != null) {
        for (int capability : capabilities) {
          if (capability
              == CameraCharacteristics
                  .REQUEST_AVAILABLE_CAPABILITIES_CONSTRAINED_HIGH_SPEED_VIDEO) {
            for (Size size : map.getHighSpeedVideoSizes()) {
              for (Range<Integer> rate : map.getHighSpeedVideoFpsRangesFor(size)) {
                if (rate.getLower().equals(rate.getUpper())) {
                  addMode(result, codecs, id, front, orientation, size, size, rate, true);
                }
              }
            }
            break;
          }
        }
      }
    }
    Collections.sort(result);
    return result;
  }

  static boolean supportsRate(long frameNs, int fps) {
    // Unknown sensor timings do not establish support for high frame rates.
    return frameNs == 0 ? fps <= 30 : frameNs <= 1_010_000_000L / fps;
  }

  private static Size selectPreview(
      StreamConfigurationMap map, Size[] previews, Size size, int fps) {
    Size best = null;
    for (Size candidate : previews) {
      if (candidate.getWidth() > size.getWidth()
          || candidate.getWidth() * size.getHeight() != size.getWidth() * candidate.getHeight()
          || !supportsRate(map.getOutputMinFrameDuration(SurfaceTexture.class, candidate), fps))
        continue;
      // Prefer a display-sized preview. Some sensors only list a single size for a given aspect.
      if (best == null
          || (best.getWidth() > 1920 && candidate.getWidth() < best.getWidth())
          || (candidate.getWidth() <= 1920 && candidate.getWidth() > best.getWidth())) {
        best = candidate;
      }
    }
    return best;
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
    int replace = -1;
    for (int i = 0; i < modes.size(); i++) {
      Mode mode = modes.get(i);
      if (id.equals(mode.id) && size.equals(mode.size) && mode.range.getUpper() == fps) {
        if (mode.range.getLower() >= range.getLower()) return;
        replace = i;
        break;
      }
    }
    for (String mime : new String[] {"video/avc", "video/hevc"}) {
      if (mime.equals("video/hevc") && Build.VERSION.SDK_INT < 24) continue;
      for (MediaCodecInfo info : codecs) {
        if (!info.isEncoder() || !Arrays.asList(info.getSupportedTypes()).contains(mime)) continue;
        if ((fps > 60 || size.getWidth() > 1920)
            && Build.VERSION.SDK_INT >= 29
            && !info.isHardwareAccelerated()) continue;
        MediaCodecInfo.CodecCapabilities capabilities = info.getCapabilitiesForType(mime);
        boolean surfaceInput = false;
        for (int format : capabilities.colorFormats) {
          if (format == MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface) surfaceInput = true;
        }
        if (!surfaceInput) continue;
        MediaCodecInfo.VideoCapabilities video = capabilities.getVideoCapabilities();
        if (video == null || !video.areSizeAndRateSupported(size.getWidth(), size.getHeight(), fps))
          continue;
        int bitrate =
            video
                .getBitrateRange()
                .clamp(
                    (int)
                        Math.min(
                            Integer.MAX_VALUE,
                            (long) size.getWidth() * size.getHeight() * fps / 7));
        int codec =
            mime.equals("video/avc")
                ? MediaRecorder.VideoEncoder.H264
                : MediaRecorder.VideoEncoder.HEVC;
        Mode mode =
            new Mode(id, front, orientation, size, previewSize, range, highSpeed, codec, bitrate);
        if (replace < 0) modes.add(mode);
        else modes.set(replace, mode);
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
    sound = new CheckBox(this);
    sound.setText("Записывать звук");
    sound.setChecked(true);
    layout.addView(sound);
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
    sound.setEnabled(false);
    resultGeneration++;
    status.setText("Подготовка записи…");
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
        sound.isChecked()
            && checkSelfPermission(Manifest.permission.RECORD_AUDIO)
                == PackageManager.PERMISSION_GRANTED;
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
      // TextureView resets its buffer to the layout size when the window changes.
      setPreviewBuffer(preview.getSurfaceTexture(), mode);
      List<Surface> surfaces = new ArrayList<>();
      surfaces.add(surface);
      if (capture) surfaces.add(recorder.getSurface());
      final CaptureRequest.Builder request =
          device.createCaptureRequest(
              capture ? CameraDevice.TEMPLATE_RECORD : CameraDevice.TEMPLATE_PREVIEW);
      for (Surface target : surfaces) request.addTarget(target);
      Range<Integer> targetRate = capture ? mode.range : previewRate(mode);
      final boolean burst = mode.highSpeed && targetRate != null;
      if (targetRate != null) request.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, targetRate);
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
                if (burst) {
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
                  status.setText(
                      sound.isChecked()
                              && checkSelfPermission(Manifest.permission.RECORD_AUDIO)
                                  == PackageManager.PERMISSION_GRANTED
                          ? "Идёт запись"
                          : "Идёт запись без звука");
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
      if (burst) device.createConstrainedHighSpeedCaptureSession(surfaces, callback, null);
      else device.createCaptureSession(surfaces, callback, null);
    } catch (CameraAccessException | RuntimeException error) {
      fail(error.toString());
    }
  }

  private Range<Integer> previewRate(Mode mode) throws CameraAccessException {
    if (!mode.highSpeed) return null;
    StreamConfigurationMap map =
        manager
            .getCameraCharacteristics(mode.id)
            .get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
    Size[] previews = map.getOutputSizes(SurfaceTexture.class);
    if (previews != null && Arrays.asList(previews).contains(mode.size)) return null;
    // For high-speed-only sizes use the matching variable range to limit preview load.
    for (Range<Integer> rate : map.getHighSpeedVideoFpsRangesFor(mode.size)) {
      if (rate.getUpper().equals(mode.range.getUpper()) && rate.getLower() < rate.getUpper()) {
        return rate;
      }
    }
    return mode.range;
  }

  @Override
  public void onError(MediaRecorder failed, int what, int extra) {
    if (failed == recorder) fail("Ошибка видеозаписи (" + what + ", " + extra + ")");
  }

  private void fail(String message) {
    closeCamera();
    resultGeneration++;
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
            if (getContentResolver().update(video, values, null, null) != 1) {
              throw new IllegalStateException("Не удалось опубликовать видео в галерее");
            }
          }
          status.setText("Сохранено · проверка видео…");
          new Thread(new VideoReport(video, resultGeneration), "FoTokVideoReport").start();
        }
      } catch (RuntimeException error) {
        status.setText("Ошибка сохранения: " + error.getLocalizedMessage());
      } finally {
        video = null;
      }
    }
    selector.setEnabled(true);
    sound.setEnabled(
        checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED);
    if (!sound.isEnabled()) sound.setChecked(false);
    record.setText("Запись");
    record.setEnabled(false);
  }

  private final class VideoReport implements Runnable {
    private final Uri uri;
    private final int request;

    VideoReport(Uri uri, int request) {
      this.uri = uri;
      this.request = request;
    }

    @Override
    public void run() {
      String summary;
      try {
        summary = "Сохранено · " + measureVideo(uri);
      } catch (IOException | RuntimeException error) {
        Log.w("FoTokCamera", "Cannot inspect video", error);
        summary = "Файл сохранён, проверить видео не удалось";
      }
      final String message = summary;
      runOnUiThread(
          new Runnable() {
            @Override
            public void run() {
              if (request == resultGeneration && !isDestroyed()) status.setText(message);
            }
          });
    }
  }

  private String measureVideo(Uri uri) throws IOException {
    MediaExtractor extractor = new MediaExtractor();
    try {
      extractor.setDataSource(this, uri, null);
      for (int i = 0; i < extractor.getTrackCount(); i++) {
        MediaFormat format = extractor.getTrackFormat(i);
        if (!format.getString(MediaFormat.KEY_MIME).startsWith("video/")) continue;
        extractor.selectTrack(i);
        long first = Long.MAX_VALUE;
        long last = Long.MIN_VALUE;
        long frames = 0;
        // Presentation timestamps can arrive out of order for streams with B-frames.
        do {
          long time = extractor.getSampleTime();
          if (time == -1) break;
          first = Math.min(first, time);
          last = Math.max(last, time);
          frames++;
        } while (extractor.advance());
        if (last <= first) break;
        return String.format(
            Locale.getDefault(),
            "%d×%d · %.1f FPS",
            format.getInteger(MediaFormat.KEY_WIDTH),
            format.getInteger(MediaFormat.KEY_HEIGHT),
            (frames - 1) * 1_000_000.0 / (last - first));
      }
      throw new IOException("Недостаточно кадров для проверки");
    } finally {
      extractor.release();
    }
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

  private static void setPreviewBuffer(SurfaceTexture texture, Mode mode) {
    texture.setDefaultBufferSize(mode.previewSize.getWidth(), mode.previewSize.getHeight());
  }

  @Override
  public void onSurfaceTextureSizeChanged(SurfaceTexture texture, int width, int height) {
    Mode mode = (Mode) selector.getSelectedItem();
    if (mode != null) setPreviewBuffer(texture, mode);
  }

  @Override
  public boolean onSurfaceTextureDestroyed(SurfaceTexture texture) {
    closeCamera();
    return true;
  }

  @Override
  public void onSurfaceTextureUpdated(SurfaceTexture texture) {}
}
