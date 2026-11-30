package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final class ConnText {
    static String BT_OFF;
    static String BT_SETTINGS;
    static String CONNECTED;
    static String CONNECTING;
    static String CONN_SETTINGS;
    static String DATA_OPTIONS;
    static String HOTSPOT_SETTINGS;
    static String LOADING;
    static String NFC_SETTINGS;
    static String NO_CLIENTS;
    static String NO_DEVICES;
    static String NO_NETWORKS;
    static String NO_SIM;
    static String QS_CONTACTS;
    static String QS_EVERYONE;
    static String QS_EVERYONE_SHORT;
    static String QS_NOBODY;
    static String QS_SETTINGS;
    static String SEARCHING;
    static String UNAVAILABLE;
    static String VPN_SETTINGS;
    static String WIFI_OFF;
    static String WIFI_SETTINGS;

    private ConnText() {
    }

    static {
        load();
    }

    static void load() {
        QS_NOBODY = Lang.t("Никто", "No One");
        QS_CONTACTS = Lang.t("Только контакты", "Contacts Only");
        QS_EVERYONE = Lang.t("Все (10 минут)", "Everyone for 10 Minutes");
        QS_EVERYONE_SHORT = Lang.t("Все", "Everyone");
        QS_SETTINGS = Lang.t("Настройки Quick Share", "Quick Share Settings");
        WIFI_SETTINGS = Lang.t("Настройки Wi-Fi", "Wi-Fi Settings");
        BT_SETTINGS = Lang.t("Настройки Bluetooth", "Bluetooth Settings");
        DATA_OPTIONS = Lang.t("Параметры мобильных данных", "Mobile Data Options");
        HOTSPOT_SETTINGS = Lang.t("Настройки точки доступа", "Personal Hotspot Settings");
        VPN_SETTINGS = Lang.t("Настройки VPN", "VPN Settings");
        NFC_SETTINGS = Lang.t("Настройки NFC", "NFC Settings");
        CONN_SETTINGS = Lang.t("Настройки подключений", "Connections Settings");
        CONNECTING = Lang.t("Подключение…", "Connecting…");
        CONNECTED = Lang.t("Подключено", "Connected");
        SEARCHING = Lang.t("Поиск сетей…", "Searching for Networks…");
        NO_NETWORKS = Lang.t("Нет доступных сетей", "No Networks Available");
        LOADING = Lang.t("Загрузка…", "Loading…");
        NO_DEVICES = Lang.t("Нет сопряженных устройств", "No Paired Devices");
        NO_SIM = Lang.t("Нет SIM-карты", "No SIM");
        NO_CLIENTS = Lang.t("Нет подключенных устройств", "No Connected Devices");
        UNAVAILABLE = Lang.t("Недоступно", "Unavailable");
        WIFI_OFF = Lang.t("Wi-Fi выключен", "Wi-Fi Off");
        BT_OFF = Lang.t("Bluetooth выключен", "Bluetooth Off");
    }

    static String devices(int i) {
        switch (Lang.lang()) {
            case 1:
                return i + " " + plural(i, "устройство", "устройства", "устройств");
            case 2:
            default:
                return i + (i == 1 ? " device" : " devices");
            case 3:
            case 4:
                return i + (i == 1 ? " dispositivo" : " dispositivos");
            case 5:
                return i + " perangkat";
            case 6:
                return arabic(i, "جهاز واحد", "جهازان", "أجهزة", "جهازًا", "جهاز");
        }
    }

    static String connections(int i) {
        switch (Lang.lang()) {
            case 1:
                return i + " " + plural(i, "подключение", "подключения", "подключений");
            case 2:
            default:
                return i + (i == 1 ? " connection" : " connections");
            case 3:
                return i + (i == 1 ? " conexión" : " conexiones");
            case 4:
                return i + (i == 1 ? " conexão" : " conexões");
            case 5:
                return i + " koneksi";
            case 6:
                return arabic(i, "اتصال واحد", "اتصالان", "اتصالات", "اتصالًا", "اتصال");
        }
    }

    static String arabic(int i, String str, String str2, String str3, String str4, String str5) {
        if (i != 1) {
            if (i == 2) {
                return str2;
            }
            int abs = Math.abs(i) % 100;
            if (abs < 3 || abs > 10) {
                str3 = abs >= 11 ? str4 : str5;
            }
            return i + " " + str3;
        }
        return str;
    }

    static String plural(int i, String str, String str2, String str3) {
        int abs = Math.abs(i) % 100;
        int i2 = abs % 10;
        if (abs < 11 || abs > 14) {
            return i2 == 1 ? str : (i2 < 2 || i2 > 4) ? str3 : str2;
        }
        return str3;
    }
}
