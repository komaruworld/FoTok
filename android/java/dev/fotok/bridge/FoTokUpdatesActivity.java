package dev.fotok.bridge;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.text.format.Formatter;
import android.widget.Button;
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
  private FoTokOtaClient.Update update;
  private Future<?> work;
  private int generation;
  private boolean canOfferInstall = true;

  @Override
  protected void onCreate(Bundle state) {
    super.onCreate(state);
    setTitle(t("Обновления FoTok"));
    ScrollView scroll = new ScrollView(this);
    scroll.setFillViewport(true);
    content = new LinearLayout(this);
    content.setOrientation(LinearLayout.VERTICAL);
    int padding = Math.round(getResources().getDisplayMetrics().density * 20);
    content.setPadding(padding, padding, padding, padding);
    scroll.addView(content);
    setContentView(scroll);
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

  private void label(LinearLayout parent, String text, int size) {
    TextView view = new TextView(this);
    view.setText(text);
    view.setTextSize(size);
    view.setPadding(0, 8, 0, 8);
    parent.addView(view);
  }

  private void action(LinearLayout parent, String source, Runnable invoke) {
    Button button = new Button(this);
    button.setText(t(source));
    button.setAllCaps(false);
    button.setGravity(android.view.Gravity.START | android.view.Gravity.CENTER_VERTICAL);
    button.setOnClickListener(view -> invoke.run());
    parent.addView(button);
  }

  private void buildScreen() {
    content.removeAllViews();
    label(content, t("Обновления FoTok"), 25);
    String channel = FoTokUpdates.channel(this);
    String mode = FoTokUpdates.mode(this);
    action(content, "Назад", this::finish);
    label(content, t("Канал обновлений"), 14);
    action(content, FoTokUpdates.BETA.equals(channel) ? "Beta" : "Релиз", () -> choose(
        "Канал обновлений", "channel", new String[]{"Релиз", "Beta"},
        new String[]{FoTokUpdates.STABLE, FoTokUpdates.BETA}, channel));
    label(content, t("Действие при новой версии"), 14);
    action(content, modeTitle(mode), () -> choose("Действие при новой версии", "mode",
        new String[]{"Уведомлять", "Обновлять автоматически", "Проверять вручную"},
        new String[]{FoTokUpdates.NOTIFY, FoTokUpdates.AUTO, FoTokUpdates.MANUAL}, mode));
    if (FoTokUpdates.AUTO.equals(mode)) {
      Switch unmetered = new Switch(this);
      unmetered.setText(t("Только по безлимитной сети"));
      unmetered.setMinHeight(Math.round(48 * getResources().getDisplayMetrics().density));
      unmetered.setChecked(FoTokUpdates.unmeteredOnly(this));
      unmetered.setOnCheckedChangeListener((button, checked) -> {
        FoTokUpdates.preferences(this).edit().putBoolean("unmetered", checked).apply();
        FoTokUpdates.changePreferences(this);
      });
      content.addView(unmetered);
      label(content, t("FoTok скачает небольшое обновление и установит его в фоне, если Android позволит."), 14);
    }
    if (Build.VERSION.SDK_INT >= 33 && !FoTokUpdates.MANUAL.equals(mode)
        && !FoTokUpdates.mayNotify(this)) {
      action(content, "Включить уведомления", () -> {
        if (checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
            == android.content.pm.PackageManager.PERMISSION_GRANTED) {
          startActivity(new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
              .putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName()));
        } else {
          requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 100);
        }
      });
    }
    action(content, "Проверить сейчас", this::check);
    result = new LinearLayout(this);
    result.setOrientation(LinearLayout.VERTICAL);
    content.addView(result);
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
    new AlertDialog.Builder(this).setTitle(t(title)).setSingleChoiceItems(names, selected,
        (dialog, index) -> {
          dialog.dismiss();
          if (!current.equals(values[index])) {
            FoTokUpdates.preferences(this).edit().putString(key, values[index]).apply();
            FoTokUpdates.changePreferences(this);
            buildScreen();
            check();
          }
        }).setNegativeButton(t("Отмена"), null).show();
  }

  private void busy(String source, boolean cancelable) {
    result.removeAllViews();
    label(result, t(source), 17);
    ProgressBar progress = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
    progress.setIndeterminate(true);
    result.addView(progress);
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
      label(result, t(status), 17);
    }
    if (update == null) {
      return;
    }
    label(result, "FoTok " + update.version, 21);
    if (!update.notes.isEmpty()) {
      label(result, update.notes, 15);
    }
    FoTokOtaClient.Update current = update;
    if (FoTokUpdates.skipped(this, current)) {
      label(result, t("Версия пропущена"), 15);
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
      label(result, method + " · " + size, 15);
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
    new AlertDialog.Builder(this).setTitle(t("Скачать полный APK?"))
        .setMessage(Formatter.formatFileSize(this, release.fullDownloadBytes))
        .setPositiveButton(t("Скачать"), (dialog, which) -> download(release, true))
        .setNegativeButton(t("Отмена"), null).show();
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
