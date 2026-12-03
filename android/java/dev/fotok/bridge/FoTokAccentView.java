package dev.fotok.bridge;

import android.content.Context;
import android.content.res.ColorStateList;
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

    private FoTokAccentView() {}

    public static void applyLikeDrawablePairAfterStock(Context context, Drawable checked) {
        int color = FoTokAccent.resolveLikes(context);
        if (checked != null && color != 0) {
            checked.mutate().setColorFilter(color, PorterDuff.Mode.SRC_IN);
        }
    }

    public static void applyCurrentLikeLottie(ImageView view, boolean animation) {
        applyBrandLayer(view, animation ? FoTokAccent.resolveLikes(view.getContext()) : 0);
    }

    public static void applyFollowBadge(View view) {
        if (view != null) {
            applyBrandLayer(view, optionalColor(view, "fotok.accent.follow"));
        }
    }

    public static void applyInboxBadge(TextView badge, String tab) {
        if (badge != null && "NOTIFICATION".equals(tab)) {
            int color = optionalColor(badge, "fotok.accent.inbox");
            if (color != 0) {
                badge.setBackgroundTintList(ColorStateList.valueOf(color));
            }
        }
    }

    private static int optionalColor(View view, String key) {
        Context context = view.getContext();
        return context.getSharedPreferences("fotok", Context.MODE_PRIVATE).getBoolean(key, false)
                ? FoTokAccent.color(context) : 0;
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
        view.setLayerType(View.LAYER_TYPE_HARDWARE, paint);
        layerColors.put(view, color);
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
