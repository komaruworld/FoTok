package dev.fotok.bridge;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.content.res.ColorStateList;
import android.graphics.drawable.InsetDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.text.format.Formatter;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.concurrent.Future;

/** Displays update preferences and asks Android to install a verified APK. */
public final class FoTokUpdatesActivity extends Activity {
  private static WeakReference<FoTokUpdatesActivity> foreground = new WeakReference<>(null);
  private LinearLayout content;
  private LinearLayout result;
  private boolean dark;
  private FoTokOtaClient.Update update;
  private Future<?> work;
  private int generation;
  private boolean canOfferInstall = true;

  @Override
  protected void onCreate(Bundle state) {
    super.onCreate(state);
    setTitle(t("Обновления FoTok"));
    dark = FoTokUi.isDarkMode(this);
    Window window = getWindow();
    window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
    int background = FoTokUi.getBgColor(dark);
    window.setStatusBarColor(background);
    window.setNavigationBarColor(background);
    View decor = window.getDecorView();
    int flags = View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
    decor.setSystemUiVisibility((decor.getSystemUiVisibility() & ~flags) | (dark ? 0 : flags));
    LinearLayout page = column();
    page.setBackgroundColor(background);
    LinearLayout toolbar = (LinearLayout) FoTokUi.toolbar(this, dark);
    LinearLayout toolbarRow = (LinearLayout) toolbar.getChildAt(0);
    toolbarRow.getChildAt(0).setContentDescription(t("Назад"));
    ((TextView) toolbarRow.getChildAt(1)).setText(getTitle());
    page.addView(toolbar);
    ScrollView scroll = new ScrollView(this);
    scroll.setFillViewport(true);
    content = column();
    int padding = FoTokUi.dp(this, 16);
    content.setPadding(padding, padding, padding, padding);
    scroll.addView(content);
    page.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
    setContentView(page);
    FoTokUpdates.start(this);
    buildScreen();
    check();
  }

  @Override
  protected void onResume() {
    super.onResume();
    foreground = new WeakReference<>(this);
  }

  @Override
  protected void onPause() {
    if (foreground.get() == this) {
      foreground.clear();
    }
    super.onPause();
  }

  @Override
  protected void onDestroy() {
    cancelWork();
    super.onDestroy();
  }

  @Override
  protected void onNewIntent(Intent intent) {
    super.onNewIntent(intent);
    check();
  }

  static boolean presentConfirmation() {
    FoTokUpdatesActivity activity = foreground.get();
    return activity != null && activity.canOfferInstall && FoTokUpdates.confirmInstall(activity);
  }

  static void finishedInstalling(int status) {
    FoTokUpdatesActivity activity = foreground.get();
    if (activity != null) {
      String message;
      if (status == PackageInstaller.STATUS_SUCCESS) {
        message = "Обновление установлено";
      } else if (status == PackageInstaller.STATUS_FAILURE_ABORTED) {
        message = "Установка отменена";
      } else {
        message = "Android не смог установить APK";
      }
      activity.render(message);
    }
  }

  private String t(String source) {
    return FoTokUpdates.text(this, source);
  }

  private LinearLayout column() {
    LinearLayout view = new LinearLayout(this);
    view.setOrientation(LinearLayout.VERTICAL);
    return view;
  }

  private LinearLayout card(LinearLayout parent) {
    LinearLayout view = column();
    FoTokUi.styleCard(this, view, dark);
    parent.addView(view);
    return view;
  }

  private void separate(LinearLayout parent) {
    if (parent.getChildCount() != 0) {
      parent.addView(FoTokUi.divider(this, dark));
    }
  }

  private void label(LinearLayout parent, String text, int size, boolean primary) {
    int color = primary ? FoTokUi.getTextPrimaryColor(dark) : FoTokUi.getTextSecondaryColor(dark);
    TextView view = FoTokUi.text(this, text, size, color, primary ? 1 : 0);
    int inset = FoTokUi.dp(this, 16);
    int vertical = FoTokUi.dp(this, 10);
    view.setPadding(inset, vertical, inset, vertical);
    parent.addView(view);
  }

  private void action(LinearLayout parent, String source, Runnable invoke) {
    action(parent, source, null, invoke);
  }

  private void action(LinearLayout parent, String source, String subtitle, Runnable invoke) {
    separate(parent);
    parent.addView(FoTokUi.actionRow(this, t(source), subtitle, view -> invoke.run(), dark));
  }

  private int accent() {
    int custom = FoTokAccent.resolveInterface(this);
    return custom == 0 ? FoTokUi.getAccentColor(dark) : custom;
  }

  private void showUnmetered(LinearLayout parent) {
    separate(parent);
    LinearLayout row = new LinearLayout(this);
    row.setGravity(Gravity.CENTER_VERTICAL);
    FoTokUi.styleInteractiveRow(this, row);
    int inset = FoTokUi.dp(this, 16);
    int vertical = FoTokUi.dp(this, 12);
    row.setPadding(inset, vertical, inset, vertical);
    TextView title = FoTokUi.text(this, t("Только по безлимитной сети"), 16,
        FoTokUi.getTextPrimaryColor(dark), 1);
    row.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
    Switch unmetered = new Switch(this);
    unmetered.setContentDescription(title.getText());
    row.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
    unmetered.setThumbTintList(new ColorStateList(
        new int[][] {{android.R.attr.state_checked}, {}},
        new int[] {accent(), FoTokUi.getTextSecondaryColor(dark)}));
    unmetered.setChecked(FoTokUpdates.unmeteredOnly(this));
    unmetered.setOnCheckedChangeListener((button, checked) -> {
      FoTokUpdates.preferences(this).edit().putBoolean("unmetered", checked).apply();
      FoTokUpdates.changePreferences(this);
    });
    row.setOnClickListener(view -> unmetered.toggle());
    row.addView(unmetered);
    parent.addView(row);
  }

  private void buildScreen() {
    content.removeAllViews();
    String channel = FoTokUpdates.channel(this);
    String mode = FoTokUpdates.mode(this);
    LinearLayout settings = card(content);
    action(settings, "Канал обновлений", t(FoTokUpdates.BETA.equals(channel) ? "Beta" : "Релиз"), () -> choose(
        "Канал обновлений", "channel", new String[]{"Релиз", "Beta"},
        new String[]{FoTokUpdates.STABLE, FoTokUpdates.BETA}, channel));
    action(settings, "Действие при новой версии", t(modeTitle(mode)), () -> choose("Действие при новой версии", "mode",
        new String[]{"Уведомлять", "Обновлять автоматически", "Проверять вручную"},
        new String[]{FoTokUpdates.NOTIFY, FoTokUpdates.AUTO, FoTokUpdates.MANUAL}, mode));
    if (FoTokUpdates.AUTO.equals(mode)) {
      showUnmetered(settings);
      label(settings,
          t("FoTok скачает небольшое обновление и установит его в фоне, если Android позволит."),
          13, false);
    }
    if (Build.VERSION.SDK_INT >= 33 && !FoTokUpdates.MANUAL.equals(mode)
        && !FoTokUpdates.mayNotify(this)) {
      action(settings, "Включить уведомления", () -> {
        if (checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
            == android.content.pm.PackageManager.PERMISSION_GRANTED) {
          startActivity(new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
              .putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName()));
        } else {
          requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 100);
        }
      });
    }
    action(settings, "Проверить сейчас", this::check);
    FoTokUi.addGap(this, content, 16);
    result = card(content);
    render(null);
  }

  @Override
  public void onRequestPermissionsResult(int code, String[] permissions, int[] grants) {
    super.onRequestPermissionsResult(code, permissions, grants);
    if (code == 100) {
      buildScreen();
    }
  }

  private String modeTitle(String mode) {
    if (FoTokUpdates.AUTO.equals(mode)) {
      return "Обновлять автоматически";
    }
    return FoTokUpdates.MANUAL.equals(mode) ? "Проверять вручную" : "Уведомлять";
  }

  private void choose(String title, String key, String[] names, String[] values, String current) {
    int selected = 0;
    for (int i = 0; i < names.length; i++) {
      names[i] = t(names[i]);
      if (current.equals(values[i])) {
        selected = i;
      }
    }
    showDialog(dialogBuilder().setTitle(t(title)).setSingleChoiceItems(names, selected,
        (dialog, index) -> {
          dialog.dismiss();
          if (!current.equals(values[index])) {
            FoTokUpdates.preferences(this).edit().putString(key, values[index]).apply();
            FoTokUpdates.changePreferences(this);
            buildScreen();
            check();
          }
        }).setNegativeButton(t("Отмена"), null));
  }

  private AlertDialog.Builder dialogBuilder() {
    return new AlertDialog.Builder(this, dark
        ? android.R.style.Theme_Material_Dialog_Alert
        : android.R.style.Theme_Material_Light_Dialog_Alert);
  }

  private void showDialog(AlertDialog.Builder builder) {
    AlertDialog dialog = builder.create();
    dialog.show();
    int inset = FoTokUi.dp(this, 12);
    dialog.getWindow().setBackgroundDrawable(
        new InsetDrawable(FoTokUi.cardBackground(this, dark), inset));
    int color = accent();
    dialog.getButton(AlertDialog.BUTTON_NEGATIVE).setTextColor(color);
    if (dialog.getButton(AlertDialog.BUTTON_POSITIVE) != null) {
      dialog.getButton(AlertDialog.BUTTON_POSITIVE).setTextColor(color);
    }
  }

  private void busy(String source, boolean cancelable) {
    result.removeAllViews();
    label(result, t(source), 16, true);
    ProgressBar progress = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
    progress.setIndeterminate(true);
    progress.setIndeterminateTintList(ColorStateList.valueOf(accent()));
    LinearLayout.LayoutParams progressLayout = new LinearLayout.LayoutParams(-1, -2);
    int inset = FoTokUi.dp(this, 16);
    progressLayout.setMargins(inset, 0, inset, inset);
    result.addView(progress, progressLayout);
    if (cancelable) {
      action(result, "Отмена", () -> {
        cancelWork();
        render("Загрузка отменена");
      });
    }
  }

  private void cancelWork() {
    generation++;
    if (work != null) {
      work.cancel(true);
      work = null;
    }
  }

  private void check() {
    if (FoTokUpdates.installPending(this)) {
      canOfferInstall = true;
      render("Ожидаем ответ Android");
      if (FoTokUpdates.confirmationPending(this)) {
        action(result, "Откройте установщик Android", () -> {
          if (!FoTokUpdates.confirmInstall(this)) {
            check();
          }
        });
      }
      return;
    }
    cancelWork();
    update = null;
    if (!FoTokOtaClient.isConfigured()) {
      render("Канал обновлений пока недоступен");
      return;
    }
    busy("Проверяем обновления…", false);
    String channel = FoTokUpdates.channel(this);
    int current = generation;
    work = FoTokUpdates.run(() -> {
      try {
        FoTokOtaClient.Update available = FoTokOtaClient.check(this, channel,
            () -> Thread.currentThread().isInterrupted());
        complete(current, () -> {
          update = available;
          render(available == null ? "Обновлений нет" : null);
        });
      } catch (Exception error) {
        complete(current, () -> render("Не удалось проверить обновления"));
      }
    });
  }

  private void complete(int current, Runnable task) {
    FoTokUpdates.deliver(() -> {
      if (generation == current && !isFinishing() && !isDestroyed()) {
        work = null;
        task.run();
      }
    });
  }

  private void render(String status) {
    result.removeAllViews();
    if (status != null) {
      label(result, t(status), 16, true);
    }
    if (update == null) {
      return;
    }
    label(result, "FoTok " + update.version, 18, true);
    if (!update.notes.isEmpty()) {
      label(result, update.notes, 14, false);
    }
    FoTokOtaClient.Update current = update;
    if (FoTokUpdates.skipped(this, current)) {
      label(result, t("Версия пропущена"), 13, false);
      action(result, "Вернуть обновление", () -> {
        FoTokUpdates.unskip(this, current);
        render(null);
      });
      return;
    }
    File apk = FoTokUpdates.readyApk(this, current);
    if (apk != null) {
      action(result, "Установить", () -> install(current, apk));
    } else {
      String size = Formatter.formatFileSize(this, current.downloadBytes);
      String method = current.usesFullDownload ? t("Полный APK") : t("Дельта");
      label(result, method + " · " + size, 13, false);
      action(result, "Скачать", () -> {
        if (current.usesFullDownload) {
          confirmFull(current);
        } else {
          download(current, false);
        }
      });
    }
    action(result, "Пропустить версию", () -> {
      FoTokUpdates.skip(this, current.channel, current.id);
      render(null);
    });
  }

  private void confirmFull(FoTokOtaClient.Update release) {
    showDialog(dialogBuilder().setTitle(t("Скачать полный APK?"))
        .setMessage(Formatter.formatFileSize(this, release.fullDownloadBytes))
        .setPositiveButton(t("Скачать"), (dialog, which) -> download(release, true))
        .setNegativeButton(t("Отмена"), null));
  }

  private void download(FoTokOtaClient.Update current, boolean allowFull) {
    cancelWork();
    busy("Скачиваем и проверяем APK…", true);
    int token = generation;
    work = FoTokUpdates.run(() -> {
      try {
        FoTokOtaClient.Cancellation cancellation = () -> Thread.currentThread().isInterrupted();
        File apk = allowFull ? FoTokOtaClient.downloadFull(this, current, cancellation)
            : FoTokOtaClient.download(this, current, false, cancellation);
        if (!Thread.currentThread().isInterrupted()) {
          FoTokUpdates.saveReady(this, current, apk);
          complete(token, () -> render("Обновление готово"));
        } else {
          apk.delete();
        }
      } catch (Exception error) {
        complete(token, () -> {
          render("Не удалось скачать или проверить APK");
          if (!allowFull && !current.usesFullDownload) {
            action(result, "Скачать полный APK", () -> confirmFull(current));
          }
        });
      }
    });
  }

  private void install(FoTokOtaClient.Update current, File apk) {
    if (FoTokUpdates.installPending(this)) {
      FoTokUpdates.confirmInstall(this);
      return;
    }
    if (Build.VERSION.SDK_INT >= 26 && !getPackageManager().canRequestPackageInstalls()) {
      startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
          Uri.parse("package:" + getPackageName())));
      render("Разрешите установку обновлений в настройках Android");
      return;
    }
    cancelWork();
    if (!FoTokUpdates.beginInstall(this)) {
      return;
    }
    busy("Передаём APK установщику Android…", false);
    FoTokUpdates.run(() -> {
      try {
        FoTokUpdates.install(getApplicationContext(), current, apk, false);
      } catch (Exception error) {
        FoTokUpdates.deliver(() -> {
          if (!isFinishing() && !isDestroyed()) {
            render("Android не смог открыть APK");
          }
        });
      } finally {
        FoTokUpdates.endStaging();
      }
    });
  }
}
