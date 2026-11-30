package dev.flexy.controlcenter;

import dev.flexy.controlcenter.EditTiles;
import java.util.HashMap;

/* loaded from: classes.dex */
final class CtlText {
    static final String[] TRANSLATE = {"Перевод", "Translate"};
    static final String[] ALARM = {"Будильник", "Alarm"};
    static final String[] STOPWATCH = {"Секундомер", "Stopwatch"};
    static final String[] MAGNIFIER = {"Лупа", "Magnifier"};
    static final String[] TEXT_SIZE = {"Размер текста", "Text Size"};
    static final String[] VOICE_MEMO = {"Диктофон", "Voice Memo"};
    static final String[] SCREEN_RECORDING = {"Запись экрана", "Screen Recording"};
    static final String[] QUICK_NOTE = {"Быстрая заметка", "Quick Note"};
    static final String[] LOW_POWER = {"Энергосбережение", "Low Power Mode"};
    static final String[] HOME = {"Дом", "Home"};
    static final String[] HOME_SCENE = {"Сценарий или аксессуар", "Scene or Accessory"};
    static final String[] RECOGNIZE_MUSIC = {"Распознавание музыки", "Recognize Music"};
    static final String[] AMBIENT = {"Фоновая музыка", "Ambient Music"};
    static final String[] SLEEP = {"Сон", "Sleep"};
    static final String[] CHILL = {"Расслабление", "Chill"};
    static final String[] PRODUCTIVITY = {"Продуктивность", "Productivity"};
    static final String[] WELLBEING = {"Благополучие", "Wellbeing"};
    static final String[] WALLET = {"Google Кошелёк", "Google Wallet", "Wallet Pay Apple Pay кошелек оплата карты"};
    static final String[] OPEN_ALARMS = {"Все будильники", "All Alarms"};
    static final String[] CREATE_ALARM = {"Создать будильник", "Create Alarm"};
    static final String[] BATTERY_SETTINGS = {"Настройки батареи", "Battery Settings"};
    static final String[] OPEN_WALLET = {"Открыть Google Кошелёк", "Open Google Wallet"};
    static final String[] CONTACTLESS = {"Бесконтактная оплата", "Contactless Payments"};
    static final String[] SEC_ACCESSIBILITY = {"Специальные возможности", "Accessibility"};
    static final String[] SEC_SECURITY = {"Безопасность и конфиденциальность", "Security & Privacy"};
    static final String[] SEC_SAMSUNG = {"Функции Samsung", "Samsung Features"};
    static final String[] SEC_APPS = {"Другие приложения", "Other Apps"};
    static final String[] T_WIFI = {"Wi-Fi", "Wi-Fi"};
    static final String[] T_BLUETOOTH = {"Bluetooth", "Bluetooth"};
    static final String[] T_MOBILE_DATA = {"Мобильные данные", "Mobile Data", "Cellular"};
    static final String[] T_AIRPLANE = {"Авиарежим", "Airplane Mode"};
    static final String[] T_HOTSPOT = {"Точка доступа", "Mobile Hotspot"};
    static final String[] T_NFC = {"NFC", "NFC"};
    static final String[] T_QUICK_SHARE = {"Quick Share", "Quick Share", "AirDrop"};
    static final String[] T_NEARBY_SHARE = {"Быстрая отправка", "Nearby Share"};
    static final String[] T_LOCATION = {"Местоположение", "Location"};
    static final String[] T_DATA_SAVER = {"Экономия трафика", "Data Saver"};
    static final String[] T_EYE_COMFORT = {"Комфорт для глаз", "Eye Comfort Shield", "Night Shift"};
    static final String[] T_NIGHT_LIGHT = {"Ночной режим", "Night Light"};
    static final String[] T_DARK_MODE = {"Темный режим", "Dark Mode"};
    static final String[] T_FONT_SIZE = {"Размер шрифта", "Font Size"};
    static final String[] T_ROTATION = {"Блокировка ориентации", "Orientation Lock", "Auto Rotate"};
    static final String[] T_FLASHLIGHT = {"Фонарик", "Flashlight"};
    static final String[] T_SOUND_MODE = {"Звук", "Sound Mode", "Silent"};
    static final String[] T_MEDIA_OUTPUT = {"Вывод медиаданных", "Media Output"};
    static final String[] T_HEARING = {"Слуховые аппараты", "Hearing Devices"};
    static final String[] T_DND = {"Не беспокоить", "Do Not Disturb"};
    static final String[] T_MODES = {"Режимы", "Modes"};
    static final String[] T_CAMERA_ACCESS = {"Доступ к камере", "Camera Access"};
    static final String[] T_MIC_ACCESS = {"Доступ к микрофону", "Microphone Access"};
    static final String[] T_CAST = {"Трансляция", "Cast"};
    static final String[] T_NOTES = {"Заметки", "Notes"};
    static final String[] T_WORK = {"Рабочий профиль", "Work Profile"};
    static final String[] T_DEVICES = {"Устройства", "Device Controls"};
    static final String[] T_INVERSION = {"Инверсия цветов", "Color Inversion"};
    static final String[] T_CORRECTION = {"Коррекция цвета", "Color Correction"};
    static final String[] T_ADJUSTMENT = {"Настройка цвета", "Color Adjustment"};
    static final String[] T_CONTRAST = {"Контрастные шрифты", "High Contrast Fonts"};
    static final String[] T_LENS = {"Цветной фильтр", "Color Lens"};
    static final String[] T_EXTRA_DIM = {"Дополнительное затемнение", "Extra Dim"};
    static final String[] T_SYNC = {"Синхронизация", "Sync"};
    static final String[] T_SCREENSHOT = {"Снимок экрана", "Screen Capture"};
    static final String[] T_PRIVACY = {"Конфиденциальность экрана", "Privacy Display"};
    static final String[] T_SMART_VIEW = {"Smart View", "Smart View", "Screen Mirroring"};
    static final String[] T_QR = {"Сканер QR-кодов", "QR Code Scanner"};
    static final String[] T_SECURE_FOLDER = {"Защищенная папка", "Secure Folder"};
    static final String[] T_AOD = {"Always On Display", "Always On Display"};
    static final String[] T_DEX = {"DeX", "DeX", "Desktop Mode"};
    static final String[] T_POWER_SHARE = {"Беспроводная зарядка", "Wireless PowerShare"};
    static final String[] T_ROUTINES = {"Режимы и процедуры", "Modes and Routines"};
    static final String[] T_LINK_WINDOWS = {"Связь с Windows", "Link to Windows"};
    static final String[] T_AURACAST = {"Auracast", "Auracast"};
    static final String[] T_DOLBY = {"Dolby Atmos", "Dolby Atmos"};
    static final String[] T_SEARCH = {"Поиск", "Search", "Finder"};
    static final String[] T_SAFETY = {"Безопасность", "Safety"};
    static final String[] T_SECOND_SCREEN = {"Второй экран", "Second Screen"};
    static final String[] T_WIFI_CALLING = {"Вызовы по Wi-Fi", "Wi-Fi Calling"};
    static final String[] T_EDGE = {"Световая индикация", "Edge Lighting"};
    static final String[] T_KIDS = {"Детский режим", "Kids"};
    static final String[] T_NEARBY = {"Устройства рядом", "Nearby Devices"};
    static final String[] T_EMERGENCY = {"Экстренные сообщения", "Emergency Sharing"};
    static final String[] T_MULTI_CONTROL = {"Multi Control", "Multi Control"};
    static final String[] T_CALLS_OTHER = {"Вызовы на других устройствах", "Calls and Texts on Other Devices"};
    static final String[] T_SATELLITE = {"Спутниковая связь", "Satellite"};
    private static final HashMap<String, String> KIND_EN = new HashMap<>();
    private static final HashMap<String, String> SECTION_EN = new HashMap<>();

    static {
        KIND_EN.put("connectivity", "Connectivity Wi-Fi Bluetooth Airplane Cellular");
        KIND_EN.put("nowplaying", "Now Playing Music Media");
        KIND_EN.put("rotation", "Orientation Lock Rotation");
        KIND_EN.put("silent", "Silent Mode Mute Sound");
        KIND_EN.put("brightness", "Brightness Display");
        KIND_EN.put("volume", "Volume Sound");
        KIND_EN.put("focus", "Focus Do Not Disturb");
        KIND_EN.put("flashlight", "Flashlight Torch");
        KIND_EN.put("timer", "Timer Clock");
        KIND_EN.put("calculator", "Calculator");
        KIND_EN.put("camera", "Camera");
        KIND_EN.put("mirroring", "Screen Mirroring Smart View");
        KIND_EN.put("scanner", "Scan Code QR Code Scanner");
        KIND_EN.put("darkmode", "Dark Mode Appearance");
        SECTION_EN.put("Подключения", "Connectivity");
        SECTION_EN.put("Экран", "Display Brightness");
        SECTION_EN.put("Звук", "Sound");
        SECTION_EN.put("Медиа", "Media");
        SECTION_EN.put("Камера", "Camera");
        SECTION_EN.put("Часы", "Clock");
        SECTION_EN.put("Инструменты", "Utilities Tools");
        SECTION_EN.put("Режимы", "Modes Focus");
        SECTION_EN.put("Быстрые настройки One UI", "One UI Quick Settings Tiles");
        SECTION_EN.put("Другие", "Other");
        for (String[] strArr : new String[][]{SEC_ACCESSIBILITY, SEC_SECURITY, SEC_SAMSUNG, SEC_APPS, AMBIENT}) {
            SECTION_EN.put(strArr[0], strArr[1]);
        }
    }

    private CtlText() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String t(String[] strArr) {
        return Lang.t(strArr);
    }

    static String en(String[] strArr) {
        return strArr.length > 2 ? strArr[1] + " " + strArr[2] : strArr[1];
    }

    static void kindEn(String str, String[] strArr) {
        KIND_EN.put(str, strArr[1] + " " + strArr[0] + (strArr.length > 2 ? " " + strArr[2] : ""));
    }

    static String searchExtra(String str, String str2, EditTiles.Mirror mirror) {
        String str3;
        StringBuilder sb = new StringBuilder();
        String str4 = str != null ? KIND_EN.get(str) : null;
        if (str4 != null) {
            sb.append(str4);
        }
        if (str2 != null && (str3 = SECTION_EN.get(str2)) != null) {
            sb.append(' ').append(str3);
        }
        if (mirror != null) {
            try {
                String str5 = mirror.kind().en;
                if (str5 != null) {
                    sb.append(' ').append(str5);
                }
                sb.append(' ').append(mirror.spec);
            } catch (Throwable th) {
            }
        }
        return sb.toString();
    }
}
