package dev.fotok.bridge;

import android.content.SharedPreferences;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.WeakHashMap;

public final class FoTokCommentTimeLayout
    implements ViewTreeObserver.OnGlobalLayoutListener, View.OnAttachStateChangeListener {
  private static final int ACTION_ROW = 0x7f0a19b9;
  private static final int INLINE_PIN = 0x7f0a3b67;
  private static final int INLINE_TRANSLATE = 0x7f0a961f;
  private static final int CONTENT_END = 0x7f0a3587;
  private static final int REACTIONS = 0x7f0a21f3;
  private static final int AUTHOR_REACTION = 0x7f0a4736;
  private static final int AUTHOR_REACTION_STUB = 0x7f0a4652;
  private static final int COMMENT_REACTION_ROW = 0x7f0a3329;
  private static final int LEGACY_ACTION_DATE = 0x7f0a1990;
  private static final int LEGACY_INLINE_DATE = 0x7f0a885f;
  private static final WeakHashMap<TextView, Boolean> INSTALLED = new WeakHashMap<>();

  private final TextView date;
  private final int originalMaxWidth;
  private final int originalMaxEms;
  private final int originalMaxLines;
  private final TextUtils.TruncateAt originalEllipsize;
  private ViewTreeObserver observer;

  private FoTokCommentTimeLayout(TextView date) {
    this.date = date;
    originalMaxWidth = date.getMaxWidth();
    originalMaxEms = date.getMaxEms();
    originalMaxLines = date.getMaxLines();
    originalEllipsize = date.getEllipsize();
  }

  public static void setText(TextView date, CharSequence text) {
    FoTokVersionText.setText(date, text);
    if (!INSTALLED.containsKey(date)) {
      FoTokCommentTimeLayout listener = new FoTokCommentTimeLayout(date);
      INSTALLED.put(date, true);
      date.addOnAttachStateChangeListener(listener);
      if (date.isAttachedToWindow()) {
        listener.onViewAttachedToWindow(date);
      }
    }
  }

  @Override
  public void onViewAttachedToWindow(View view) {
    observer = view.getViewTreeObserver();
    observer.addOnGlobalLayoutListener(this);
  }

  @Override
  public void onViewDetachedFromWindow(View view) {
    if (observer != null && observer.isAlive()) {
      observer.removeOnGlobalLayoutListener(this);
    }
    observer = null;
  }

  @Override
  public void onGlobalLayout() {
    if (!date.isShown() || originalMaxLines < 0
        || !(date.getParent() instanceof ViewGroup)) {
      return;
    }
    SharedPreferences preferences = date.getContext().getSharedPreferences("fotok", 0);
    if (!preferences.getBoolean("fotok.enabled", true)
        || FoTokCommentTime.selected(date.getContext()) == 0) {
      setLimits(originalMaxWidth, originalMaxLines, originalEllipsize);
      if (originalMaxEms >= 0 && date.getMaxEms() != originalMaxEms) {
        date.setMaxEms(originalMaxEms);
      }
      return;
    }
    ViewGroup parent = (ViewGroup) date.getParent();
    boolean legacy = date.getId() == LEGACY_ACTION_DATE || date.getId() == LEGACY_INLINE_DATE;
    boolean inActionRow =
        parent.getId() == (legacy ? 0x7f0a1993 : ACTION_ROW) && parent instanceof LinearLayout;
    View row = inActionRow ? parent : date;
    if (!(row.getParent() instanceof ViewGroup)) {
      return;
    }
    ViewGroup cell = (ViewGroup) row.getParent();
    View inset = cell.findViewById(legacy ? 0x7f0a35c7 : CONTENT_END);
    if (cell.getWidth() == 0 || inset == null) {
      return;
    }

    boolean rtl = cell.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
    int start = rtl ? cell.getWidth() - row.getRight() : row.getLeft();
    int end = rtl ? cell.getWidth() - inset.getRight() : inset.getLeft();
    end = Math.min(end, occupiedStart(cell, legacy ? 0x7f0a219f : REACTIONS, row, rtl, end));
    end = Math.min(
        end, occupiedStart(cell, legacy ? 0x7f0a335f : COMMENT_REACTION_ROW, row, rtl, end));
    int reserved = margins(date);
    if (inActionRow) {
      reserved += parent.getPaddingStart() + parent.getPaddingEnd() + margins(parent);
      for (int index = 0; index < parent.getChildCount(); index++) {
        View action = parent.getChildAt(index);
        if (action != date) {
          reserved += occupiedWidth(action);
        }
      }
      reserved += occupiedWidth(cell.findViewById(legacy ? 0x7f0a4828 : AUTHOR_REACTION));
      reserved += occupiedWidth(cell.findViewById(legacy ? 0x7f0a4751 : AUTHOR_REACTION_STUB));
    } else {
      reserved += occupiedWidth(cell.findViewById(legacy ? 0x7f0a3c3e : INLINE_PIN));
      reserved += occupiedWidth(cell.findViewById(legacy ? 0x7f0a94e6 : INLINE_TRANSLATE));
    }
    int available = Math.max(0, end - start - reserved);
    if (originalMaxWidth >= 0) {
      available = Math.min(available, originalMaxWidth);
    }
    setLimits(available, 1, TextUtils.TruncateAt.END);
  }

  private void setLimits(int maxWidth, int maxLines, TextUtils.TruncateAt ellipsize) {
    // TextView returns -1 for limits originally expressed in ems or pixels, respectively.
    if (maxWidth >= 0 && date.getMaxWidth() != maxWidth) {
      date.setMaxWidth(maxWidth);
    }
    if (maxLines >= 0 && date.getMaxLines() != maxLines) {
      date.setMaxLines(maxLines);
    }
    if (date.getEllipsize() != ellipsize) {
      date.setEllipsize(ellipsize);
    }
  }

  private static int occupiedStart(
      ViewGroup cell, int id, View row, boolean rtl, int fallback) {
    View action = cell.findViewById(id);
    if (action == null || action.getParent() != cell || action.getVisibility() == View.GONE
        || action.getWidth() == 0 || action.getTop() >= row.getBottom()
        || action.getBottom() <= row.getTop()) {
      return fallback;
    }
    return rtl ? cell.getWidth() - action.getRight() : action.getLeft();
  }

  private static int occupiedWidth(View action) {
    return action == null || action.getVisibility() == View.GONE
        ? 0
        : action.getMeasuredWidth() + margins(action);
  }

  private static int margins(View view) {
    if (view.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
      ViewGroup.MarginLayoutParams params = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
      return params.getMarginStart() + params.getMarginEnd();
    }
    return 0;
  }
}
