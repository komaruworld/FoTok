package dev.fotok.bridge;

import com.ss.android.ugc.aweme.feed.model.Aweme;
import com.ss.android.ugc.aweme.feed.model.AwemeExtKt;
import com.ss.android.ugc.aweme.profile.model.User;
import com.ss.android.ugc.aweme.share.base.model.BaseSharePackage;
import com.ss.android.ugc.aweme.share.improve.pkg.AwemeSharePackage;
import com.ss.android.ugc.aweme.share.improve.pkg.UserSharePackage;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.regex.Pattern;

/** Builds public TikTok links before the share sheet requests a shortened URL. */
public final class FoTokShareLinks {
  private static final String ORIGIN = "https://www.tiktok.com";
  private static final Pattern USERNAME = Pattern.compile("[\\p{L}\\p{M}\\p{N}._]+");
  private static final Pattern ID = Pattern.compile("[0-9]+");
  private static final Pattern PUBLIC_PATH =
      Pattern.compile(
          "/(?:@[^/]+(?:/(?:video|photo|story|playlist)/[^/]+|/live)?"
              + "|(?:tag|music|sticker|effect|playlist|place|location|live/event)/[^/]+"
              + "|share/(?:video|photo|user|music|challenge|live)/[^/]+|search)/?");
  private static final Pattern DESTINATION_PARAM =
      Pattern.compile(
          "comment_id|reply_comment_id|referenced_comment_id|photo_id|photo_index|img_index"
              + "|slide|t|lang|q|search_query|story_uid");

  private FoTokShareLinks() {}

  /** A null result delegates to the original share flow, including its error handling. */
  public static String direct(String url, BaseSharePackage item) {
    if (!FoTokContentControls.isEnabled("fotok.links.clean_share")) {
      return null;
    }
    URI uri = parseTikTokUrl(url);
    if (uri == null && url != null && !url.isEmpty()) {
      return null;
    }
    String path = uri == null ? "" : uri.getRawPath();
    String target = isPublicUrl(uri) && PUBLIC_PATH.matcher(path).matches() ? path : null;
    // Keep an explicit destination. Some photo posts carry a legacy /video/ URL.
    if (target == null || path.startsWith("/share/") || path.contains("/video/")) {
      String modelPath = modelPath(item);
      if (modelPath != null) {
        target = modelPath;
      }
    }
    return target == null ? null : ORIGIN + target + destinationSuffix(uri, target);
  }

  private static String modelPath(BaseSharePackage item) {
    if (item instanceof AwemeSharePackage) {
      Aweme post = ((AwemeSharePackage) item).aweme;
      if (post != null && post.getAuthor() != null && validId(post.getAid())) {
        String profile = profilePath(post.getAuthor());
        if (profile != null) {
          return profile + (AwemeExtKt.isPhotoMode(post) ? "/photo/" : "/video/") + post.getAid();
        }
      }
    } else if (item instanceof UserSharePackage) {
      return profilePath(((UserSharePackage) item).user);
    }
    if (item == null || item.extras == null) {
      return null;
    }
    if ("challenge".equals(item.itemType)) {
      String tag = item.extras.getString("challenge_name");
      if (tag != null && !tag.isEmpty()) {
        return "/tag/" + android.net.Uri.encode(tag);
      }
    } else if ("music".equals(item.itemType) && validId(item.identifier)) {
      String name = item.extras.getString("music_name");
      if (name != null && !name.isEmpty()) {
        return "/music/" + android.net.Uri.encode(name.replace(' ', '-')) + "-" + item.identifier;
      }
    }
    return null;
  }

  /** The share sheet may append attribution a second time after choosing the URL. */
  public static String finish(String url) {
    String direct = direct(url, null);
    return direct == null ? url : direct;
  }

  public static String profile(User user) {
    if (!FoTokContentControls.isEnabled("fotok.links.clean_share")) {
      return null;
    }
    String path = profilePath(user);
    return path == null ? null : ORIGIN + path;
  }

  private static String profilePath(User user) {
    String username = user == null ? null : user.getUniqueId();
    return username != null && USERNAME.matcher(username).matches() ? "/@" + username : null;
  }

  private static boolean validId(String value) {
    return value != null && ID.matcher(value).matches();
  }

  private static URI parseTikTokUrl(String value) {
    if (value == null) {
      return null;
    }
    try {
      URI uri = new URI(value);
      if (!"https".equalsIgnoreCase(uri.getScheme()) && !"http".equalsIgnoreCase(uri.getScheme())) {
        return null;
      }
      if (uri.getRawUserInfo() != null || uri.getPort() != -1) {
        return null;
      }
      if (isPublicUrl(uri)
          || "vm.tiktok.com".equalsIgnoreCase(uri.getHost())
          || "vt.tiktok.com".equalsIgnoreCase(uri.getHost())) {
        return uri;
      }
    } catch (URISyntaxException ignored) {
      // Some share packages have only model data.
    }
    return null;
  }

  private static boolean isPublicUrl(URI uri) {
    if (uri == null) {
      return false;
    }
    String host = uri.getHost();
    return "www.tiktok.com".equalsIgnoreCase(host)
        || "tiktok.com".equalsIgnoreCase(host)
        || "m.tiktok.com".equalsIgnoreCase(host);
  }

  private static String destinationSuffix(URI uri, String path) {
    if (uri == null) {
      return "";
    }
    StringBuilder suffix = new StringBuilder();
    String query = uri.getRawQuery();
    if (query != null) {
      for (String parameter : query.split("&")) {
        int equals = parameter.indexOf('=');
        String key = equals < 0 ? parameter : parameter.substring(0, equals);
        if (DESTINATION_PARAM.matcher(key).matches()
            || (path.startsWith("/share/user/") && key.equals("sec_uid"))) {
          suffix.append(suffix.length() == 0 ? '?' : '&').append(parameter);
        }
      }
    }
    if (uri.getRawFragment() != null) {
      suffix.append('#').append(uri.getRawFragment());
    }
    return suffix.toString();
  }
}
