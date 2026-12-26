package dev.fotok.bridge;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.icu.text.RelativeDateTimeFormatter;
import android.icu.text.RelativeDateTimeFormatter.RelativeUnit;
import android.os.Build;
import android.text.format.DateUtils;
import android.view.View;
import android.widget.LinearLayout;
import com.ss.android.ugc.aweme.feed.model.Aweme;
import com.ss.android.ugc.aweme.feed.model.AwemeExtKt;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Provides the native author row's publication text and its feed preferences. */
public final class FoTokFeedDate implements View.OnClickListener, DialogInterface.OnClickListener {
  private static final String ENABLED = "fotok.feed.show_date";
  private static final String FORMAT = "fotok.feed.date_format";
  private static final String FORMAT_TITLE = "Формат даты публикации";
  private static final int DATE = 0;
  private static final int DATE_TIME = 1;
  private static final int RELATIVE = 2;

  private final Activity activity;

  private FoTokFeedDate(Activity activity) {
    this.activity = activity;
  }

  private static SharedPreferences preferences(Context context) {
    return context.getSharedPreferences("fotok", Context.MODE_PRIVATE);
  }

  private static int selected(Context context) {
    int value = preferences(context).getInt(FORMAT, DATE);
    return value >= DATE && value <= RELATIVE ? value : DATE;
  }

  /** Null leaves TikTok's original label selection intact. */
  public static String label(String page, Aweme video) {
    if (!"homepage_hot".equals(page) || video == null || video.isAd()
        || AwemeExtKt.isDelete(video) || AwemeExtKt.isScheduleVideo(video)) {
      return null;
    }
    Context context = FoTokLanguage.context();
    if (context == null || !preferences(context).getBoolean(ENABLED, true)) {
      return null;
    }
    long seconds = video.getCreateTime();
    if (seconds <= 0 || seconds > Long.MAX_VALUE / 1000L) {
      return null;
    }
    return "· " + format(seconds * 1000L, System.currentTimeMillis(), selected(context));
  }

  private static String format(long time, long now, int mode) {
    if (mode == RELATIVE) {
      if (Build.VERSION.SDK_INT >= 24) {
        return relative(Math.max(0, now - time));
      }
      return DateUtils.getRelativeTimeSpanString(time, now, DateUtils.MINUTE_IN_MILLIS).toString();
    }
    String pattern = mode == DATE_TIME ? "dd.MM.yyyy HH:mm" : "dd.MM.yyyy";
    return new SimpleDateFormat(pattern, Locale.US).format(new Date(time));
  }

  private static String relative(long elapsed) {
    long unit;
    RelativeUnit name;
    if (elapsed >= DateUtils.DAY_IN_MILLIS) {
      unit = DateUtils.DAY_IN_MILLIS;
      name = RelativeUnit.DAYS;
    } else if (elapsed >= DateUtils.HOUR_IN_MILLIS) {
      unit = DateUtils.HOUR_IN_MILLIS;
      name = RelativeUnit.HOURS;
    } else if (elapsed >= DateUtils.MINUTE_IN_MILLIS) {
      unit = DateUtils.MINUTE_IN_MILLIS;
      name = RelativeUnit.MINUTES;
    } else {
      unit = DateUtils.SECOND_IN_MILLIS;
      name = RelativeUnit.SECONDS;
    }
    return RelativeDateTimeFormatter.getInstance()
        .format(elapsed / unit, RelativeDateTimeFormatter.Direction.LAST, name);
  }

  private static String[] examples() {
    long now = System.currentTimeMillis();
    long sample = now - 6 * DateUtils.DAY_IN_MILLIS;
    return new String[] {
      format(sample, now, DATE), format(sample, now, DATE_TIME), format(sample, now, RELATIVE)
    };
  }

  public static void addRows(Activity activity, LinearLayout card, boolean dark) {
    card.addView(FoTokUi.divider(activity, dark));
    card.addView(FoTokUi.toggleRow(activity, "Показывать дату публикации",
        "Рядом с автором в рекомендациях", ENABLED, true, dark));
    card.addView(FoTokUi.divider(activity, dark));
    card.addView(FoTokUi.actionRow(activity, FORMAT_TITLE, examples()[selected(activity)],
        new FoTokFeedDate(activity), dark));
  }

  @Override
  public void onClick(View view) {
    new AlertDialog.Builder(activity)
        .setTitle(FoTokLanguage.text(activity, FORMAT_TITLE))
        .setSingleChoiceItems(examples(), selected(activity), this)
        .setNegativeButton(FoTokLanguage.text(activity, "Отмена"), null)
        .show();
  }

  @Override
  public void onClick(DialogInterface dialog, int index) {
    preferences(activity).edit().putInt(FORMAT, index).apply();
    dialog.dismiss();
    activity.recreate();
  }
}
