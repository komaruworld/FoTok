package dev.fotok.bridge;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.view.View;

/** Opens a static or animated sticker format picker and refreshes the current FoTok page. */
public final class FoTokStickerFormatClick
    implements View.OnClickListener, DialogInterface.OnClickListener {
  private final Activity activity;
  private final boolean animated;

  public FoTokStickerFormatClick(Activity activity, boolean animated) {
    this.activity = activity;
    this.animated = animated;
  }

  @Override
  public void onClick(View view) {
    String title =
        FoTokLanguage.text(activity, animated ? "Анимированные стикеры" : "Статичные стикеры");
    String[] formats =
        animated ? new String[] {".gif", ".mp4", ".webm"} : new String[] {".png", ".jpg", ".jpeg"};
    int selected =
        FoTokStickerFormat.indexOf(FoTokStickerFormat.selected(activity, animated), animated);
    new AlertDialog.Builder(activity)
        .setTitle(title)
        .setSingleChoiceItems(formats, selected, this)
        .setNegativeButton(FoTokLanguage.text(activity, "Отмена"), null)
        .show();
  }

  @Override
  public void onClick(DialogInterface dialog, int selected) {
    FoTokStickerFormat.save(activity, FoTokStickerFormat.fromIndex(selected, animated), animated);
    dialog.dismiss();
    activity.recreate();
  }
}
