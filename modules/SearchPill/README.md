# SearchPill

LSPosed-модуль для One UI Home (`dev.flexy.searchpill`), версия 1.17 (versionCode 18).

Исходники восстановлены из APK `SearchPill_3.apk`:

- `dev.flexy.uikit` (интерфейс настроек): 77 методов, байткод которых совпадает с BlurIcons 7.1, взяты из исходников BlurIcons 7.1 вместе с комментариями. Модификаторы доступа оставлены как в APK, потому что кит лежит в отдельном пакете.
- Остальной код декомпилирован. Методы, которые декомпилятор восстановил неверно, переписаны по байткоду: `Entry.Follower.load()` (чтение настроек из провайдера), `Entry.Follower.fileFont()`, `FontAxes.read()` (оси вариативного шрифта из таблицы `fvar`).
- Вызов скрытого `View.isLayoutRtl()` заменён на `getLayoutDirection() == View.LAYOUT_DIRECTION_RTL`: старый метод недоступен в публичном SDK, поведение то же.
- Классы вида `PillView$$Lambda$1` — лямбды в той форме, в какой они были в APK. Они работают как обычные классы.

Проверка: проект собирается (`./gradlew assembleRelease`). По каждому методу вызовы и записи в поля совпадают с оригинальным `classes.dex`.

## Подпись

Опубликованные APK подписаны ключом `CN=searchpill` (SHA-256 `C7:47:6C:24:…:90:CC:71`). Сборка из этого проекта подписывается отладочным ключом и поверх установленного SearchPill не встанет. Чтобы ставилась поверх, подпиши её ключом `searchpill` (блок `signingConfigs` в `app/build.gradle`).

## Сборка

```sh
./gradlew assembleRelease
```

Нужны JDK 17 и Android SDK (platform 34). Путь к SDK указывается в `local.properties` (`sdk.dir=…`) или в `ANDROID_HOME`.
