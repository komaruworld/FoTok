package dev.fotok.bridge;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

/** Keeps the original FoTok preferences private during the 48.4.2 migration. */
public final class FoTokSettingsSnapshot {
  private FoTokSettingsSnapshot() {}

  public static synchronized void save(String dataDir, File destination) throws IOException {
    File snapshot = new File(destination, "fotok-before-48.4.2.xml");
    if (snapshot.exists()) {
      return;
    }
    // SharedPreferences restores the backup when a previous write was interrupted.
    File source = new File(dataDir, "shared_prefs/fotok.xml.bak");
    if (!source.isFile()) {
      source = new File(dataDir, "shared_prefs/fotok.xml");
    }
    long length = source.length();
    if (length == 0) {
      return;
    }
    File temp = File.createTempFile("fotok-settings-", ".tmp", destination);
    try {
      try (FileInputStream input = new FileInputStream(source);
          FileOutputStream output = new FileOutputStream(temp)) {
        byte[] buffer = new byte[8192];
        int size;
        while ((size = input.read(buffer)) != -1) {
          output.write(buffer, 0, size);
        }
        output.getFD().sync();
      }
      if (temp.length() != length || !temp.renameTo(snapshot)) {
        throw new IOException("Could not save FoTok preferences");
      }
    } finally {
      temp.delete();
    }
  }
}
