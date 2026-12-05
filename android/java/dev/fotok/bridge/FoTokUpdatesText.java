package dev.fotok.bridge;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Build;
import java.util.Locale;

/** Small local vocabulary for update surfaces that are injected without Android resources. */
final class FoTokUpdatesText {
  private static final String[] KEYS = {
    "Обновления FoTok", "Канал обновлений", "Релиз", "Beta", "Действие при новой версии",
    "Уведомлять", "Обновлять автоматически", "Проверять вручную", "Только по безлимитной сети",
    "FoTok скачает небольшое обновление и установит его в фоне, если Android позволит.",
    "Включить уведомления", "Проверить сейчас", "Назад", "Отмена", "Обновлений нет",
    "Обновление готово", "Доступно обновление FoTok", "Пропустить версию", "Позже",
    "Установить", "Скачать", "Скачать полный APK", "Скачать полный APK?", "Полный APK", "Дельта",
    "Версия пропущена", "Вернуть обновление", "Обновление установлено", "Установка отменена",
    "Ожидаем ответ Android", "Откройте установщик Android", "Подтвердите установку FoTok",
    "Канал обновлений пока недоступен", "Не удалось проверить обновления",
    "Проверяем обновления…", "Скачиваем и проверяем APK…", "Загрузка отменена",
    "Не удалось скачать или проверить APK", "Разрешите установку обновлений в настройках Android",
    "Передаём APK установщику Android…", "Только что", "Уже установлена последняя версия",
    "Новых сборок нет", "Обновление FoTok готово", "Android не смог установить APK",
    "Android не смог открыть APK"
  };
  private static final String[][] VALUES = {
    {"FoTok updates", "Update channel", "Release", "Beta", "When a new version is found",
      "Notify me", "Update automatically", "Check manually", "Unmetered network only",
      "FoTok downloads a small update and installs it in the background when Android allows it.",
      "Enable notifications", "Check now", "Back", "Cancel", "No updates",
      "Update is ready", "FoTok update available", "Skip version", "Later",
      "Install", "Download", "Download full APK", "Download full APK?", "Full APK", "Delta",
      "Version skipped", "Show update", "Update installed", "Installation cancelled",
      "Waiting for Android", "Open Android installer", "Confirm FoTok installation",
      "Update channel is unavailable", "Could not check for updates",
      "Checking for updates…", "Downloading and verifying APK…", "Download cancelled",
      "Could not download or verify APK", "Allow update installation in Android settings",
      "Passing APK to Android installer…", "Just now", "Latest version is installed",
      "No new builds", "FoTok update is ready", "Android could not install the APK",
      "Android could not open the APK"
    },
    {"Оновлення FoTok", "Канал оновлень", "Реліз", "Beta", "Дія для нової версії",
      "Сповістити", "Оновлювати автоматично", "Перевіряти вручну", "Лише безлімітна мережа",
      "FoTok завантажить невелике оновлення та встановить його у фоні, якщо Android дозволить.",
      "Увімкнути сповіщення", "Перевірити зараз", "Назад", "Скасувати", "Оновлень немає",
      "Оновлення готове", "Доступне оновлення FoTok", "Пропустити версію", "Пізніше",
      "Встановити", "Завантажити", "Завантажити повний APK", "Завантажити повний APK?",
      "Повний APK", "Дельта", "Версію пропущено", "Показати оновлення", "Оновлення встановлено",
      "Встановлення скасовано", "Очікуємо на Android", "Відкрити встановлювач Android",
      "Підтвердити встановлення FoTok", "Канал оновлень недоступний", "Не вдалося перевірити оновлення",
      "Перевіряємо оновлення…", "Завантажуємо та перевіряємо APK…", "Завантаження скасовано",
      "Не вдалося завантажити або перевірити APK", "Дозвольте встановлення оновлень у налаштуваннях Android",
      "Передаємо APK встановлювачу Android…", "Щойно", "Встановлено останню версію",
      "Нових збірок немає", "Оновлення FoTok готове", "Android не зміг встановити APK",
      "Android не зміг відкрити APK"
    }
  };

  private FoTokUpdatesText() {}

  static String text(Context context, String source) {
    int index = -1;
    for (int i = 0; i < KEYS.length; i++) {
      if (KEYS[i].equals(source)) {
        index = i;
        break;
      }
    }
    if (index < 0) {
      return source;
    }
    String language = FoTokLanguage.selected(context);
    if (FoTokLanguage.AUTO.equals(language)) {
      language = systemLanguage(context);
    }
    if (FoTokLanguage.UKRAINIAN.equals(language)) {
      return VALUES[1][index];
    }
    return FoTokLanguage.RUSSIAN.equals(language)
            || FoTokLanguage.PRE_REFORM_RUSSIAN.equals(language) ? source : VALUES[0][index];
  }

  @SuppressWarnings("deprecation")
  private static String systemLanguage(Context context) {
    Configuration configuration = context.getResources().getConfiguration();
    Locale locale = configuration.locale;
    if (Build.VERSION.SDK_INT >= 24 && !configuration.getLocales().isEmpty()) {
      locale = configuration.getLocales().get(0);
    }
    return locale == null ? FoTokLanguage.ENGLISH : locale.getLanguage();
  }
}
