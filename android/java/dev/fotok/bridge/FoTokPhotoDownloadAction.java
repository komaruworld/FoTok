package dev.fotok.bridge;

import android.content.Context;
import android.util.Log;
import android.view.View;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;

/** Menu action that saves the photos of a comment or a direct message. */
public final class FoTokPhotoDownloadAction
    implements Function0, Function1, View.OnClickListener, Runnable {
  private static final String TAG = "FoTokPhotoDownload";

  private final Context context;
  private final boolean fromMessage;
  private final Object target;

  public FoTokPhotoDownloadAction(Context context, Object target, boolean fromMessage) {
    Context applicationContext = context == null ? null : context.getApplicationContext();
    this.context = applicationContext == null ? context : applicationContext;
    this.target = target;
    this.fromMessage = fromMessage;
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
      FoTokPhotoDownloader.download(context, target, fromMessage);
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
