package dev.fotok.bridge;

import com.ss.android.ugc.aweme.models.MessageBubbleStyle;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public final class BubblesRuntimeTest {
  static void check(boolean ok, String message) {
    if (!ok) {
      throw new AssertionError(message);
    }
  }

  public static void main(String[] args) throws Exception {
    Class<?> bridge = Class.forName("dev.fotok.bridge.FoTokBubbles");
    Method enabled = bridge.getMethod("isEnabled"),
        ids = bridge.getMethod("resourceIds", Map.class);
    check((Boolean) enabled.invoke(null), "missing preference must be enabled");
    FoTokContentControls.values.put("fotok.messages.show_all_bubbles", false);
    check(!(Boolean) enabled.invoke(null), "explicit false must be preserved");
    FoTokContentControls.values.put("fotok.messages.show_all_bubbles", true);
    check((Boolean) enabled.invoke(null), "toggle must apply without restart");
    FoTokContentControls.values.put("fotok.enabled", false);
    check(!(Boolean) enabled.invoke(null), "global disable must win");
    FoTokContentControls.values.clear();
    Map<String, MessageBubbleStyle> catalog = new LinkedHashMap<>();
    catalog.put("bubble_style_expired", new MessageBubbleStyle("expired"));
    catalog.put("hidden", new MessageBubbleStyle("hidden"));
    catalog.put("duplicate", new MessageBubbleStyle("hidden"));
    catalog.put("invalid", new MessageBubbleStyle(""));
    catalog.put("null-id", new MessageBubbleStyle(null));
    catalog.put("null-value", null);
    Object result = ids.invoke(null, catalog);
    check(
        result.equals(Arrays.asList("expired", "hidden")),
        "all real IDs must survive without cache keys or duplicates: " + result);
    check(catalog.size() == 6, "catalog must not be mutated");
    check(((List<?>) ids.invoke(null, Collections.emptyMap())).isEmpty(), "empty catalogue");
    check(bridge.getMethod("title").invoke(null).equals("Все баблы"), "title bridge");
    Class<?> helperClass =
        Class.forName("com.ss.android.ugc.aweme.resources.ChatCustomizeResourceHelper");
    Object helper = helperClass.getConstructor().newInstance();
    java.util.concurrent.ConcurrentHashMap<String, MessageBubbleStyle> loaded =
        new java.util.concurrent.ConcurrentHashMap<>();
    loaded.put("expired", new MessageBubbleStyle("expired"));
    loaded.put("hidden", new MessageBubbleStyle("hidden"));
    helperClass.getField("bubbleStyles").set(helper, loaded);
    helperClass.getField("categories").set(helper, Collections.emptyMap());
    helperClass.getField("settableBubbleStyleResourceIds").set(helper, Collections.emptySet());
    Method pick = helperClass.getMethod("getCategories"),
        lookup = helperClass.getMethod("getCategoryFromId", String.class),
        selectable = helperClass.getMethod("isBubbleStyleSettable", String.class);
    List<?> categories = (List<?>) pick.invoke(helper);
    check(categories.size() == 1, "stock picker must receive all-bubbles category");
    Object category = categories.get(0);
    check(
        category
            .getClass()
            .getField("LIZJ")
            .get(category)
            .equals(Arrays.asList("expired", "hidden")),
        "stock category must include expired and hidden styles");
    check(lookup.invoke(helper, "settable") != null, "stock category lookup must work");
    check(
        (Boolean) selectable.invoke(helper, "expired"),
        "expired style must be selectable and must not reset");
    check(
        !(Boolean) selectable.invoke(helper, "unknown"), "unknown IDs must retain stock behavior");
    FoTokContentControls.values.put("fotok.messages.show_all_bubbles", false);
    check(
        !(Boolean) selectable.invoke(helper, "expired"),
        "disabled feature must restore stock availability");
    check(
        lookup.invoke(helper, "settable") == null,
        "disabled feature must restore stock category lookup");
    FoTokContentControls.values.clear();
    System.out.println(
        "PASS: Android runtime: patched stock picker receives expired/hidden styles; selection, no"
            + " reset, unknown IDs, OFF fallback");
    System.out.println(
        "PASS: Android runtime: default ON, saved OFF, toggle ON, master OFF, hidden/expired IDs,"
            + " deduplication, null IDs, immutable source, empty catalogue, title");
  }
}
