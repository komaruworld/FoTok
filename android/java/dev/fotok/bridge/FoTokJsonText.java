package dev.fotok.bridge;

import org.json.JSONException;
import org.json.JSONObject;

public final class FoTokJsonText {
  private FoTokJsonText() {}

  public static String pretty(JSONObject value) throws JSONException {
    return value.toString(2).replace("\\/", "/");
  }
}
