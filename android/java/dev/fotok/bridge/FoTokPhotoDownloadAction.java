package dev.fotok.bridge;

import android.content.Context;
import android.util.Log;
import android.view.View;
import java.util.List;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;

public final class FoTokPhotoDownloadAction
    implements Function0, Function1, View.OnClickListener, Runnable {
  private static final String TAG = "FoTokPhotoDownload";

  private final Context context;
  private final boolean fromMessage;
  private final List<FoTokPhotoDownloader.Photo> postPhotos;
  private final Object target;

  public FoTokPhotoDownloadAction(Context context, Object target, boolean fromMessage) {
    this(context, target, fromMessage, null);
  }

  private FoTokPhotoDownloadAction(
      Context context,
      Object target,
      boolean fromMessage,
      List<FoTokPhotoDownloader.Photo> postPhotos) {
    Context applicationContext = context == null ? null : context.getApplicationContext();
    this.context = applicationContext == null ? context : applicationContext;
    this.target = target;
    this.fromMessage = fromMessage;
    this.postPhotos = postPhotos;
  }

  static void startPost(Context context, Object post, List<FoTokPhotoDownloader.Photo> photos) {
    new FoTokPhotoDownloadAction(context, post, false, photos).start();
  }

  @Override
  public Object invoke() {
    start();
    return Unit.LIZ;
  }

  @Override
  public Object invoke(Object ignored) {
    start();
    return Unit.LIZ;
  }

  @Override
  public void onClick(View view) {
    start();
  }

  @Override
  public void run() {
    try {
      if (postPhotos != null) {
        FoTokPhotoDownloader.downloadPost(context, target, postPhotos);
      } else {
        FoTokPhotoDownloader.download(context, target, fromMessage);
      }
    } catch (Throwable error) {
      Log.e(TAG, "Photo download crashed", error);
      FoTokFont.toast(context, "Не удалось скачать фото");
    }
  }

  private void start() {
    if (context == null || target == null) {
      return;
    }
    FoTokFont.toast(context, "Скачивание фото…");
    new Thread(this, "FoTokPhotoDownload").start();
  }
}
