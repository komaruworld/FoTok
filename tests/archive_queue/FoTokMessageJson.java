package dev.fotok.bridge;

final class FoTokMessageJson {
  static int copies;
  static Object media;

  static Object archiveMedia(Object source) {
    return media;
  }

  static Object copyForArchive(Object source) {
    copies++;
    return source.toString();
  }
}
