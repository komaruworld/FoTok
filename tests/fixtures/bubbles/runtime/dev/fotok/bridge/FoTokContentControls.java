package dev.fotok.bridge;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

public final class FoTokContentControls {
  public static final Map<String, Boolean> values = new HashMap<>();

  public static Context context() {
    return new ContextWrapper(null) {
      @Override
      public SharedPreferences getSharedPreferences(String name, int mode) {
        return (SharedPreferences)
            Proxy.newProxyInstance(
                SharedPreferences.class.getClassLoader(),
                new Class[] {SharedPreferences.class},
                (p, m, a) -> values.getOrDefault((String) a[0], (Boolean) a[1]));
      }
    };
  }
}
