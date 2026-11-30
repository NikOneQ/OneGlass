package dev.flexy.controlcenter;

import android.content.ComponentName;
import android.content.Intent;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
final class CtlApps {
    static final String PREF_PREFIX = "app.";
    static final String[] KINDS = {"translate", "home", "recognizemusic", "voicememo", "magnifier", "quicknote", "googlewallet"};
    static final String[][] TITLES = {new String[]{"Приложение переводчика", "Translator app"}, new String[]{"Приложение «Дом»", "Home app"}, new String[]{"Приложение распознавания музыки", "Recognize Music app"}, new String[]{"Приложение диктофона", "Voice Memo app"}, new String[]{"Приложение лупы", "Magnifier app"}, new String[]{"Приложение для заметок", "Quick Note app"}, new String[]{"Приложение кошелька", "Wallet app"}};
    private static volatile Map<String, ComponentName> chosen = Collections.emptyMap();
    private static String loaded = "";

    private CtlApps() {
    }

    static String encode(Map<String, ?> map) {
        StringBuilder sb = new StringBuilder();
        if (map == null) {
            return "";
        }
        for (String str : KINDS) {
            Object obj = map.get(PREF_PREFIX + str);
            if (obj instanceof String) {
                String trim = ((String) obj).trim();
                if (!trim.isEmpty() && trim.indexOf(59) < 0 && trim.indexOf(61) < 0) {
                    if (sb.length() > 0) {
                        sb.append(';');
                    }
                    sb.append(str).append('=').append(trim);
                }
            }
        }
        return sb.toString();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [java.util.Map] */
    static void set(String str) {
        if (str == null) {
            str = "";
        }
        if (!str.equals(loaded)) {
            loaded = str;
            HashMap hashMap = new HashMap();
            try {
                for (String str2 : str.split(";")) {
                    int indexOf = str2.indexOf(61);
                    if (indexOf > 0) {
                        String substring = str2.substring(0, indexOf);
                        String substring2 = str2.substring(indexOf + 1);
                        int indexOf2 = substring2.indexOf(47);
                        String substring3 = indexOf2 >= 0 ? substring2.substring(0, indexOf2) : substring2;
                        String substring4 = indexOf2 >= 0 ? substring2.substring(indexOf2 + 1) : "";
                        if (!substring3.isEmpty()) {
                            hashMap.put(substring, new ComponentName(substring3, substring4));
                        }
                    }
                }
            } catch (Throwable th) {
                XLog.e("ctl apps: parse", th);
            }
            boolean isEmpty = hashMap.isEmpty();
            HashMap hashMap2 = hashMap;
            if (isEmpty) {
                hashMap2 = Collections.emptyMap();
            }
            chosen = hashMap2;
        }
    }

    static boolean start(String str) {
        ComponentName componentName;
        try {
            componentName = chosen.get(str);
        } catch (Throwable th) {
            XLog.e("ctl apps: start " + str, th);
        }
        if (componentName == null) {
            return false;
        }
        String packageName = componentName.getPackageName();
        if (!componentName.getClassName().isEmpty() && Launch.start(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(componentName))) {
            return true;
        }
        Intent app = Launch.app(packageName);
        if (app != null && Launch.start(app)) {
            return true;
        }
        LaunchActions.logOnce("ctl apps: " + str + ": " + packageName + " cannot be started, automatic", null);
        return false;
    }
}
