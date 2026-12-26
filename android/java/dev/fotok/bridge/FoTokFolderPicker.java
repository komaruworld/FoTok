package dev.fotok.bridge;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.provider.DocumentsContract;
import android.view.View;

/** One settings row per destination, with separate request codes across activity recreation. */
final class FoTokFolderPicker implements View.OnClickListener, DialogInterface.OnClickListener {
  private static final int PICK_MEDIA = 0x10df;
  private static final int PICK_STICKERS = 0x10e0;

  private final Activity activity;
  private final int request;
  private final String key;
  private final String title;

  private FoTokFolderPicker(Activity activity, int request) {
    this.activity = activity;
    this.request = request;
    key = request == PICK_MEDIA ? FoTokDownloadFolder.MEDIA : FoTokDownloadFolder.STICKERS;
    title = request == PICK_MEDIA ? "Фото и видео" : "Стикеры и фото из комментариев";
  }

  static View row(Activity activity, boolean stickers, boolean dark) {
    FoTokFolderPicker picker = new FoTokFolderPicker(activity, stickers ? PICK_STICKERS : PICK_MEDIA);
    String summary = FoTokDownloadFolder.summary(activity, picker.key);
    return FoTokUi.actionRow(activity, picker.title, summary, picker, dark);
  }

  @Override
  public void onClick(View view) {
    String[] options = {
      FoTokLanguage.text(activity, "Выбрать папку"),
      FoTokLanguage.text(activity, "Вернуть по умолчанию")
    };
    new AlertDialog.Builder(activity)
        .setTitle(FoTokLanguage.text(activity, title))
        .setItems(options, this)
        .setNegativeButton(FoTokLanguage.text(activity, "Отмена"), null)
        .show();
  }

  @Override
  public void onClick(DialogInterface dialog, int index) {
    if (index == 1) {
      FoTokDownloadFolder.replace(activity, key, null, null);
      refresh();
      return;
    }
    Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
    intent.addFlags(FoTokDownloadFolder.ACCESS | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
    Uri previous = FoTokDownloadFolder.selected(activity, key);
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && previous != null) {
      intent.putExtra(DocumentsContract.EXTRA_INITIAL_URI, previous);
    }
    try {
      activity.startActivityForResult(intent, request);
    } catch (RuntimeException error) {
      FoTokDownloadFolder.showError(activity);
    }
  }

  static void onResult(Activity activity, int request, int result, Intent data) {
    if ((request != PICK_MEDIA && request != PICK_STICKERS) || result != Activity.RESULT_OK) {
      return;
    }
    int access = FoTokDownloadFolder.ACCESS;
    if (data == null || data.getData() == null || (data.getFlags() & access) != access) {
      FoTokDownloadFolder.showError(activity);
      return;
    }
    new FoTokFolderPicker(activity, request).validate(data.getData());
  }

  private void validate(final Uri tree) {
    new Thread(
            new Runnable() {
              @Override
              public void run() {
                Context context = activity.getApplicationContext();
                try {
                  String name = FoTokDownloadFolder.writableName(context.getContentResolver(), tree);
                  if (name == null || name.isEmpty()) {
                    FoTokDownloadFolder.showError(context);
                    return;
                  }
                  FoTokDownloadFolder.replace(context, key, tree, name);
                } catch (RuntimeException error) {
                  FoTokDownloadFolder.showError(context);
                  return;
                }
                activity.runOnUiThread(
                    new Runnable() {
                      @Override
                      public void run() {
                        refresh();
                      }
                    });
              }
            },
            "FoTokFolderPicker")
        .start();
  }

  private void refresh() {
    if (!activity.isFinishing() && !activity.isDestroyed()) {
      activity.setContentView(FoTokSectionUi.downloadsPage(activity));
    }
  }
}
