package dev.fotok.bridge;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import java.io.IOException;
import java.io.StringReader;
import java.util.Locale;
import java.util.Map;
import java.util.Properties;
import java.util.TreeMap;
import java.util.regex.Pattern;
import org.json.JSONObject;

/** Builds the settings section shown before copying device information. */
public final class FoTokSettingsReport {
  private static final String AB_PREFIX = "fotok.ab.";
  private static final Pattern FLAG = Pattern.compile("[a-zA-Z0-9_.-]{1,128}");
  private static final int TEXT_LIMIT = 1024;
  private static final int MAX_FLAGS = 150;

  private final Context context;
  private final Map<String, ?> settings;
  private final StringBuilder output;

  private FoTokSettingsReport(Context context, StringBuilder output) {
    this.context = context;
    this.output = output;
    settings = context.getSharedPreferences("fotok", Context.MODE_PRIVATE).getAll();
  }

  public static void append(Context context, StringBuilder output, String build) {
    FoTokSettingsReport report = new FoTokSettingsReport(context, output);
    report.device(build);
    report.general();
    report.experiments();
    report.feed();
    report.comments();
    report.privacy();
    report.appearance();
    report.downloads();
    report.notifications();
    report.diagnostics();
  }

  private void device(String build) {
    String version;
    try {
      version = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
    } catch (PackageManager.NameNotFoundException missing) {
      version = "unknown";
    }
    output.append("# ").append(FoTokLanguage.text(context, "Перед отправкой проверьте текст фильтров."));
    section("device");
    row("model", Build.MANUFACTURER + " " + Build.MODEL, false);
    row("android", Build.VERSION.RELEASE, false);
    row("sdk", Build.VERSION.SDK_INT, false);
    row("abi", Build.SUPPORTED_ABIS[0], false);
    section("app");
    row("tiktok", version, false);
    row("fotok", build, false);
    field("region", "UA");
  }

  private void section(String key) {
    output.append("\n\n").append(key).append(':');
  }

  private void row(String name, Object value, boolean changed) {
    output.append("\n  ").append(name).append(": ");
    if (value instanceof String) {
      output.append(quote((String) value));
    } else {
      output.append(value);
    }
    if (changed) {
      output.append("  # changed");
    }
  }

  private void toggle(String key, boolean fallback) {
    Object stored = settings.get("fotok." + key);
    if (stored == null && key.equals("ads")) {
      stored = settings.get("fotok.hide_ads");
    }
    boolean enabled = stored instanceof Boolean ? (Boolean) stored : fallback;
    row(key, enabled, enabled != fallback);
  }

  private String string(String key, String fallback) {
    Object value = settings.get("fotok." + key);
    return value instanceof String ? (String) value : fallback;
  }

  private int number(String key, int fallback) {
    Object value = settings.get("fotok." + key);
    return value instanceof Integer ? (int) value : fallback;
  }

  private void integer(String key, int fallback) {
    int value = number(key, fallback);
    row(key, value, value != fallback);
  }

  private void choice(String key, String... options) {
    int index = number(key, 0);
    String value = index >= 0 && index < options.length ? options[index] : "?";
    row(key, value, index != 0);
  }

  // Only explicitly named preference fields may contribute text to the clipboard.
  private void field(String key, String fallback) {
    String value = string(key, fallback);
    row(key, value, !value.equals(fallback));
  }

  // JSON double-quoted scalars are also YAML strings. Escape YAML line separators explicitly.
  private static String quote(String value) {
    if (value.length() > TEXT_LIMIT) {
      int end = Character.isHighSurrogate(value.charAt(TEXT_LIMIT - 1)) ? TEXT_LIMIT - 1 : TEXT_LIMIT;
      value = value.substring(0, end) + "…";
    }
    return JSONObject.quote(value)
        .replace("\u0085", "\\u0085")
        .replace("\u2028", "\\u2028")
        .replace("\u2029", "\\u2029");
  }

  private void general() {
    section("general");
    toggle("enabled", true);
    field("ui.language", "auto");
    toggle("links.open_external_directly", true);
    toggle("links.clean_share", false);
    toggle("display.system_brightness", true);
  }

  private void experiments() {
    section("experiments");
    toggle("quick.new_profile", true);
    toggle("quick.profile_banner", true);
    toggle("quick.new_theme", true);
    toggle("quick.camera2", true);
    toggle("quick.upload_quality", false);
    toggle("quick.default_booleans", true);
    Map<String, Boolean> flags = new TreeMap<>();
    for (Map.Entry<String, ?> entry : settings.entrySet()) {
      String key = entry.getKey();
      if (key != null && key.startsWith(AB_PREFIX) && Boolean.TRUE.equals(entry.getValue())) {
        String name = key.substring(AB_PREFIX.length());
        if (FLAG.matcher(name).matches()) {
          flags.put(name, true);
        }
      }
    }
    appendFlags("ab_flags", flags);
    customFlags();
  }

  private void customFlags() {
    String input = string("ab.custom.boolean", "");
    if (input.isEmpty()) {
      return;
    }
    // Match FoTokAbOverrides.customBooleanValue, including duplicate keys and comments.
    Properties properties = new Properties();
    try {
      properties.load(new StringReader(input));
    } catch (IOException | IllegalArgumentException invalid) {
      row("custom_flags", "invalid", true);
      return;
    }
    Map<String, Boolean> flags = new TreeMap<>();
    for (String name : properties.stringPropertyNames()) {
      String value = properties.getProperty(name).trim();
      if (FLAG.matcher(name).matches()
          && ("true".equalsIgnoreCase(value) || "false".equalsIgnoreCase(value))) {
        flags.put(name, Boolean.valueOf(value));
      }
    }
    appendFlags("custom_flags", flags);
  }

  private void appendFlags(String title, Map<String, Boolean> flags) {
    output.append("\n  ").append(title).append(':');
    if (flags.isEmpty()) {
      output.append(" {}");
    }
    int shown = 0;
    for (Map.Entry<String, Boolean> entry : flags.entrySet()) {
      if (shown++ >= MAX_FLAGS) {
        output.append("\n    # truncated");
        break;
      }
      output.append("\n    ").append(quote(entry.getKey())).append(": ").append(entry.getValue());
    }
  }

  private void feed() {
    section("feed");
    toggle("ads", true);
    toggle("tiktok_you", false);
    toggle("search.hide_popular_queries", false);
    toggle("ai_button", false);
    toggle("photo", false);
    toggle("video", false);
    toggle("stream", false);
    toggle("quick.auto_translate", true);
    toggle("quick.fyp_auto_scroll", true);
    toggle("quick.video_3x_speed", true);
    toggle("playback.hold_slide_2x_lock", true);
    toggle("quick.background_play", true);
    toggle("playback.clear_display_lock", false);
    toggle("feed.show_date", true);
    choice("feed.date_format", "dd.MM.yyyy", "dd.MM.yyyy HH:mm", "relative");
    Object speed = settings.get("fotok.playback.remembered_speed");
    if (speed instanceof Float) {
      row("playback.speed", speed, (float) speed != 1f);
    }
    toggle("hide_count.views", false);
    toggle("hide_count.likes", false);
    toggle("hide_count.comments", false);
    toggle("hide_count.replies", false);
    toggle("hide_count.reposts", false);
    toggle("hide_count.saves", false);
  }

  private void comments() {
    section("comments");
    toggle("comment_filter.enabled", false);
    integer("comment_filter.min_words", 3);
    integer("comment_filter.max_chars", 0);
    integer("comment_filter.min_likes", 0);
    integer("comment_filter.min_replies", 0);
    field("comment_filter.blocked_words", "");
    field("comment_filter.blocked_nicknames", "");
    toggle("comment_photo", false);
    toggle("comment_sticker", false);
    choice("comment_time.mode", "TikTok", "largest", "two_parts", "all_parts",
        "date", "custom");
    field("comment_time.template", "{d} {h} {m} {s}");
    toggle("comment_time.previous_year_date", true);
    toggle("autostreak", false);
    field("autostreak.sticker_id", "44538806787");
    toggle("composer.hide_sticker_suggestions", false);
    toggle("messages.inline_time", false);
    toggle("quick.voice_comments", true);
    toggle("messages.show_all_bubbles", true);
  }

  private void privacy() {
    section("privacy");
    toggle("privacy.hide_activity_status", false);
    toggle("privacy.hide_read_receipts", false);
    toggle("privacy.hide_typing", false);
    toggle("privacy.hide_story_views", false);
    toggle("privacy.hide_profile_views", false);
    toggle("deleted.enabled", false);
    integer("deleted.retention_days", 30);
    toggle("deleted.cache_stickers", true);
    toggle("deleted.cache_voice", true);
  }

  private void appearance() {
    section("appearance");
    field("icon.pack", "default");
    field("font_source", "default");
    toggle("appearance.wallpaper_colors", false);
    field("appearance.wallpaper_style", "system");
    int color = number("accent.color", 0);
    row("accent.color", color == 0 ? "default" : String.format(Locale.ROOT, "#%08X", color),
        color != 0);
    field("accent.scope", "likes");
    toggle("accent.likes", true);
    toggle("accent.inbox", false);
    toggle("accent.follow", false);
  }

  private void downloads() {
    section("downloads");
    toggle("download.ask_quality", false);
    toggle("watermark.remove", true);
    field("sticker.static_format", "png");
    String animated = string("sticker.animated_format", string("sticker.download_format", "gif"));
    row("sticker.animated_format", animated, !"gif".equals(animated));
    configured("download.media_folder");
    configured("download.sticker_folder");
  }

  private void notifications() {
    section("notifications");
    toggle("notifications.hide_video_likes", false);
    toggle("notifications.hide_repost_likes", false);
    toggle("notifications.hide_comment_likes", false);
    toggle("notifications.hide_followers", false);
    toggle("notifications.hide_mentions", false);
    toggle("notifications.hide_repost_replies", false);
    toggle("notifications.hide_replies", false);
    toggle("notifications.hide_comments", false);
    toggle("notifications.hide_posts", false);
    toggle("notifications.hide_profile_views", false);
    toggle("notifications.hide_other", false);
    toggle("notifications.hide_all_activity", false);
  }

  private void configured(String key) {
    if (!string(key, "").isEmpty()) {
      row(key, "custom", true);
    }
  }

  private void diagnostics() {
    Map<String, ?> updates = context.getSharedPreferences("fotok_updates", Context.MODE_PRIVATE).getAll();
    boolean beta = "beta".equals(updates.get("channel"));
    Object mode = updates.get("mode");
    String updateMode = "notify";
    if ("auto".equals(mode) || "manual".equals(mode)) {
      updateMode = (String) mode;
    }
    section("ota");
    row("channel", beta ? "beta" : "stable", beta);
    row("mode", updateMode, !"notify".equals(updateMode));
    boolean unmetered = !Boolean.FALSE.equals(updates.get("unmetered"));
    row("unmetered", unmetered, !unmetered);

    section("diagnostics");
    toggle("rss.enabled", false);
    configured("rss.urls");
    toggle("http_log.enabled", false);
    toggle("json_menu.enabled", true);
    toggle("view_inspector", false);
    if (settings.containsKey("fotok.fake_streak.days")) {
      integer("fake_streak.days", 360);
      integer("fake_streak.level", 360);
      integer("fake_streak.delay", 10000);
      toggle("fake_streak.direct", true);
      toggle("fake_streak.preload", false);
      toggle("fake_streak.open", true);
      toggle("fake_streak.fake_level", true);
      toggle("fake_streak.effect_font", false);
    }
  }
}
