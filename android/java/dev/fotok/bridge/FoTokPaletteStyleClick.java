package dev.fotok.bridge;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.FrameLayout;

/** Allows FoTok to use a different Material You scheme for the same wallpaper. */
public final class FoTokPaletteStyleClick
    implements View.OnClickListener, DialogInterface.OnClickListener {
  public static final String KEY = "fotok.appearance.wallpaper_style";
  private static final String TITLE = "Стиль Material You";
  private static final String[] STYLES = {
    "system", "tonal_spot", "fruit_salad", "monochrome", "neutral",
    "vibrant", "expressive", "rainbow", "fidelity", "content"
  };
  private static final String[] LABELS = {
    "Как в Android", "Tonal Spot", "Fruit Salad", "Monochrome", "Neutral",
    "Vibrant", "Expressive", "Rainbow", "Fidelity", "Content"
  };

  private final Activity activity;
  private final boolean dark;
  private final FrameLayout row;

  private FoTokPaletteStyleClick(Activity activity, boolean dark) {
    this.activity = activity;
    this.dark = dark;
    row = new FrameLayout(activity);
    updateRow();
  }

  public static View createRow(Activity activity, boolean dark) {
    return new FoTokPaletteStyleClick(activity, dark).row;
  }

  public static String selected(Context context) {
    return STYLES[selectedIndex(context)];
  }

  private static SharedPreferences preferences(Context context) {
    return context.getSharedPreferences("fotok", Context.MODE_PRIVATE);
  }

  private static int selectedIndex(Context context) {
    String selected;
    try {
      selected = preferences(context).getString(KEY, STYLES[0]);
    } catch (ClassCastException ignored) {
      return 0;
    }
    for (int i = 0; i < STYLES.length; i++) {
      if (STYLES[i].equals(selected)) {
        return i;
      }
    }
    return 0;
  }

  private String label(int index) {
    return FoTokLanguage.text(activity, LABELS[index]);
  }

  private void updateRow() {
    String format = FoTokLanguage.text(activity, "%1$s · При включённом Material You");
    String summary = String.format(format, label(selectedIndex(activity)));
    row.removeAllViews();
    row.addView(FoTokUi.actionRow(activity, TITLE, summary, this, dark));
  }

  @Override
  public void onClick(View view) {
    String[] labels = LABELS.clone();
    labels[0] = label(0);
    new AlertDialog.Builder(activity)
        .setTitle(FoTokLanguage.text(activity, TITLE))
        .setSingleChoiceItems(labels, selectedIndex(activity), this)
        .setNegativeButton(FoTokLanguage.text(activity, "Отмена"), null)
        .show();
  }

  @Override
  public void onClick(DialogInterface dialog, int index) {
    dialog.dismiss();
    if (index >= 0 && index < STYLES.length && index != selectedIndex(activity)) {
      preferences(activity).edit().putString(KEY, STYLES[index]).apply();
      updateRow();
    }
  }
}
