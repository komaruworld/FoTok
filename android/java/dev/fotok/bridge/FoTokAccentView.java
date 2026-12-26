package dev.fotok.bridge;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.WeakHashMap;

/** Applies FoTok accents at TikTok's own icon and badge binding points. */
public final class FoTokAccentView {
    private static final WeakHashMap<View, Integer> layerColors = new WeakHashMap<>();
    private static int likeFrameColor;
    private static Paint likeFramePaint;
    private static int repostAccent;
    private static int[] repostColors;

    private FoTokAccentView() {}

    public static void applyLikeDrawablePairAfterStock(Context context, Drawable checked) {
        int color = FoTokAccent.resolveLikes(context);
        if (checked != null && color != 0) {
            checked.mutate().setColorFilter(color, PorterDuff.Mode.SRC_IN);
        }
    }

    public static int beginLikeFrame(ImageView view, Canvas canvas) {
        int color = FoTokAccent.resolveLikes(view.getContext());
        if (color == 0) {
            return -1;
        }
        if (color != likeFrameColor) {
            likeFramePaint = brandPaint(color);
            likeFrameColor = color;
        }
        return canvas.saveLayer(0, 0, view.getWidth(), view.getHeight(), likeFramePaint);
    }

    public static void endLikeFrame(Canvas canvas, int layer) {
        if (layer >= 0) {
            canvas.restoreToCount(layer);
        }
    }

    public static int doubleTapLikeColor(View view, int stockColor) {
        int color = FoTokAccent.resolveLikes(view.getContext());
        return color == 0 ? stockColor : color;
    }

    public static int[] repostGradient(View view, int[] stock) {
        int accent = FoTokAccent.resolveLikes(view.getContext());
        if (accent == 0 || stock.length != 3) {
            return stock;
        }
        if (accent != repostAccent) {
            // The label and arrows stay white even when the user picks a light accent.
            int fill = accent | Color.BLACK;
            while (isLightRepostColor(fill)) {
                fill = shade(fill, 90);
            }
            repostColors = new int[] {shade(fill, 88), shade(fill, 96), fill};
            repostAccent = accent;
        }
        return repostColors;
    }

    private static boolean isLightRepostColor(int color) {
        if (android.os.Build.VERSION.SDK_INT >= 24) {
            return Color.luminance(color) > 0.18f;
        }
        return Color.red(color) * 299 + Color.green(color) * 587 + Color.blue(color) * 114 > 116000;
    }

    private static int shade(int color, int percent) {
        return Color.rgb(Color.red(color) * percent / 100, Color.green(color) * percent / 100,
                Color.blue(color) * percent / 100);
    }

    public static void applyDoubleTapLikeDrawable(ImageView view) {
        int color = FoTokAccent.resolveLikes(view.getContext());
        if (color == 0) {
            view.clearColorFilter();
        } else {
            view.setColorFilter(color, PorterDuff.Mode.SRC_IN);
        }
    }

    public static void applyFollowBadge(View view) {
        if (view != null) {
            applyBrandLayer(view, optionalColor(view, "fotok.accent.follow"));
        }
    }

    public static void applyCommentSend(View view) {
        if (view instanceof ImageView && FoTokDynamicColors.resources != null) {
            applyBrandLayer(view, FoTokAccent.elementColor(view.getContext()));
        }
    }

    public static void applyFriendsDot(ImageView dot, String tab) {
        if ("FRIENDS_TAB".equals(tab) && FoTokDynamicColors.resources != null) {
            int color = FoTokAccent.elementColor(dot.getContext());
            if (color != 0) {
                dot.setImageTintList(ColorStateList.valueOf(color));
            }
        }
    }

    public static void applyInboxBadge(TextView badge, String tab) {
        if (badge != null && "NOTIFICATION".equals(tab)) {
            boolean wallpaper = FoTokDynamicColors.resources != null;
            int color = wallpaper ? FoTokAccent.elementColor(badge.getContext())
                    : optionalColor(badge, "fotok.accent.inbox");
            if (color != 0) {
                badge.setBackgroundTintList(ColorStateList.valueOf(color));
                if (wallpaper) {
                    badge.setTextColor(Color.luminance(color) > 0.179f ? Color.BLACK : Color.WHITE);
                }
            }
        }
    }

    public static int resolveInboxRowBadgeBackground(Context context, int stock) {
        if (FoTokDynamicColors.resources == null) {
            return stock;
        }
        int primary = FoTokAccent.elementColor(context);
        return primary == 0 ? stock : primary;
    }

    public static int resolveInboxRowBadgeContent(Context context, int stock) {
        int primary = resolveInboxRowBadgeBackground(context, 0);
        return primary == 0 ? stock : (Color.luminance(primary) > 0.179f ? Color.BLACK : Color.WHITE);
    }

    private static int optionalColor(View view, String key) {
        Context context = view.getContext();
        return context.getSharedPreferences("fotok", Context.MODE_PRIVATE).getBoolean(key, false)
                ? FoTokAccent.elementColor(context) : 0;
    }

    private static void applyBrandLayer(View view, int color) {
        Integer previous = layerColors.get(view);
        if (color == 0) {
            if (previous != null) {
                layerColors.remove(view);
                view.setLayerType(View.LAYER_TYPE_NONE, null);
            }
            return;
        }
        if (previous != null && previous == color) {
            return;
        }

        view.setLayerType(View.LAYER_TYPE_HARDWARE, brandPaint(color));
        layerColors.put(view, color);
    }

    private static Paint brandPaint(int color) {
        // The PNG and Lottie artwork mix #FE2C55 with white and neutral shadows.
        // R - G measures the brand component and vanishes on the neutral pixels.
        float red = (Color.red(color) - 254) / 210f;
        float green = (Color.green(color) - 44) / 210f;
        float blue = (Color.blue(color) - 85) / 210f;
        Paint paint = new Paint();
        paint.setColorFilter(new ColorMatrixColorFilter(new float[] {
                1 + red, -red, 0, 0, 0,
                green, 1 - green, 0, 0, 0,
                blue, -blue, 1, 0, 0,
                0, 0, 0, 1, 0
        }));
        return paint;
    }

    private static void applyCommentLike(Object child, Boolean liked) {
        if (!(child instanceof View) || !Boolean.TRUE.equals(liked)) {
            return;
        }
        int color = FoTokAccent.resolveLikes(((View) child).getContext());
        if (color == 0) {
            return;
        }
        if (child instanceof ImageView) {
            // Only the filled icon is passed here. TikTok controls the outline separately.
            ((ImageView) child).setColorFilter(color);
        } else if (child instanceof TextView) {
            // The binder restores the themed text color on each unliked bind.
            ((TextView) child).setTextColor(color);
        }
    }

    public static void applyMainCommentLikeChild(Object child, Boolean liked) {
        applyCommentLike(child, liked);
    }

    public static void applyCompactCommentLikeChild(Object child, Boolean liked) {
        applyCommentLike(child, liked);
    }

    public static void applyPhotoCommentLikeChild(Object child, Boolean liked) {
        applyCommentLike(child, liked);
    }

    public static void applyPhotoCommentLikeChildV2(Object child, Boolean liked) {
        applyCommentLike(child, liked);
    }
}
