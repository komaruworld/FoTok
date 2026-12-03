package dev.fotok.bridge;

import android.content.Context;
import android.os.Looper;
import com.ss.android.ugc.aweme.IAccountService;
import com.ss.android.ugc.aweme.IAccountUserService;
import com.ss.android.ugc.aweme.framework.services.ServiceManager;
import org.json.JSONObject;

/** Runs on Android with synthetic account data; never accesses an installed app's session. */
public final class SessionExportRuntimeTest {
  private static final String UID = "1234567890123456789";
  private static final String TOKEN = "fixture-token=\"quoted\"\nline\\end";

  public static class TokenManager {
    public static TokenManager LLLFF = new TokenManager();
    public Token LLJJJ = new Token();
  }

  public static final class Token {
    public String LIZ = TOKEN;
    public String LIZIZ = "fixture-signature";
    public String LIZJ = UID;
  }

  public static final class Account implements IAccountService {
    public final User user = new User();

    @Override
    public IAccountUserService userService() {
      return user;
    }
  }

  public static final class User implements IAccountUserService {
    public boolean loggedIn = true;
    public String uid = UID;
    public boolean switchDuringExport;
    public boolean refreshDuringExport;

    @Override
    public boolean isLogin() {
      return loggedIn;
    }

    @Override
    public String getCurUserId() {
      return uid;
    }

    public String getNickName() {
      if (switchDuringExport) {
        uid = "different-account";
      }
      if (refreshDuringExport) {
        TokenManager.LLLFF.LLJJJ.LIZ = "refreshed-token";
      }
      return "Тест \"JSON\"";
    }
  }

  private static void check(boolean condition, String label) {
    if (!condition) {
      throw new AssertionError(label);
    }
  }

  private static Account reset() {
    Account account = new Account();
    ServiceManager.account = account;
    TokenManager.LLLFF = new TokenManager();
    return account;
  }

  private static void expectUnavailable(Context context) throws Exception {
    try {
      FoTokSessionExport.snapshot(context);
      throw new AssertionError("Expected session export to fail");
    } catch (IllegalStateException expected) {
      // Reject stale, missing, or changing sessions before clipboard access.
    }
  }

  public static void main(String[] args) throws Exception {
    if (Looper.getMainLooper() == null) {
      Looper.prepareMainLooper();
    }
    Class<?> activityThread = Class.forName("android.app.ActivityThread");
    Object thread = activityThread.getMethod("systemMain").invoke(null);
    Context context = (Context) activityThread.getMethod("getSystemContext").invoke(thread);

    reset();
    JSONObject payload = new JSONObject(FoTokSessionExport.snapshot(context).toString(2));
    check(TOKEN.equals(payload.getJSONObject("session").getString("x-tt-token")), "Token escaping");
    check(UID.equals(payload.getJSONObject("account").getString("uid")), "64-bit UID stays a string");
    check(payload.getJSONObject("account").isNull("sec_uid"), "Unavailable fields are JSON null");
    check(payload.getJSONObject("device").isNull("device_id"), "No fabricated device identifiers");
    check(payload.getJSONObject("session").has("cookies_available"), "Cookie availability is explicit");
    check(payload.getJSONObject("app").getString("package_name").equals("android"), "Live package metadata");
    check(payload.getLong("exported_at_ms") > 0, "Export timestamp");

    reset().user.loggedIn = false;
    expectUnavailable(context);
    reset().user.uid = "0";
    expectUnavailable(context);
    reset();
    TokenManager.LLLFF = null;
    expectUnavailable(context);
    reset();
    TokenManager.LLLFF.LLJJJ = null;
    expectUnavailable(context);
    reset();
    TokenManager.LLLFF.LLJJJ.LIZ = "";
    expectUnavailable(context);
    reset();
    TokenManager.LLLFF.LLJJJ.LIZJ = "another-account";
    expectUnavailable(context);
    reset().user.switchDuringExport = true;
    expectUnavailable(context);
    reset().user.refreshDuringExport = true;
    expectUnavailable(context);

    System.out.println("PASS: JSON roundtrip, optional fields, logged-out, missing token, stale account, account switch, token refresh");
    System.exit(0);
  }
}
