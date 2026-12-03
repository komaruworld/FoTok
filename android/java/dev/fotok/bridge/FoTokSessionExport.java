package dev.fotok.bridge;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.os.PersistableBundle;
import android.webkit.CookieManager;
import android.widget.Toast;
import java.lang.reflect.Method;
import java.net.URI;
import java.util.LinkedHashSet;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/** Copies a fresh snapshot of the signed-in account after the user's confirmation. */
public final class FoTokSessionExport implements DialogInterface.OnClickListener {
  private static final String ACCOUNT_SERVICE = "com.ss.android.ugc.aweme.IAccountService";
  private static final String USER_SERVICE = "com.ss.android.ugc.aweme.IAccountUserService";
  private static final String DEVICE_MANAGER = "com.ss.android.deviceregister.DeviceRegisterManager";
  private static final String NETWORK_UTILS = "com.ss.android.common.util.NetworkUtils";

  private final Context context;

  public FoTokSessionExport(Context context) {
    this.context = context;
  }

  @Override
  public void onClick(DialogInterface dialog, int which) {
    if (which != DialogInterface.BUTTON_POSITIVE) {
      return;
    }
    try {
      String json = FoTokJsonText.pretty(snapshot(context));
      ClipboardManager clipboard =
          (ClipboardManager) context.getSystemService(Context.CLIPBOARD_SERVICE);
      if (clipboard == null) {
        showMessage("Не удалось скопировать JSON");
        return;
      }
      ClipData clip = ClipData.newPlainText("FoTok session JSON", json);
      if (Build.VERSION.SDK_INT >= 24) {
        PersistableBundle extras = new PersistableBundle();
        extras.putBoolean("android.content.extra.IS_SENSITIVE", true);
        clip.getDescription().setExtras(extras);
      }
      clipboard.setPrimaryClip(clip);
      if (Build.VERSION.SDK_INT < 33) {
        showMessage("JSON скопирован");
      }
    } catch (IllegalStateException error) {
      showMessage("Сессия недоступна. Войдите в аккаунт и повторите попытку.");
    } catch (Exception | LinkageError error) {
      // Exceptions from account providers can contain credentials; do not log them.
      showMessage("Не удалось скопировать JSON");
    }
  }

  static JSONObject snapshot(Context context) throws Exception {
    Object userService = currentUserService();
    String uid = currentUid(userService);
    Object token = currentToken();
    String tokenValue = field(token, "LIZ");
    if (uid == null || tokenValue == null || !uid.equals(field(token, "LIZJ"))) {
      throw new IllegalStateException();
    }

    JSONObject account = new JSONObject();
    account.put("uid", uid);
    putNullable(account, "sec_uid", optionalCall(userService, "getCurSecUserId"));
    putNullable(account, "nickname", optionalCall(userService, "getNickName"));
    Object user = optionalCall(userService, "getCurUser");
    putNullable(account, "unique_id", optionalCall(user, "getUniqueId"));

    JSONObject session = new JSONObject();
    session.put("x-tt-token", tokenValue);
    putNullable(session, "ts_sign", field(token, "LIZIZ"));
    JSONArray cookies = new JSONArray();
    boolean cookiesAvailable = true;
    try {
      cookies = cookies();
    } catch (Exception | LinkageError unavailable) {
      cookiesAvailable = false;
    }
    session.put("cookies", cookies);
    session.put("cookies_available", cookiesAvailable);

    JSONObject device = new JSONObject();
    putNullable(device, "device_id", optionalStaticCall(DEVICE_MANAGER, "getDeviceId"));
    putNullable(device, "install_id", optionalStaticCall(DEVICE_MANAGER, "getInstallId"));
    putNullable(device, "client_udid", optionalStaticCall(DEVICE_MANAGER, "getClientUDID"));
    putNullable(device, "open_udid", optionalStaticCall(DEVICE_MANAGER, "getOpenUdId"));
    putNullable(device, "model", Build.MODEL);
    putNullable(device, "manufacturer", Build.MANUFACTURER);
    putNullable(device, "android_version", Build.VERSION.RELEASE);
    device.put("sdk_int", Build.VERSION.SDK_INT);

    PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
    JSONObject app = new JSONObject();
    app.put("package_name", context.getPackageName());
    putNullable(app, "version_name", packageInfo.versionName);
    app.put(
        "version_code",
        Build.VERSION.SDK_INT >= 28 ? packageInfo.getLongVersionCode() : packageInfo.versionCode);
    putNullable(app, "aid", optionalStaticCall(DEVICE_MANAGER, "getAppId"));
    putNullable(app, "user_agent", optionalStaticCall(NETWORK_UTILS, "getUserAgent"));

    // Account switching and token refresh must never produce a mixed snapshot.
    Object latestToken = currentToken();
    if (!uid.equals(currentUid(currentUserService()))
        || !uid.equals(field(latestToken, "LIZJ"))
        || !tokenValue.equals(field(latestToken, "LIZ"))) {
      throw new IllegalStateException();
    }
    JSONObject result = new JSONObject();
    result.put("schema_version", 1);
    result.put("exported_at_ms", System.currentTimeMillis());
    result.put("account", account);
    result.put("session", session);
    result.put("device", device);
    result.put("app", app);
    return result;
  }

  private static Object currentUserService() throws Exception {
    Class<?> managerType =
        Class.forName("com.ss.android.ugc.aweme.framework.services.ServiceManager");
    Object manager = managerType.getMethod("get").invoke(null);
    Class<?> accountType = Class.forName(ACCOUNT_SERVICE);
    Object account = managerType.getMethod("getService", Class.class).invoke(manager, accountType);
    Class<?> userType = Class.forName(USER_SERVICE);
    // The factory name is obfuscated, but its public return type is stable across builds.
    for (Method method : accountType.getMethods()) {
      if (method.getParameterTypes().length == 0
          && userType.isAssignableFrom(method.getReturnType())) {
        return method.invoke(account);
      }
    }
    throw new NoSuchMethodException("Account user service");
  }

  private static String currentUid(Object userService) throws Exception {
    Class<?> userType = Class.forName(USER_SERVICE);
    if (!Boolean.TRUE.equals(userType.getMethod("isLogin").invoke(userService))) {
      return null;
    }
    String uid = string(userType.getMethod("getCurUserId").invoke(userService));
    return "0".equals(uid) ? null : uid;
  }

  private static Object currentToken() throws Exception {
    // 47.1.3 template name; the bridge renderer maps it through the version profile.
    Class<?> managerType = Class.forName("X.0742");
    Object manager = managerType.getField("LLLFF").get(null);
    return manager == null ? null : managerType.getField("LLJJJ").get(manager);
  }

  private static JSONArray cookies() throws Exception {
    Set<String> origins = new LinkedHashSet<>();
    String host = string(optionalStaticCall(NETWORK_UTILS, "getShareCookieHost"));
    if (host != null) {
      if (host.startsWith(".")) {
        host = host.substring(1);
      }
      URI uri = new URI(host.contains("://") ? host : "https://" + host);
      if (uri.getHost() != null) {
        origins.add("https://" + uri.getHost() + "/");
      }
    }
    origins.add("https://www.tiktok.com/");
    JSONArray result = new JSONArray();
    CookieManager manager = CookieManager.getInstance();
    for (String origin : origins) {
      String header = string(manager.getCookie(origin));
      if (header != null) {
        JSONObject entry = new JSONObject();
        entry.put("url", origin);
        entry.put("cookie_header", header);
        result.put(entry);
      }
    }
    return result;
  }

  private static String field(Object target, String name) throws Exception {
    return target == null ? null : string(target.getClass().getField(name).get(target));
  }

  private static Object optionalCall(Object target, String name) {
    if (target == null) {
      return null;
    }
    try {
      return target.getClass().getMethod(name).invoke(target);
    } catch (Exception | LinkageError ignored) {
      return null;
    }
  }

  private static Object optionalStaticCall(String className, String name) {
    try {
      return Class.forName(className).getMethod(name).invoke(null);
    } catch (Exception | LinkageError ignored) {
      return null;
    }
  }

  private static String string(Object value) {
    return value instanceof String && !((String) value).isEmpty() ? (String) value : null;
  }

  private static void putNullable(JSONObject object, String key, Object value) throws Exception {
    object.put(key, value == null || "".equals(value) ? JSONObject.NULL : value);
  }

  private void showMessage(String message) {
    Toast.makeText(context, FoTokLanguage.text(context, message), Toast.LENGTH_SHORT).show();
  }
}
