package dev.fotok.bridge;

import android.app.Application;
import android.app.WallpaperColors;
import android.app.WallpaperManager;
import android.content.res.Resources;
import android.content.res.loader.ResourcesProvider;
import android.os.Handler;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/** One prepared palette shared by native styles, FoTok views and Compose. */
public final class FoTokPaletteStyles implements Runnable {
  private static final int FIRST_TONE = android.R.color.system_neutral1_0;
  public static volatile FoTokPaletteStyles current;

  private final Application application;
  private final Handler main;
  final String style;
  final int systemAccent;
  final Integer wallpaperSeed;
  volatile boolean cancelled;
  ResourcesProvider provider;
  private int[] colors;
  private int[] systemTones;

  FoTokPaletteStyles(Application application, Handler main, String style, int systemAccent,
      Integer wallpaperSeed) {
    this.application = application;
    this.main = main;
    this.style = style;
    this.systemAccent = systemAccent;
    this.wallpaperSeed = wallpaperSeed;
  }

  private static native int[] nativeColors(int seed, String style);

  public static int read(Resources resources, int resourceId) {
    FoTokPaletteStyles palette = current;
    int index = resourceId - FIRST_TONE;
    if (palette != null && palette.colors != null && index >= 0 && index < palette.colors.length) {
      return palette.colors[index];
    }
    return resources.getColor(resourceId, null);
  }

  /** Feed indicator fills share space with white glyphs and small white counts on video. */
  public static int indicatorColor(Resources resources, boolean dark) {
    FoTokPaletteStyles palette = current;
    boolean muted = palette != null
        && ("neutral".equals(palette.style) || "tonal_spot".equals(palette.style));
    int tone = dark && !muted ? android.R.color.system_accent1_200
        : android.R.color.system_accent1_600;
    return read(resources, tone);
  }

  boolean sameColors(FoTokPaletteStyles other) {
    return other != null && style.equals(other.style) && Arrays.equals(colors, other.colors)
        && Arrays.equals(systemTones, other.systemTones);
  }

  private int seed() {
    if (wallpaperSeed != null) {
      return wallpaperSeed;
    }
    try {
      WallpaperManager manager = application.getSystemService(WallpaperManager.class);
      WallpaperColors wallpaper = manager == null ? null
          : manager.getWallpaperColors(WallpaperManager.FLAG_SYSTEM);
      if (wallpaper != null) {
        return wallpaper.getPrimaryColor().toArgb();
      }
    } catch (RuntimeException unavailable) {
      Log.d("FoTokWallpaper", "Using the system accent as the palette source", unavailable);
    }
    return systemAccent;
  }

  @Override public void run() {
    if (cancelled) {
      return;
    }
    try {
      if ("system".equals(style)) {
        systemTones = new int[65];
        for (int i = 0; i < systemTones.length; i++) {
          systemTones[i] = application.getColor(FIRST_TONE + i);
        }
      } else {
        colors = nativeColors(seed(), style);
        if (colors == null || colors.length != 65) {
          throw new IOException("Missing tonal palette for " + style);
        }
      }
      if (!cancelled) {
        provider = prepareProvider();
      }
    } catch (IOException | RuntimeException | UnsatisfiedLinkError error) {
      Log.e("FoTokWallpaper", "Cannot prepare " + style, error);
    }
    main.obtainMessage(0, this).sendToTarget();
  }

  private ResourcesProvider prepareProvider() throws IOException {
    File file = File.createTempFile("fotok-colors", ".arsc", application.getCacheDir());
    try {
      try (InputStream input = application.getAssets().open("fotok-wallpaper.arsc");
          FileOutputStream output = new FileOutputStream(file)) {
        FoTokPaletteTable.write(input, output, colors);
      }
      // Android duplicates the descriptor, so the temporary file can be unlinked.
      try (ParcelFileDescriptor descriptor =
          ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)) {
        return ResourcesProvider.loadFromTable(descriptor, null);
      }
    } finally {
      file.delete();
    }
  }
}
