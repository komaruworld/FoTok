package dev.fotok.bridge;

import android.content.Context;

public final class FoTokLanguage {
  public static Context context() {
    return FoTokContentControls.context();
  }

  public static String text(Context c, String s) {
    return s;
  }
}
