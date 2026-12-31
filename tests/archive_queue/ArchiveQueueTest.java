package dev.fotok.bridge;

import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Queue;

public final class ArchiveQueueTest {
  private static final Queue<Runnable> tasks = new ArrayDeque<>();

  public static void main(String[] args) {
    repeatedBinds();
    changedMessages();
    lateMedia();
    workerFailure();
    fullQueue();
  }

  private static void lateMedia() {
    FoTokArchiveTask.clear();
    submit("one", 1, "media", 1, false);
    FoTokMessageJson.media = new Object();
    submit("one", 1, "media", 1, false);
    submit("one", 1, "media", 1, false);
    assert tasks.size() == 2;
    drain();
    FoTokMessageJson.media = null;
  }

  private static void submit(String account, long id, CharSequence text, long version, boolean recall) {
    FoTokArchiveTask.submit(
        tasks::add, account, text, "chat", null, id, version, 1, recall, false, text.toString(),
        null, null);
  }

  private static void drain() {
    while (!tasks.isEmpty()) {
      tasks.remove().run();
    }
  }

  private static void repeatedBinds() {
    StringBuilder original = new StringBuilder("A");
    submit("one", 1, original, 1, false);
    original.append(" edited");
    submit("one", 2, "B", 1, false);
    submit("one", 1, "A", 1, false);
    assert FoTokMessageJson.copies == 2;
    assert FoTokDeletedMessages.saved.isEmpty();
    drain();
    assert FoTokDeletedMessages.saved.equals(Arrays.asList("one/A", "one/B"));
    submit("one", 1, "A", 1, false);
    assert tasks.isEmpty();
    FoTokArchiveTask.clear();
    submit("one", 1, "A", 1, false);
    assert tasks.size() == 1;
    drain();
  }

  private static void changedMessages() {
    FoTokArchiveTask.clear();
    FoTokDeletedMessages.saved.clear();
    submit("one", 1, "A", 1, false);
    submit("two", 1, "A", 1, false);
    submit("two", 1, "edited", 1, false);
    submit("two", 1, "edited", 2, false);
    submit("two", 1, "edited", 2, true);
    submit("one", 3, "Aa", 1, false);
    submit("one", 3, "BB", 1, false);
    drain();
    assert FoTokDeletedMessages.saved.equals(
        Arrays.asList("one/A", "two/A", "two/edited", "two/edited", "two/edited",
            "one/Aa", "one/BB"));
  }

  private static void workerFailure() {
    FoTokArchiveTask.clear();
    FoTokDeletedMessages.fail = true;
    submit("one", 1, "retry", 1, false);
    drain();
    FoTokDeletedMessages.fail = false;
    submit("one", 1, "retry", 1, false);
    assert tasks.size() == 1;
    drain();
  }

  private static void fullQueue() {
    FoTokArchiveTask.clear();
    for (int id = 1; id <= 128; id++) {
      submit("one", id, "pending", 1, false);
    }
    assert tasks.size() == 128;
    int copies = FoTokMessageJson.copies;
    submit("one", 129, "overflow", 1, false);
    assert FoTokDeletedMessages.recalled == null;
    assert FoTokMessageJson.copies == copies;
    assert tasks.size() == 128;
    submit("one", 130, "recall", 1, true);
    assert FoTokDeletedMessages.recalled == null;
    assert tasks.size() == 129;
    drain();
    assert FoTokDeletedMessages.saved.contains("one/recall");
    submit("one", 129, "overflow", 1, false);
    assert tasks.size() == 1;
    drain();
    assert FoTokDeletedMessages.saved.contains("one/overflow");
  }
}
