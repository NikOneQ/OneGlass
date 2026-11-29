package com.monotonnoe.oneglass.engine;

import android.os.SystemClock;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Locale;

/**
 * iOS's notification badges: a white disc with a black count.
 *
 * One UI Home takes its badges' colours from the theme, even the default one: HoneySpace's
 * OpenThemeDataSourceImpl logs "badgeBackgroundColor: -701165, badgeTextColor: 33554431" when
 * it preloads them (0xFFF54E13; 0x01FFFFFF, "none", white). The getters for these colours are
 * found by name among HoneySpace's theme classes and answer white and black instead. Done once,
 * off the main thread, as the launcher starts (before it draws a badge); what was hooked is
 * logged ("badge colours: ...").
 */
final class BadgeColors {
    static final int BACKGROUND = 0xFFFFFFFF;
    static final int TEXT = 0xFF000000;

    private BadgeColors() {
    }

    static void installSoon(final ClassLoader cl, final String apk) {
        Thread t = new Thread(() -> install(cl, apk), "OneGlassBadges");
        t.start();
    }

    private static void install(ClassLoader cl, String apk) {
        long start = SystemClock.uptimeMillis();
        int classes = 0;
        int hooked = 0;
        StringBuilder names = new StringBuilder();
        try {
            ArrayList<String> themeClasses = new ArrayList<>();
            Class<?> dexFile = Class.forName("dalvik.system.DexFile");
            Object dex = dexFile.getConstructor(String.class).newInstance(apk);
            try {
                Enumeration<?> entries = (Enumeration<?>) dexFile.getMethod("entries").invoke(dex);
                while (entries != null && entries.hasMoreElements()) {
                    String n = String.valueOf(entries.nextElement());
                    if (!n.startsWith("com.honeyspace.") || n.indexOf('$') >= 0) continue;
                    if (n.substring(n.lastIndexOf('.') + 1).contains("Theme")) themeClasses.add(n);
                }
            } finally {
                try {
                    dexFile.getMethod("close").invoke(dex);
                } catch (Throwable ignored) {
                }
            }
            for (String n : themeClasses) {
                Class<?> c;
                try {
                    c = Class.forName(n, false, cl);
                } catch (Throwable t) {
                    continue;
                }
                classes++;
                Method[] methods;
                try {
                    methods = c.getDeclaredMethods();
                } catch (Throwable t) {
                    continue;
                }
                for (Method m : methods) {
                    if (Modifier.isAbstract(m.getModifiers()) || m.getParameterTypes().length != 0) {
                        continue;
                    }
                    Class<?> r = m.getReturnType();
                    if (r != int.class && r != Integer.class) continue;
                    String name = m.getName().toLowerCase(Locale.ROOT);
                    final int colour;
                    if (name.contains("badgebackgroundcolor") || name.contains("badgebgcolor")) {
                        colour = BACKGROUND;
                    } else if (name.contains("badgetextcolor")) {
                        colour = TEXT;
                    } else {
                        continue;
                    }
                    try {
                        XposedBridge.hookMethod(m, SafeHook.after("badge colour", p -> {
                            if (Config.iosBadges) p.setResult(colour);
                        }));
                        hooked++;
                        names.append(' ').append(c.getSimpleName()).append('#').append(m.getName());
                    } catch (Throwable t) {
                        XLog.e("badge colour " + c.getName() + "#" + m.getName(), t);
                    }
                }
            }
        } catch (Throwable t) {
            XLog.e("badge colours", t);
        }
        XLog.i("badge colours: " + hooked + " getters in " + classes + " theme classes, "
                + (SystemClock.uptimeMillis() - start) + " ms" + (hooked > 0 ? ":" + names
                : " (none: send One UI Home's APK to find where it keeps them)"));
    }
}
