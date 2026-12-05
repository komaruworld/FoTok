package dev.fotok.bridge;

import android.app.Activity;
import android.app.Application;
import android.app.WallpaperColors;
import android.app.WallpaperManager;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.loader.ResourcesLoader;
import android.content.res.loader.ResourcesProvider;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.Window;
import android.view.WindowInsetsController;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Applies the current theme to both newly inflated and already open activities. */
public final class FoTokWallpaperTheme implements Application.ActivityLifecycleCallbacks,
    SharedPreferences.OnSharedPreferenceChangeListener, WallpaperManager.OnColorsChangedListener,
    Handler.Callback, ComponentCallbacks {
  private static final String ENABLED = "fotok.enabled";
  private static final String WALLPAPER = "fotok.appearance.wallpaper_colors";
  private static FoTokWallpaperTheme instance;

  private final Application application;
  private final SharedPreferences preferences;
  private final Set<Activity> activities = Collections.newSetFromMap(new WeakHashMap<>());
  private final Set<Resources> installed = Collections.newSetFromMap(new WeakHashMap<>());
  private final ResourcesLoader loader = new ResourcesLoader();
  private final ExecutorService worker = Executors.newSingleThreadExecutor();
  private final Handler main = new Handler(Looper.getMainLooper(), this);
  private FoTokPaletteStyles pending;
  private boolean observingWallpaper;
  private boolean enabled;

  private FoTokWallpaperTheme(Application application) {
    this.application = application;
    preferences = application.getSharedPreferences("fotok", Context.MODE_PRIVATE);
  }

  public static void register(Context context) {
    if (instance != null || !(context.getApplicationContext() instanceof Application)) {
      return;
    }
    Application application = (Application) context.getApplicationContext();
    instance = new FoTokWallpaperTheme(application);
    application.registerActivityLifecycleCallbacks(instance);
    application.registerComponentCallbacks(instance);
    instance.preferences.registerOnSharedPreferenceChangeListener(instance);
    instance.update();
  }

  private void apply(Resources resources) {
    if (!installed.contains(resources)) {
      resources.addLoaders(loader);
      installed.add(resources);
    }
  }

  private void update() {
    boolean requested = preferences.getBoolean(ENABLED, true)
        && preferences.getBoolean(WALLPAPER, false);
    observeWallpaper(requested);
    if (requested) {
      prepare(null);
    } else {
      if (pending != null) {
        pending.cancelled = true;
        pending = null;
      }
      if (enabled) {
        for (Resources resources : new ArrayList<>(installed)) {
          resources.removeLoaders(loader);
        }
        installed.clear();
        loader.clearProviders();
        publish(null);
      }
    }
  }

  private void observeWallpaper(boolean observe) {
    if (observingWallpaper == observe) {
      return;
    }
    WallpaperManager manager = application.getSystemService(WallpaperManager.class);
    if (manager == null) {
      return;
    }
    try {
      if (observe) {
        manager.addOnColorsChangedListener(this, main);
      } else {
        manager.removeOnColorsChangedListener(this);
      }
      observingWallpaper = observe;
    } catch (RuntimeException unavailable) {
      Log.d("FoTokWallpaper", "Wallpaper color events are unavailable", unavailable);
    }
  }

  private void prepare(Integer seed) {
    if (pending != null) {
      pending.cancelled = true;
    }
    int accent = application.getColor(android.R.color.system_accent1_500);
    pending = new FoTokPaletteStyles(application, main, FoTokPaletteStyleClick.selected(application),
        accent, seed);
    worker.execute(pending);
  }

  @Override public boolean handleMessage(Message message) {
    FoTokPaletteStyles next = (FoTokPaletteStyles) message.obj;
    boolean latest = next == pending;
    if (latest) {
      pending = null;
    }
    if (next.provider == null) {
      return true;
    }
    if (!latest || next.sameColors(FoTokPaletteStyles.current)) {
      next.provider.close();
      return true;
    }
    try {
      // Attach first so failure leaves every window on the previous provider.
      apply(application.getResources());
      for (Activity activity : activities) {
        apply(activity.getResources());
      }
      loader.setProviders(Collections.singletonList(next.provider));
    } catch (RuntimeException error) {
      next.provider.close();
      Log.e("FoTokWallpaper", "Cannot install the requested palette", error);
      return true;
    }
    publish(next);
    return true;
  }

  private void publish(FoTokPaletteStyles next) {
    FoTokPaletteStyles previous = FoTokPaletteStyles.current;
    enabled = next != null;
    FoTokDynamicColors.resources = enabled ? application.getResources() : null;
    FoTokPaletteStyles.current = next;
    if (previous != null) {
      previous.provider.close();
    }
    for (Activity activity : new ArrayList<>(activities)) {
      if (!activity.isFinishing() && !activity.isDestroyed()) {
        activity.recreate();
      }
    }
  }

  @Override public void onColorsChanged(WallpaperColors colors, int which) {
    if ((enabled || pending != null) && (which & WallpaperManager.FLAG_SYSTEM) != 0) {
      prepare(colors == null ? null : colors.getPrimaryColor().toArgb());
    }
  }

  @Override public void onConfigurationChanged(Configuration configuration) {
    if (enabled || pending != null) {
      prepare(null);
    }
  }

  @Override public void onLowMemory() {}

  @Override public void onSharedPreferenceChanged(SharedPreferences prefs, String key) {
    if (key == null || WALLPAPER.equals(key) || ENABLED.equals(key)
        || FoTokPaletteStyleClick.KEY.equals(key)) {
      update();
    }
  }

  @Override public void onActivityPreCreated(Activity activity, Bundle state) {
    activities.add(activity);
    if (enabled) {
      apply(activity.getResources());
    }
  }

  @Override public void onActivityDestroyed(Activity activity) { activities.remove(activity); }
  @Override public void onActivityCreated(Activity activity, Bundle state) {}
  @Override public void onActivityStarted(Activity activity) {}
  @Override public void onActivityResumed(Activity activity) {}

  @Override
  @SuppressWarnings("deprecation") // Explicit bar colors are needed before edge-to-edge.
  public void onActivityPostResumed(Activity activity) {
    if (!enabled) {
      return;
    }
    String name = activity.getClass().getName();
    if (!name.equals("com.ss.android.ugc.aweme.setting.ui.SettingContainerActivity")
        && !name.equals("com.ss.android.ugc.aweme.account.security.SecurityCheckUpActivity")) {
      return;
    }
    Window window = activity.getWindow();
    WindowInsetsController controller = window.getInsetsController();
    int themeColor = FoTokDynamicColors.pageColor(activity);
    boolean lightTheme = Color.alpha(themeColor) == 255
        ? Color.luminance(themeColor) > 0.179f
        : controller != null && (controller.getSystemBarsAppearance()
            & WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS) != 0;
    int pageColor = FoTokDynamicColors.wallpaperPageColor(lightTheme);
    // Transparent system bars on newer Android versions show the window background.
    window.setBackgroundDrawable(new ColorDrawable(pageColor));
    if (Build.VERSION.SDK_INT < 35) {
      window.setStatusBarColor(pageColor);
      window.setNavigationBarColor(pageColor);
    }

    if (controller != null) {
      int lightBars = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
          | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
      controller.setSystemBarsAppearance(Color.luminance(pageColor) > 0.179f ? lightBars : 0,
          lightBars);
    }
  }

  @Override public void onActivityPaused(Activity activity) {}
  @Override public void onActivityStopped(Activity activity) {}
  @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) {}
}
