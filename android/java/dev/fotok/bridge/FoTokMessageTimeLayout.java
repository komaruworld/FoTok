package dev.fotok.bridge;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.text.Layout;
import android.text.Spanned;
import android.view.View;

/** Aligns the timestamp paragraph to the content width measured by the chat bubble. */
public final class FoTokMessageTimeLayout {
  private FoTokMessageTimeLayout() {}

  public static void draw(View view, Canvas canvas, Layout layout) {
    int last = layout.getLineCount() - 1;
    int width = view.getWidth() - view.getPaddingLeft() - view.getPaddingRight();
    if (last < 1 || width <= 0 || !(layout.getText() instanceof Spanned)
        || layout.getEllipsisCount(last) != 0) {
      layout.draw(canvas);
      return;
    }

    Spanned text = (Spanned) layout.getText();
    int start = layout.getLineStart(last);
    int end = layout.getLineEnd(last);
    if (start == end || end != text.length() || start == 0 || text.charAt(start - 1) != '\n') {
      layout.draw(canvas);
      return;
    }
    FoTokMessageTime[] marks = text.getSpans(start, end, FoTokMessageTime.class);
    if (marks.length != 1 || text.getSpanStart(marks[0]) != start
        || text.getSpanEnd(marks[0]) != end) {
      layout.draw(canvas);
      return;
    }

    float shift = width - layout.getLineRight(last);
    if (shift == 0) {
      layout.draw(canvas);
      return;
    }
    // The host has already translated the canvas by the view's left and top padding.
    Rect clip = canvas.getClipBounds();
    int top = layout.getLineTop(last);
    int saved = canvas.save();
    try {
      if (canvas.clipRect(clip.left, clip.top, clip.right, top)) {
        layout.draw(canvas);
      }
    } finally {
      canvas.restoreToCount(saved);
    }
    saved = canvas.save();
    try {
      if (canvas.clipRect(0, top, width, layout.getHeight())) {
        canvas.translate(shift, 0);
        layout.draw(canvas);
      }
    } finally {
      canvas.restoreToCount(saved);
    }
  }
}
