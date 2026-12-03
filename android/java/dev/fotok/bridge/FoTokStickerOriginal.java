package dev.fotok.bridge;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URI;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Resolves photo-comment stickers through TikTok's authenticated network stack. */
public final class FoTokStickerOriginal {
  private static final int PHOTO_COMMENT = 15;
  private static final int MAX_BINDINGS = 192;
  private static final long MAX_AGE_MS = 5 * 60 * 1000;
  // Snapshots: sticker ID, type, comment ID, post ID, width, height, captured time.
  private static final LinkedHashMap<String, String[]> BINDINGS =
      new LinkedHashMap<String, String[]>();

  private FoTokStickerOriginal() {}

  /** Called after a stock response getter, on the same thread, without network IO. */
  public static void remember(List<?> items) {
    remember(items, 0, new int[] {MAX_BINDINGS});
  }

  private static void remember(List<?> items, int depth, int[] remaining) {
    if (items == null || depth > 1) {
      return;
    }
    try {
      for (Object item : items) {
        if (remaining[0]-- <= 0) {
          break;
        }
        Object base = field(item, "stickerBase");
        if (base == null) {
          Object children = field(item, "stickers");
          if (children instanceof List<?>) {
            remember((List<?>) children, depth + 1, remaining);
          }
          continue;
        }
        Object photo = field(item, "photoCommentStickerItem");
        Object image = field(base, "image");
        String[] snapshot = {
          id(field(base, "id")), string(field(base, "stickerType")),
          id(field(photo, "commentId")), id(field(photo, "videoId")),
          dimension(field(image, "width")), dimension(field(image, "height")),
          String.valueOf(System.currentTimeMillis())
        };
        rememberImage(image, snapshot);
        rememberImage(field(base, "thumbnail"), snapshot);
      }
    } catch (Exception ignored) {
      // Changed host models must not break TikTok's normal sticker list.
    }
  }

  /** Retains the ID/type before legacy comment menus discard the sticker object. */
  public static void rememberLegacy(Object sticker, List<String> urls) {
    try {
      String[] snapshot = {
        id(field(sticker, "id")),
        string(field(sticker, "stickerType")),
        "",
        "",
        "0",
        "0",
        String.valueOf(System.currentTimeMillis())
      };
      if (snapshot[0].isEmpty()) {
        return;
      }
      synchronized (BINDINGS) {
        for (String url : urls) {
          bind(url, snapshot);
        }
      }
    } catch (Exception ignored) {
      // The regular download remains available.
    }
  }

  private static void rememberImage(Object image, String[] snapshot) throws Exception {
    if (image == null || snapshot[0].isEmpty()) {
      return;
    }
    Object urls = field(image, "urlList");
    if (urls instanceof List<?>) {
      synchronized (BINDINGS) {
        for (Object url : (List<?>) urls) {
          bind(string(url), snapshot);
        }
      }
    }
  }

  private static void bind(String url, String[] snapshot) {
    String key = urlKey(url);
    if (key.isEmpty()) {
      return;
    }
    // Keep an unambiguous exact media path. Never match different CDN assets
    // by a filename substring, and never remember a global "last sticker".
    String[] previous = BINDINGS.get(key);
    if (previous != null
        && !previous[0].equals(snapshot[0])
        && System.currentTimeMillis() - Long.parseLong(previous[6]) <= MAX_AGE_MS) {
      // Shared CDN images do not establish which source comment was used.
      BINDINGS.put(key, new String[] {"", "", "", "", "0", "0", snapshot[6]});
      return;
    }
    if (previous != null
        && previous[0].equals(snapshot[0])
        && !previous[2].isEmpty()
        && snapshot[2].isEmpty()
        && System.currentTimeMillis() - Long.parseLong(previous[6]) <= MAX_AGE_MS) {
      return;
    }
    BINDINGS.remove(key);
    BINDINGS.put(key, snapshot.clone());
    while (BINDINGS.size() > MAX_BINDINGS) {
      BINDINGS.remove(BINDINGS.keySet().iterator().next());
    }
  }

  /** Captures metadata when Download is tapped, before the next sheet can bind. */
  static String[] snapshot(List<String> urls) {
    if (urls == null) {
      return null;
    }
    synchronized (BINDINGS) {
      String[] match = null;
      for (String url : urls) {
        String[] value = BINDINGS.get(urlKey(url));
        if (value == null || System.currentTimeMillis() - Long.parseLong(value[6]) > MAX_AGE_MS) {
          continue;
        }
        if (value[0].isEmpty()) {
          return null;
        }
        if (match != null && !match[0].equals(value[0])) {
          return null;
        }
        match = value;
      }
      return match == null ? null : match.clone();
    }
  }

  static List<String> resolve(String[] snapshot) throws Exception {
    if (snapshot == null || !String.valueOf(PHOTO_COMMENT).equals(snapshot[1])) {
      return Collections.emptyList();
    }
    String comment = snapshot[2];
    String post = snapshot[3];
    if (comment.isEmpty() || post.isEmpty()) {
      JSONObject parameter = new JSONObject();
      parameter.put("sticker_id", Long.parseLong(snapshot[0]));
      parameter.put("sticker_type", PHOTO_COMMENT);
      JSONObject body = new JSONObject();
      body.put("params", new JSONArray().put(parameter));
      body.put("in_house_tenor", true);
      JSONObject result = request("/tiktok/v2/im/sticker/stickers", body);
      String[] reference = reference(result, snapshot[0]);
      if (reference == null) {
        return Collections.emptyList();
      }
      comment = reference[0];
      post = reference[1];
    }
    String path =
        "/aweme/v2/comment/list/?aweme_id="
            + post
            + "&insert_ids="
            + comment
            + "&cursor=0&count=5&scenario=0&enter_from=video_detail";
    return originalUrls(request(path, null), comment, post);
  }

  static String[] reference(JSONObject response, String stickerId) {
    if (response.optInt("status_code", -1) != 0) {
      return null;
    }
    JSONArray stickers = response.optJSONArray("stickers");
    if (stickers == null) {
      return null;
    }
    for (int i = 0; i < stickers.length(); i++) {
      JSONObject item = stickers.optJSONObject(i);
      JSONObject base = item == null ? null : item.optJSONObject("base");
      if (base == null
          || !stickerId.equals(base.optString("id"))
          || base.optInt("sticker_type", -1) != PHOTO_COMMENT) {
        continue;
      }
      JSONObject photo = item.optJSONObject("photo_comment_sticker");
      if (photo != null) {
        String comment = id(photo.opt("comment_id"));
        String post = id(photo.opt("video_id"));
        if (!comment.isEmpty() && !post.isEmpty()) {
          return new String[] {comment, post};
        }
      }
    }
    return null;
  }

  static List<String> originalUrls(JSONObject response, String commentId, String postId) {
    List<String> result = new ArrayList<String>();
    if (response.optInt("status_code", -1) != 0) {
      return result;
    }
    JSONArray comments = response.optJSONArray("comments");
    if (comments == null) {
      return result;
    }
    for (int i = 0; i < comments.length(); i++) {
      JSONObject comment = comments.optJSONObject(i);
      if (comment == null
          || !commentId.equals(comment.optString("cid"))
          || !postId.equals(comment.optString("aweme_id"))) {
        continue;
      }
      JSONArray images = comment.optJSONArray("image_list");
      // The sticker metadata has no image index. Multiple photos are ambiguous.
      if (images == null || images.length() != 1) {
        return result;
      }
      JSONObject image = images.optJSONObject(0);
      JSONObject origin = image == null ? null : image.optJSONObject("origin_url");
      JSONArray urls = origin == null ? null : origin.optJSONArray("url_list");
      if (urls != null) {
        for (int j = 0; j < urls.length() && result.size() < 4; j++) {
          String url = urls.optString(j);
          if (!urlKey(url).isEmpty() && !result.contains(url)) {
            result.add(url);
          }
        }
      }
      return result;
    }
    return result;
  }

  static String urlKey(String value) {
    try {
      URI uri = new URI(value);
      String host = uri.getHost();
      if (!"https".equalsIgnoreCase(uri.getScheme())
          || host == null
          || uri.getRawUserInfo() != null
          || (uri.getPort() != -1 && uri.getPort() != 443)) {
        return "";
      }
      host = host.toLowerCase(java.util.Locale.US);
      for (String domain :
          new String[] {
            "tiktokcdn.com", "tiktokcdn-eu.com", "tiktokcdn-us.com", "tiktokv.eu", "tiktokv.com"
          }) {
        if (host.equals(domain) || host.endsWith("." + domain)) {
          return host + uri.getRawPath();
        }
      }
    } catch (Exception ignored) {
      // Unknown hosts and malformed URLs use the normal sticker fallback.
    }
    return "";
  }

  private static String id(Object value) {
    String result = string(value);
    if (!result.matches("[1-9][0-9]{0,18}")) {
      return "";
    }
    try {
      return Long.parseLong(result) > 0 ? result : "";
    } catch (NumberFormatException ignored) {
      return "";
    }
  }

  private static String string(Object value) {
    return value == null ? "" : String.valueOf(value);
  }

  private static String dimension(Object value) {
    return value instanceof Number && ((Number) value).intValue() > 0
        ? String.valueOf(((Number) value).intValue())
        : "0";
  }

  private static Object field(Object target, String name) throws Exception {
    if (target == null) {
      return null;
    }
    try {
      return target.getClass().getField(name).get(target);
    } catch (NoSuchFieldException ignored) {
      return null;
    }
  }

  private static Object invoke(Object target, String name, Class<?>[] types, Object... args)
      throws Exception {
    Method method = target.getClass().getMethod(name, types);
    method.setAccessible(true);
    return method.invoke(target, args);
  }

  private static JSONObject request(String path, JSONObject body) throws Exception {
    Class<?> apiClass = Class.forName("com.ss.android.ugc.aweme.net.CommonApi");
    Class<?> factoryClass = Class.forName("com.bytedance.ies.ugc.aweme.network.RetrofitFactory");
    Object factory = factoryClass.getConstructor().newInstance();
    String base =
        (String) Class.forName("com.ss.android.ugc.aweme.app.api.Api").getField("LIZ").get(null);
    if (urlKey(base + "/").isEmpty()) {
      throw new IllegalStateException("Unsupported TikTok API host");
    }
    Object builder = invoke(factory, "createBuilder", new Class<?>[] {String.class}, base);
    Object retrofit = invoke(builder, "build", new Class<?>[0]);
    Object api = invoke(retrofit, "create", new Class<?>[] {Class.class}, apiClass);
    Object call;
    if (body == null) {
      call = apiClass.getMethod("doGet", String.class).invoke(api, path);
    } else {
      Class<?> output = Class.forName("com.bytedance.retrofit2.mime.TypedOutput");
      Object bytes =
          Class.forName("com.bytedance.retrofit2.mime.TypedByteArray")
              .getConstructor(String.class, byte[].class, String[].class)
              .newInstance(
                  "application/json; charset=UTF-8",
                  body.toString().getBytes("UTF-8"),
                  new String[0]);
      call =
          apiClass
              .getMethod("postBody", String.class, output, List.class)
              .invoke(api, path, bytes, Collections.emptyList());
    }
    Object response = invoke(call, "execute", new Class<?>[0]);
    // SsResponse's generic body is its only public Object field in both builds.
    Object payload = null;
    for (Field field : response.getClass().getFields()) {
      if (!Modifier.isStatic(field.getModifiers()) && field.getType() == Object.class) {
        payload = field.get(response);
        break;
      }
    }
    if (!(payload instanceof String) || ((String) payload).length() > 2 * 1024 * 1024) {
      throw new IllegalStateException("Missing TikTok response body");
    }
    return new JSONObject((String) payload);
  }
}
