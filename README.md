# OneGlass

LSPosed-модуль для **One UI** (One UI Home + System UI): Liquid Glass. Это движок BlurIcons в своём пакете `com.monotonnoe.oneglass.engine`, со своими адресом провайдера, broadcast-действиями и файлами. Поэтому OneGlass ставится рядом с BlurIcons и не конфликтует с ним.

## Установка

1. Установите APK из артефакта GitHub Actions (**Build APK**).
2. В LSPosed включите модуль. Область действия: **One UI Home**, **System UI**, **com.samsung.android.biometrics.app.setting**.
3. Выключите BlurIcons, если он включён: это тот же движок, вместе они нарисуют стекло дважды.
4. Перезагрузите телефон. Настройки открываются из LSPosed.

## Сборка

```sh
./gradlew assembleRelease
```
