package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FeatureDisplaySound;
import dev.flexy.controlcenter.FeatureEdit;
import dev.flexy.controlcenter.FeatureLaunchers;
import dev.flexy.controlcenter.FeatureMedia;
import java.util.Locale;

/* loaded from: classes.dex */
final class Lang {
    static final int AR = 6;
    static final int EN = 2;
    static final int ES = 3;
    static final int ID = 5;
    static final int LAST = 6;
    static final int PT = 4;
    static final int RU = 1;
    static final int SYSTEM = 0;
    private static volatile int serial;
    private static Locale textLocale;
    private static int textLocaleLang;
    private static final String[] CODE = {"", "ru", "en", "es", "pt", "id", "ar"};
    private static int pref = 0;
    private static volatile int lang = systemLang();
    private static Locale seenDefault = Locale.getDefault();

    private Lang() {
    }

    static int lang() {
        return lang;
    }

    static boolean en() {
        return lang != RU;
    }

    static int serial() {
        return serial;
    }

    static String t(String str, String str2) {
        int i = lang;
        if (i == RU) {
            return str;
        }
        return (i == EN || str2 == null) ? str2 : Tr.get(str2, i);
    }

    static String t(String[] strArr) {
        if (strArr == null || strArr.length == 0) {
            return null;
        }
        return strArr.length > RU ? t(strArr[0], strArr[RU]) : strArr[0];
    }

    static boolean isAny(String str, String str2, String str3) {
        if (str == null) {
            return false;
        }
        if (str.equals(str3) || str.equals(str2)) {
            return true;
        }
        return str3 != null && Tr.isTranslation(str, str3);
    }

    static boolean isAny(String str, String[] strArr) {
        return strArr != null && strArr.length > RU && isAny(str, strArr[0], strArr[RU]);
    }

    static boolean rtl() {
        return lang == 6;
    }

    static boolean rtlText(CharSequence charSequence) {
        if (charSequence == null) {
            return false;
        }
        int length = charSequence.length();
        for (int i = 0; i < length; i += RU) {
            byte directionality = Character.getDirectionality(charSequence.charAt(i));
            if (directionality == RU || directionality == EN) {
                return true;
            }
            if (directionality == 0) {
                return false;
            }
        }
        return false;
    }

    static boolean differsFromSystem() {
        Locale locale = Locale.getDefault();
        if (of(locale) == lang) {
            if (lang == EN) {
                if (!"en".equals(locale != null ? locale.getLanguage() : "")) {
                }
            }
            return false;
        }
        return true;
    }

    static Locale locale() {
        Locale locale = textLocale;
        int i = lang;
        if (locale == null || textLocaleLang != i) {
            locale = Locale.getDefault();
            if (locale == null || of(locale) != i || (i == EN && !"en".equals(locale.getLanguage()))) {
                switch (i) {
                    case RU /* 1 */:
                        locale = new Locale("ru", "RU");
                        break;
                    case EN /* 2 */:
                    default:
                        locale = Locale.US;
                        break;
                    case ES /* 3 */:
                        locale = new Locale("es", "ES");
                        break;
                    case PT /* 4 */:
                        locale = new Locale("pt", "BR");
                        break;
                    case ID /* 5 */:
                        locale = new Locale("id", "ID");
                        break;
                    case 6:
                        locale = new Locale("ar");
                        break;
                }
            }
            textLocale = locale;
            textLocaleLang = i;
        }
        return locale;
    }

    static void setPref(int i) {
        if (i < 0 || i > 6) {
            i = 0;
        }
        pref = i;
        apply();
    }

    static void checkSystem() {
        Locale locale = Locale.getDefault();
        if (locale != seenDefault) {
            seenDefault = locale;
            textLocale = null;
            apply();
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    static int of(Locale locale) {
        String language = locale != null ? locale.getLanguage() : null;
        if (language == null) {
            return EN;
        }
        char c = 65535;
        switch (language.hashCode()) {
            case 3121:
                if (language.equals("ar")) {
                    c = ID;
                    break;
                }
                break;
            case 3246:
                if (language.equals("es")) {
                    c = RU;
                    break;
                }
                break;
            case 3355:
                if (language.equals("id")) {
                    c = PT;
                    break;
                }
                break;
            case 3365:
                if (language.equals("in")) {
                    c = ES;
                    break;
                }
                break;
            case 3588:
                if (language.equals("pt")) {
                    c = EN;
                    break;
                }
                break;
            case 3651:
                if (language.equals("ru")) {
                    c = 0;
                    break;
                }
                break;
        }
        switch (c) {
            case 0:
                return RU;
            case RU /* 1 */:
                return ES;
            case EN /* 2 */:
                return PT;
            case ES /* 3 */:
            case PT /* 4 */:
                return ID;
            case ID /* 5 */:
                return 6;
            default:
                return EN;
        }
    }

    private static int systemLang() {
        return of(Locale.getDefault());
    }

    static int langFor(int i) {
        return (i < RU || i > 6) ? systemLang() : i;
    }

    static String code(int i) {
        return (i < RU || i > 6) ? "en" : CODE[i];
    }

    private static void apply() {
        int langFor = langFor(pref);
        if (langFor != lang) {
            lang = langFor;
            textLocale = null;
            serial += RU;
            reload();
        }
    }

    private static void reload() {
        try {
            Text.load();
        } catch (Throwable th) {
            XLog.e("lang: Text", th);
        }
        try {
            ConnText.load();
        } catch (Throwable th2) {
            XLog.e("lang: ConnText", th2);
        }
        try {
            FeatureEdit.T.load();
        } catch (Throwable th3) {
            XLog.e("lang: edit", th3);
        }
        try {
            FeatureDisplaySound.T.load();
        } catch (Throwable th4) {
            XLog.e("lang: display/sound", th4);
        }
        try {
            FeatureLaunchers.T.load();
        } catch (Throwable th5) {
            XLog.e("lang: launchers", th5);
        }
        try {
            FeatureMedia.T.load();
        } catch (Throwable th6) {
            XLog.e("lang: media", th6);
        }
        try {
            FocusList.loadText();
        } catch (Throwable th7) {
            XLog.e("lang: focus list", th7);
        }
        try {
            FocusModes.languageChanged();
        } catch (Throwable th8) {
            XLog.e("lang: focus modes", th8);
        }
        try {
            Modules.relocalize();
        } catch (Throwable th9) {
            XLog.e("lang: kinds", th9);
        }
        try {
            MediaRoute.languageChanged();
        } catch (Throwable th10) {
            XLog.e("lang: media route", th10);
        }
        try {
            ControlCenter.languageChanged();
        } catch (Throwable th11) {
            XLog.e("lang: views", th11);
        }
    }
}
