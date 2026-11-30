package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final class Text {
    static String AIRPLANE;
    static String BLUETOOTH;
    static String BRIGHTNESS;
    static String CALCULATOR;
    static String CAMERA;
    static String CONNECTIVITY;
    static String CREATE_ALARM;
    static String DISPLAY;
    static String DND;
    static String FLASHLIGHT;
    static String FOCUS;
    static String HOTSPOT;
    static String MIRRORING;
    static String MOBILE_DATA;
    static String MUTE;
    static String NFC;
    static String NOT_CONNECTED;
    static String NOT_PLAYING;
    static String NOW_PLAYING;
    static String NO_SIM_SHORT;
    static String OFF;
    static String ON;
    static String ORIENTATION;
    static String PHOTO;
    static String QUICK_SHARE;
    static String SCANNER;
    static String SELFIE;
    static String SETTINGS;
    static String SILENT;
    static String SOUND;
    static String SOUND_SETTINGS;
    static String START_STOPWATCH;
    static String START_TIMER;
    static String TIMER;
    static String VIBRATE;
    static String VIDEO;
    static String VOLUME;
    static String VPN;
    static String WIFI;

    private Text() {
    }

    static {
        load();
    }

    static void load() {
        ON = Lang.t("Вкл.", "On");
        OFF = Lang.t("Выкл.", "Off");
        SETTINGS = Lang.t("Настройки", "Settings");
        NO_SIM_SHORT = Lang.t("Нет SIM", "No SIM");
        NOT_PLAYING = Lang.t("Нет аудио", "Not Playing");
        FOCUS = Lang.t("Фокусирование", "Focus");
        DND = Lang.t("Не беспокоить", "Do Not Disturb");
        CONNECTIVITY = Lang.t("Подключения", "Connectivity");
        NOW_PLAYING = Lang.t("Сейчас играет", "Now Playing");
        AIRPLANE = Lang.t("Авиарежим", "Airplane Mode");
        QUICK_SHARE = "Quick Share";
        WIFI = "Wi-Fi";
        MOBILE_DATA = Lang.t("Мобильные данные", "Mobile Data");
        BLUETOOTH = "Bluetooth";
        HOTSPOT = Lang.t("Точка доступа", "Personal Hotspot");
        VPN = "VPN";
        NFC = "NFC";
        ORIENTATION = Lang.t("Блокировка ориентации", "Orientation Lock");
        SILENT = Lang.t("Бесшумный режим", "Silent Mode");
        BRIGHTNESS = Lang.t("Яркость", "Brightness");
        VOLUME = Lang.t("Громкость", "Volume");
        FLASHLIGHT = Lang.t("Фонарик", "Flashlight");
        TIMER = Lang.t("Таймер", "Timer");
        CALCULATOR = Lang.t("Калькулятор", "Calculator");
        CAMERA = Lang.t("Камера", "Camera");
        MIRRORING = "Smart View";
        SCANNER = Lang.t("Сканер QR-кодов", "QR Code Scanner");
        NOT_CONNECTED = Lang.t("Не подключено", "Not Connected");
        DISPLAY = Lang.t("Экран", "Display");
        SOUND = Lang.t("Звук", "Sound");
        VIBRATE = Lang.t("Вибрация", "Vibrate");
        MUTE = Lang.t("Без звука", "Mute");
        SOUND_SETTINGS = Lang.t("Настройки звука", "Sound Settings");
        PHOTO = Lang.t("Фото", "Take Photo");
        VIDEO = Lang.t("Видео", "Record Video");
        SELFIE = Lang.t("Селфи", "Take Selfie");
        START_TIMER = Lang.t("Запустить таймер", "Start Timer");
        START_STOPWATCH = Lang.t("Запустить секундомер", "Start Stopwatch");
        CREATE_ALARM = Lang.t("Создать будильник", "Create Alarm");
    }

    static String settingsOf(String str) {
        switch (Lang.lang()) {
            case 1:
                return "Настройки: " + str + "…";
            case 2:
            default:
                return str + " Settings…";
            case 3:
            case 4:
                return "Ajustes de " + str + "…";
            case 5:
                return "Pengaturan " + str + "…";
            case 6:
                return "إعدادات " + str + "…";
        }
    }

    static String onOff(boolean z) {
        return z ? ON : OFF;
    }
}
