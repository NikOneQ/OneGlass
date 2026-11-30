# Control Center 2.42

LSPosed-модуль `dev.flexy.controlcenter`: Пункт управления iOS вместо панели быстрых настроек System UI (One UI 8.5). Восстановлен из `ControlCenter_9.apk` (версия 2.41, versionCode 59).

## Что нового в 2.42

- Вибрация при перелистывании страниц иконками справа. Она срабатывает каждый раз, когда палец, ведущий по колонке, или нажатие на иконку выбирает другую страницу. Тот же отклик при смене страницы в режиме правки и при переходе на пустую ячейку новой страницы: там был тот же старый отклик.
- Раньше здесь вызывался `performHapticFeedback(CLOCK_TICK)`. Android играет его как `EFFECT_TEXTURE_TICK`, а это отклик, который едва ощущается. Теперь вибромотор вызывается напрямую (класс `PageTick`): штатный «тик» мотора, если мотор его поддерживает, иначе короткий импульс 15 мс.
- Это отклик на касание (`USAGE_TOUCH`). Он работает, когда в One UI включена вибрация при касаниях, и следует её силе. В лог пишется строка `page tick: ...`: какой отклик выбран.
- Версия 2.42 (versionCode 60).

Остальной код не менялся: `patch/smali.diff` содержит все отличия от 2.41.

## Что в архиве

- `smali/`: весь код модуля в smali, с изменениями 2.42. Из него собирается APK (`build.sh`).
- `decompiled/`: исходники на Java, полученные jadx, и ресурсы. Они для чтения: jadx не смог декомпилировать 34 метода (список в `NOT_DECOMPILED.txt`), поэтому из этих исходников модуль без доработки не собрать.
- `patch/`: новый класс `PageTick.java` и `smali.diff` (все изменения относительно 2.41).
- `base/`: бинарный манифест (уже с версией 2.42), `resources.arsc` и `assets/xposed_init` из исходного APK.

## Сборка

Нужны Java 17, Python 3, Android build-tools (`zipalign`, `apksigner`), jar-файлы smali 3.0.9 (`com.android.tools.smali:smali` с зависимостями) и ключ подписи.

```sh
BUILD_TOOLS=/path/to/build-tools/35.0.0 SMALI_JARS=/path/to/smali-jars \
KEYSTORE=oneglass.p12 KEY_ALIAS=oneglass KEYSTORE_PASS_FILE=password.txt ./build.sh
```

Результат: `out/ControlCenter.apk`.

## Подпись

Исходный модуль подписан ключом `CN=controlcenter`. Этого ключа здесь нет, поэтому 2.42 подписана ключом OneGlass (`CN=OneGlass`, из папки `signing/` репозитория OneGlass). Поверх установленной 2.41 она не встанет: сначала удалите старый Control Center.
