package dev.fotok.bridge;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.view.View;

/** Opens the FoTok language picker and redraws settings after a choice. */
public final class FoTokLanguageClick
    implements View.OnClickListener, DialogInterface.OnClickListener {
  private final Activity activity;

  public FoTokLanguageClick(Activity activity) {
    this.activity = activity;
  }

  @Override
  public void onClick(View view) {
    new AlertDialog.Builder(activity)
        .setTitle(FoTokLanguage.text(activity, "Язык FoTok"))
        .setSingleChoiceItems(
            FoTokLanguage.options(activity), FoTokLanguage.selectedIndex(activity), this)
        .setNegativeButton(FoTokLanguage.text(activity, "Отмена"), null)
        .show();
  }

  @Override
  public void onClick(DialogInterface dialog, int selected) {
    FoTokLanguage.save(activity, FoTokLanguage.fromIndex(selected));
    dialog.dismiss();
    activity.recreate();
  }
}
