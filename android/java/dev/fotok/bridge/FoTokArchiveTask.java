package dev.fotok.bridge;

import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Executor;

/** Coalesces repeat binds before the archive worker serializes a message. */
final class FoTokArchiveTask implements Runnable {
  private static final int MAX_PENDING = 128;
  private static final int RECALL_RESERVE = 16;
  private static final int MAX_RECENT = 256;
  private static final long RECHECK_NS = 5_000_000_000L;
  private static final LinkedHashMap<String, FoTokArchiveTask> RECENT = new LinkedHashMap<>();
  private static int pending;

  private final String key;
  private final String account;
  private final long version;
  private final int state;
  private final WeakReference<String> text;
  private final long queuedAt;
  private Object copy;

  private FoTokArchiveTask(
      String key, String account, long version, int state, String content, long queuedAt, Object copy) {
    this.key = key;
    this.account = account;
    this.version = version;
    this.state = state;
    this.text = new WeakReference<>(content);
    this.queuedAt = queuedAt;
    this.copy = copy;
  }

  static void submit(
      Executor executor, String account, Object source, String conversation, String uuid,
      long id, long version, int type, boolean recalled, boolean deleted, String content,
      Object binary, List<?> attachments) {
    if (conversation == null || conversation.isEmpty()
        || (id <= 0 && (uuid == null || uuid.isEmpty()))) {
      return;
    }
    String key = account + '\u0001' + conversation + '\u0001' + (id > 0 ? "s" + id : "c" + uuid);
    int state = 31 * type + (recalled ? 2 : 0) + (deleted ? 1 : 0);
    state = 31 * state + System.identityHashCode(binary);
    state = 31 * state + System.identityHashCode(FoTokMessageJson.archiveMedia(source));
    if (attachments != null) {
      for (Object attachment : attachments) {
        state = 31 * state + System.identityHashCode(attachment);
      }
    }
    long now = System.nanoTime();
    synchronized (RECENT) {
      FoTokArchiveTask previous = RECENT.get(key);
      if (previous != null && previous.version == version && previous.state == state
          && Objects.equals(previous.text.get(), content)
          && (previous.copy != null || now - previous.queuedAt < RECHECK_NS)) {
        return;
      }
      // Never block a scrolling thread on a full queue. Leave the key eligible for retry.
      boolean recall = recalled || deleted || type == 0xc365;
      if (pending >= MAX_PENDING + (recall ? RECALL_RESERVE : 0)) {
        if (recall) {
          FoTokDeletedMessages.markRecalled(source);
        }
        return;
      }
      Object copy = FoTokMessageJson.copyForArchive(source);
      if (copy == null) {
        return;
      }
      FoTokArchiveTask task = new FoTokArchiveTask(key, account, version, state, content, now, copy);
      if (previous == null && RECENT.size() >= MAX_RECENT) {
        RECENT.remove(RECENT.keySet().iterator().next());
      }
      RECENT.put(key, task);
      pending++;
      try {
        executor.execute(task);
      } catch (RuntimeException rejected) {
        pending--;
        RECENT.remove(key);
        throw rejected;
      }
    }
  }

  static void clear() {
    synchronized (RECENT) {
      RECENT.clear();
    }
  }

  @Override
  public void run() {
    boolean completed = false;
    try {
      FoTokDeletedMessages.processOnWorker(copy, account);
      completed = true;
    } catch (Throwable ignored) {
      // The next bind will retry a failed capture.
    } finally {
      synchronized (RECENT) {
        pending--;
        copy = null;
        if (!completed && RECENT.get(key) == this) {
          RECENT.remove(key);
        }
      }
    }
  }
}
