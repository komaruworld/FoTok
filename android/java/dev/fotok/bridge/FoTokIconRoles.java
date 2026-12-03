package dev.fotok.bridge;

import android.graphics.Path;
import android.graphics.RectF;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;

/** Matches complete TikTok glyph names so badges and compound icons keep their own artwork. */
final class FoTokIconRoles {
  private FoTokIconRoles() {}

  /** Control points can extend beyond the visible outline of a Bezier curve. */
  static RectF visibleBounds(Path path) {
    RectF bounds = new RectF();
    if (Build.VERSION.SDK_INT < 26 || path.isEmpty()) {
      path.computeBounds(bounds, true);
      return bounds;
    }
    float[] points = path.approximate(0.05f);
    bounds.set(points[1], points[2], points[1], points[2]);
    for (int i = 3; i < points.length; i += 3) {
      bounds.union(points[i + 1], points[i + 2]);
    }
    return bounds;
  }

  static String forResource(String name) {
    if (!name.startsWith("icon_")) return null;
    String glyph = name.substring(5);
    if (glyph.startsWith("color_") || glyph.startsWith("bitmap_")
        || glyph.contains("_color_") || glyph.startsWith("tiktok_")) return null;
    int separator = glyph.indexOf('_');
    String family = separator < 0 ? glyph : glyph.substring(0, separator);
    switch (family) {
      case "android": case "apple": case "capcut": case "chromecast": case "discord":
      case "facebook": case "instagram": case "kakaotalk": case "lemon8": case "messenger":
      case "playstation": case "shopify": case "snapchat": case "spotify": case "steam":
      case "telegram": case "twitter": case "vk": case "whatsapp": case "xbox":
      case "youtube": case "zalo": return null;
      default: break;
    }
    if (glyph.startsWith("2pt_") || glyph.startsWith("3pt_")) glyph = glyph.substring(4);
    if (glyph.endsWith("_ltr")) glyph = glyph.substring(0, glyph.length() - 4);
    boolean filled = glyph.endsWith("_fill") || glyph.endsWith("_filled");
    if (filled) glyph = glyph.substring(0, glyph.lastIndexOf('_'));
    String slot;
    switch (glyph) {
      case "tab_bottom_home": case "tab_home": case "house": slot = "bottom_home"; break;
      case "tab_bottom_friends": slot = "bottom_friends"; break;
      case "compass": case "tab_discover": case "tab_explore": slot = "bottom_discover"; break;
      case "inbox": case "tab_bottom_inbox": case "tab_inbox": slot = "bottom_inbox"; break;
      case "tab_bottom_profile": case "tab_account": slot = "bottom_profile"; break;
      // TikTok composites its own plate and foreground, sometimes as separate resources.
      case "tab_bottom_create": case "plus": return null;
      case "tab_live": case "tab_live_tv": return "top_live";
      case "magnifying_glass": return "top_search";
      case "heart": case "like": case "tab_heart": slot = "video_like"; break;
      case "bookmark": slot = "video_bookmark"; break;
      case "comment": case "comment_large": case "n_comment": case "bubble_ellipsis_right":
        slot = "video_comment"; break;
      case "arrow_turn_up_right": slot = "video_share"; break;
      case "repost": return "profile_reposts";
      case "lock": return "profile_private_lock";
      case "eye": return "profile_views";
      case "x_mark": return "common_close";
      case "map_pin": return "composer_location";
      case "person_plus": return "composer_person_add";
      case "wallet": return "balance_wallet";
      case "menu": case "three_line_horizontal": return "profile_menu";
      case "globe_language": case "translate": return "settings_language";
      case "dark_mode": return "settings_display";
      case "activity_history": case "history": return "settings_activity";
      case "storage": case "database": return "settings_storage";
      case "advertising": case "ads": return "settings_ads";
      case "download_arrow": return "settings_download";
      case "accessibility_settings": return "settings_accessibility";
      default:
        String catalogSlot = FoTokInterfaceGlyphs.slot(glyph, filled);
        return catalogSlot != null ? catalogSlot : "original_glyph";
    }
    return filled ? slot + "_filled" : slot;
  }

  static int widthDp(String slot) {
    if (slot.equals("bottom_create")) return 36;
    if (slot.startsWith("video_")) return 32;
    if (slot.startsWith("settings_") || slot.startsWith("composer_")) return 20;
    return 24;
  }

  static int heightDp(String slot) {
    return slot.equals("bottom_create") ? 24 : widthDp(slot);
  }

  static String filledSlot(String slot) {
    if (slot.startsWith("ui_")) {
      int variant = Integer.parseInt(slot.substring(3));
      return variant % 6 == 0 ? "ui_" + (variant + 1) : null;
    }
    switch (slot) {
      case "bottom_home": case "bottom_discover": case "bottom_friends":
      case "bottom_inbox": case "bottom_profile": case "video_like": case "video_bookmark":
      case "video_comment": case "video_share":
        return slot + "_filled";
      case "profile_liked_heart": return "video_like_filled";
      case "profile_favorites_bookmark": return "video_bookmark_filled";
      default: return null;
    }
  }

  static boolean isActive(int[] states) {
    for (int state : states) {
      if (state == android.R.attr.state_pressed || state == android.R.attr.state_selected
          || state == android.R.attr.state_activated || state == android.R.attr.state_checked) {
        return true;
      }
    }
    return false;
  }

  static boolean activeTab(android.graphics.drawable.Drawable.Callback callback, String slot) {
    if (!(callback instanceof View) || !slot.startsWith("bottom_")) return false;
    View view = (View) callback;
    for (int level = 0; level < 4; level++) {
      if (view.isSelected() || view.isActivated() || view.isPressed()) return true;
      if (!(view.getParent() instanceof View)) break;
      view = (View) view.getParent();
    }
    return false;
  }

  /** Ignore small overlays even when their parent carries the tab's accessibility label. */
  static boolean fits(View view, String slot) {
    ViewGroup.LayoutParams layout = view.getLayoutParams();
    int width = view.getWidth() > 0 ? view.getWidth() : view.getMeasuredWidth();
    int height = view.getHeight() > 0 ? view.getHeight() : view.getMeasuredHeight();
    if (layout != null) {
      if (width <= 0) width = layout.width;
      if (height <= 0) height = layout.height;
    }
    float density = view.getResources().getDisplayMetrics().density;
    int min = Math.round(16 * density);
    int max = Math.round((slot.equals("bottom_create") ? 96 : 72) * density);
    return width >= min && height >= min && width <= max && height <= max;
  }
}
