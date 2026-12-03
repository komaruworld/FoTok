package dev.fotok.bridge;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;

/** Reuses the host drawable's layout, colors, and state across pack changes. */
public final class FoTokSettingsIconDrawable extends DrawableWrapper {
  private final Context context;
  private final String slot;
  private final boolean hasFilledState;
  private final float maxSourceSize;
  private String currentPack;
  private FoTokIconDrawable currentIcon;
  private ColorStateList tint;
  private PorterDuff.Mode tintMode = PorterDuff.Mode.SRC_IN;
  private ColorFilter colorFilter;
  private Bitmap sourceBitmap;
  private final Paint bitmapPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
  private final Rect bitmapBounds = new Rect();

  public FoTokSettingsIconDrawable(Context context, String slot, Drawable original) {
    super(original);
    Context application = context.getApplicationContext();
    this.context = application == null ? context : application;
    this.slot = slot;
    hasFilledState = FoTokIconRoles.filledSlot(slot) != null;
    this.maxSourceSize = 24 * context.getResources().getDisplayMetrics().density;
    colorFilter = original.getColorFilter();
  }

  @Override
  public void draw(Canvas canvas) {
    String pack = FoTokIconPackAsset.selectedPack(context);
    if ("default".equals(pack)) {
      super.draw(canvas);
      return;
    }
    Rect bounds = getBounds();
    if ("original_glyph".equals(slot)) {
      drawSourceGlyph(canvas, bounds, pack);
      return;
    }
    if (!pack.equals(currentPack)) {
      currentIcon = new FoTokIconDrawable(pack, slot);
      currentPack = pack;
      currentIcon.setAlpha(getAlpha());
      updateColor();
    }
    currentIcon.setBounds(bounds);
    boolean active = hasFilledState && (FoTokIconRoles.isActive(getState())
        || FoTokIconRoles.activeTab(getCallback(), slot));
    currentIcon.drawForState(canvas, active);
  }

  private void drawSourceGlyph(Canvas canvas, Rect bounds, String pack) {
    if (bounds.isEmpty()) return;
    float scale = Math.min(1f, maxSourceSize / Math.max(bounds.width(), bounds.height()));
    int width = Math.max(1, Math.round(bounds.width() * scale));
    int height = Math.max(1, Math.round(bounds.height() * scale));
    if (sourceBitmap == null || !pack.equals(currentPack)
        || sourceBitmap.getWidth() != width || sourceBitmap.getHeight() != height) {
      Bitmap bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
      Canvas buffer = new Canvas(bitmap);
      buffer.scale((float) width / bounds.width(), (float) height / bounds.height());
      buffer.translate(-bounds.left, -bounds.top);
      super.draw(buffer);
      styleContour(bitmap, pack);
      sourceBitmap = bitmap;
      currentPack = pack;
    }
    float left = bounds.exactCenterX() - width * 0.5f;
    float top = bounds.exactCenterY() - height * 0.5f;
    int save = canvas.save();
    canvas.translate(left, top);
    // Both buffers are already in device pixels. Disable bitmap density rescaling.
    bitmapBounds.set(0, 0, width, height);
    canvas.drawBitmap(sourceBitmap, null, bitmapBounds, bitmapPaint);
    canvas.restoreToCount(save);
  }

  /** Modulate edge coverage only. Preserve thin strokes and holes carrying semantic details. */
  private static void styleContour(Bitmap bitmap, String pack) {
    int width = bitmap.getWidth();
    int height = bitmap.getHeight();
    if (width < 3 || height < 3) return;
    int[] pixels = new int[width * height];
    bitmap.getPixels(pixels, 0, width, 0, 0, width, height);
    int ink = 0;
    int peak = 0;
    for (int p : pixels) {
      if (Color.alpha(p) > peak) {
        ink = p;
        peak = Color.alpha(p);
      }
    }
    if (peak == 0) return;
    for (int p : pixels) {
      if (Color.alpha(p) < Math.max(1, peak / 3)) continue;
      if (Math.abs(Color.red(p) - Color.red(ink)) > 12
          || Math.abs(Color.green(p) - Color.green(ink)) > 12
          || Math.abs(Color.blue(p) - Color.blue(ink)) > 12) return;
    }
    boolean thin = "solar".equals(pack);
    int strength = "fontawesome".equals(pack) ? 96 : (thin ? 72 : 40);
    int[] output = pixels.clone();
    for (int y = 1; y < height - 1; y++) {
      for (int x = 1; x < width - 1; x++) {
        int i = y * width + x;
        int a = Color.alpha(pixels[i]);
        int left = Color.alpha(pixels[i - 1]), right = Color.alpha(pixels[i + 1]);
        int up = Color.alpha(pixels[i - width]), down = Color.alpha(pixels[i + width]);
        int edge = thin ? Math.min(Math.min(left, right), Math.min(up, down))
            : Math.max(Math.max(left, right), Math.max(up, down));
        if ((thin && edge < a) || (!thin && edge > a)) {
          output[i] = (ink & 0x00ffffff) | ((a + (edge - a) * strength / 256) << 24);
        }
      }
    }
    bitmap.setPixels(output, 0, width, 0, 0, width, height);
  }

  @Override
  public void invalidateDrawable(Drawable who) {
    sourceBitmap = null;
    super.invalidateDrawable(who);
  }

  @Override
  public void setAlpha(int alpha) {
    if (getAlpha() == alpha) return;
    super.setAlpha(alpha);
    sourceBitmap = null;
    if (currentIcon != null) currentIcon.setAlpha(alpha);
    invalidateSelf();
  }

  @Override
  public void setColorFilter(ColorFilter filter) {
    if (colorFilter == filter) return;
    super.setColorFilter(filter);
    colorFilter = filter;
    updateColor();
  }

  @Override
  public void setTintList(ColorStateList colors) {
    super.setTintList(colors);
    tint = colors;
    updateColor();
  }

  @Override
  public void setTintMode(PorterDuff.Mode mode) {
    super.setTintMode(mode);
    tintMode = mode;
    updateColor();
  }

  @Override
  public boolean isStateful() {
    return hasFilledState || super.isStateful() || (tint != null && tint.isStateful());
  }

  @Override
  protected boolean onStateChange(int[] state) {
    boolean changed = super.onStateChange(state);
    if (tint != null && tint.isStateful()) {
      updateColor();
      changed = true;
    }
    if (hasFilledState) invalidateSelf();
    return changed || hasFilledState;
  }

  private void updateColor() {
    sourceBitmap = null;
    if (currentIcon == null) return;
    ColorFilter filter = colorFilter;
    if (filter == null && tint != null && tintMode != null) {
      int color = tint.getColorForState(getState(), tint.getDefaultColor());
      filter = new PorterDuffColorFilter(color, tintMode);
    }
    currentIcon.setColorFilter(filter);
    invalidateSelf();
  }
}
