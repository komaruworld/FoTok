package dev.fotok.bridge;

import java.util.ArrayList;
import java.util.List;

final class FoTokDeletedMessages {
  static final List<String> saved = new ArrayList<>();
  static Object recalled;
  static boolean fail;

  static void processOnWorker(Object message, String account) {
    if (fail) {
      throw new IllegalStateException();
    }
    saved.add(account + "/" + message);
  }

  static void markRecalled(Object message) {
    recalled = message;
  }
}
