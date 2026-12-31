package dev.fotok.bridge;

import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CaptureRequest;
import android.media.MediaCodec;
import android.media.MediaMetadataRetriever;
import android.media.MediaRecorder;
import android.os.Build;
import android.os.Handler;
import android.util.Log;
import android.view.Surface;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/** Feeds the encoder directly while TikTok owns the preview, timing and audio. */
public final class FoTokDirectVideo {
  private static final String TAG = "FoTokCamera";
  private static FoTokDirectVideo active;
  private final FoTokCameraActivity.Mode mode;
  private final Surface surface;
  private CameraConstrainedHighSpeedCaptureSession session;
  private CaptureRequest.Builder request;
  private CameraCaptureSession.CaptureCallback callback;
  private Handler handler;
  private MediaRecorder recorder;
  private File video;
  private File directory;
  private long started;
  private final HashSet<File> previous = new HashSet<>();
  private boolean recording;

  private FoTokDirectVideo(FoTokCameraActivity.Mode mode) {
    this.mode = mode;
    surface = MediaCodec.createPersistentInputSurface();
  }

  static FoTokDirectVideo prepare(FoTokCameraActivity.Mode mode) {
    if (mode.front || Build.VERSION.SDK_INT < 28) return null;
    FoTokDirectVideo direct = null;
    try {
      direct = new FoTokDirectVideo(mode);
      direct.prepareRecorder();
      return direct;
    } catch (IOException | RuntimeException error) {
      Log.w(TAG, "Cannot prepare direct recording", error);
      if (direct != null) direct.close();
      return null;
    }
  }

  private void prepareRecorder() throws IOException {
    video = File.createTempFile("fotok-record-", ".mp4", FoTokLanguage.context().getCacheDir());
    recorder = new MediaRecorder();
    recorder.setVideoSource(MediaRecorder.VideoSource.SURFACE);
    recorder.setInputSurface(surface);
    recorder.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
    recorder.setVideoEncoder(mode.codec);
    recorder.setVideoSize(mode.size.getWidth(), mode.size.getHeight());
    recorder.setVideoFrameRate(mode.range.getUpper());
    recorder.setVideoEncodingBitRate(mode.bitrate);
    recorder.setOrientationHint(mode.orientation);
    recorder.setOutputFile(video.getAbsolutePath());
    recorder.prepare();
  }

  List<Surface> outputs(List<Surface> preview) {
    List<Surface> outputs = new ArrayList<>(preview);
    outputs.add(surface);
    return outputs;
  }

  void attach(CameraCaptureSession configured) {
    synchronized (FoTokDirectVideo.class) {
      session = (CameraConstrainedHighSpeedCaptureSession) configured;
      active = this;
    }
  }

  static synchronized int repeat(
      CameraConstrainedHighSpeedCaptureSession session,
      CaptureRequest.Builder request,
      CameraCaptureSession.CaptureCallback callback,
      Handler handler)
      throws CameraAccessException {
    if (active == null || active.session != session) {
      return session.setRepeatingBurst(
          session.createHighSpeedRequestList(request.build()), callback, handler);
    }
    active.request = request;
    active.callback = callback;
    active.handler = handler;
    return active.submit();
  }

  private int submit() throws CameraAccessException {
    if (recording) request.addTarget(surface);
    try {
      return session.setRepeatingBurst(
          session.createHighSpeedRequestList(request.build()), callback, handler);
    } finally {
      if (recording) request.removeTarget(surface);
    }
  }

  public static synchronized void start(String path, float speed, int result) {
    FoTokDirectVideo direct = active;
    if (direct == null
        || direct.request == null
        || direct.recording
        || speed != 1f
        || result != 0
        || path == null
        || path.isEmpty()) return;
    try {
      direct.directory = new File(path);
      File[] existing = direct.directory.listFiles();
      if (existing != null) {
        for (File file : existing) if (file.length() > 0) direct.previous.add(file);
      }
      if (direct.recorder == null) direct.prepareRecorder();
      direct.started = System.currentTimeMillis();
      direct.recorder.start();
      direct.recording = true;
      direct.submit();
      Log.i(TAG, "Direct segment started");
    } catch (CameraAccessException | IOException | RuntimeException error) {
      Log.w(TAG, "Direct start failed", error);
      direct.clear();
    }
  }

  public static synchronized void stop() {
    FoTokDirectVideo direct = active;
    if (direct == null || !direct.recording) return;
    direct.recording = false;
    try {
      direct.submit();
      direct.recorder.stop();
      direct.recorder.release();
      direct.recorder = null;
      Log.i(TAG, "Direct segment completed " + direct.video.length());
    } catch (CameraAccessException | RuntimeException error) {
      Log.w(TAG, "Direct stop failed", error);
      direct.clear();
    }
  }

  public static synchronized void complete(String path, int durationUs) {
    FoTokDirectVideo direct = active;
    if (direct == null
        || path == null
        || direct.directory == null
        || !direct.directory.equals(new File(path))) return;
    if (direct.recording) stop();
    if (direct.video == null) return;
    try {
      File[] files = direct.directory.listFiles();
      if (files == null) return;
      File segment = null;
      for (File file : files) {
        if (file.getName().matches("[0-9]+_frag_v")
            && file.lastModified() >= direct.started
            && !direct.previous.contains(file)) {
          if (segment != null) return;
          segment = file;
        }
      }
      if (segment == null) {
        Log.i(TAG, "No matching segment in " + files.length + " entries");
        return;
      }
      if (durationUs >= 0) direct.useVideo(segment, durationUs / 1000L);
    } catch (IOException | RuntimeException error) {
      Log.w(TAG, "Keeping stock segment", error);
    } finally {
      direct.clear();
    }
  }

  private void useVideo(File segment, long expectedMs) throws IOException {
    MediaMetadataRetriever metadata = new MediaMetadataRetriever();
    try {
      metadata.setDataSource(segment.getAbsolutePath());
      if (metadata.extractMetadata(MediaMetadataRetriever.METADATA_KEY_HAS_AUDIO) != null) {
        Log.i(TAG, "Segment contains embedded audio");
        return;
      }
      long expected =
          Long.parseLong(metadata.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION));
      metadata.setDataSource(video.getAbsolutePath());
      long duration =
          Long.parseLong(metadata.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION));
      int frames =
          Integer.parseInt(
              metadata.extractMetadata(MediaMetadataRetriever.METADATA_KEY_VIDEO_FRAME_COUNT));
      Log.i(TAG, "Segment " + frames + " frames, " + duration + " ms, editor " + expected + " ms");
      if (duration < 500
          || (expectedMs > 0 && Math.abs(duration - expectedMs) > 150)
          || Math.abs(duration - expected) > 150
          || frames * 1000L < duration * mode.range.getUpper() * 0.9) return;
      if (video.renameTo(segment)) Log.i(TAG, "Editor segment ready");
      else Log.w(TAG, "Direct segment rename failed");
    } finally {
      metadata.release();
    }
  }

  private void clear() {
    if (recorder != null) recorder.release();
    if (video != null) video.delete();
    recorder = null;
    video = null;
    directory = null;
    previous.clear();
    recording = false;
  }

  void close() {
    synchronized (FoTokDirectVideo.class) {
      if (active == this) active = null;
      clear();
      surface.release();
    }
  }
}
