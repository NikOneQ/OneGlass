package com.monotonnoe.oneglass.engine;

import android.graphics.Paint;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Set;

/**
 * iOS's notification badges: a white disc with a black count.
 *
 * One UI Home draws a notification badge with one of three renderers (IconViewImpl's
 * updateBadgeRenderer picks it): NumberBadgeRenderer for the count, its subclass
 * TaskbarNumberBadgeRenderer in the taskbar, and DotBadgeRenderer for a dot when counts are off.
 * Each paints the disc with its Paint "painter" and the count with "textPainter", coloured by its
 * private updateBadgePainter() from R.color.badge_bg_color (#F54D13) and badge_number_color
 * (#FCFCFC), or a theme's BADGE_BG_COLOR and BADGE_TEXT_COLOR. updateBadgePainter() runs when the
 * renderer is made and on every theme change; after it the two Paints are made white and black.
 * A theme can also draw a picture instead of the disc (ThemeItem.COUNTER_BUBBLE, which
 * OpenThemeDataSource.loadDrawable gives): with iOS badges it is not used, so the disc is drawn.
 */
final class BadgeColors {
    static final int BACKGROUND = 0xFFFFFFFF;
    static final int TEXT = 0xFF000000;
    /** One UI rims its disc with a 1 px black glow; around white it reads as an outline. */
    static final int SHADOW = 0x40000000;

    private static final String RENDERERS = "com.honeyspace.ui.common.iconview.renderer.";
    private static final Set<Class<?>> themeSources = new HashSet<>();

    private BadgeColors() {
    }

    static void install(ClassLoader cl) {
        StringBuilder done = new StringBuilder();
        hookPainter(cl, "NumberBadgeRenderer", done);
        hookPainter(cl, "DotBadgeRenderer", done);
        try {
            Class<?> c = Class.forName(RENDERERS + "NumberBadgeRenderer", false, cl);
            Set<?> h = XposedBridge.hookAllMethods(c, "getThemeDrawable",
                    SafeHook.before("badge bubble", p -> {
                        if (Config.iosBadges) p.setResult(null);
                    }));
            if (h != null && !h.isEmpty()) done.append(" NumberBadgeRenderer#getThemeDrawable");
        } catch (Throwable t) {
            XLog.e("badge bubble", t);
        }
        XLog.i("badge colours:" + (done.length() > 0 ? done : " nothing hooked"));
    }

    private static void hookPainter(ClassLoader cl, String name, StringBuilder done) {
        try {
            Class<?> c = Class.forName(RENDERERS + name, false, cl);
            Set<?> h = XposedBridge.hookAllMethods(c, "updateBadgePainter",
                    SafeHook.after("badge colours " + name, p -> {
                        if (!Config.iosBadges) return;
                        Object renderer = p.thisObject;
                        Paint disc = paint(renderer, "painter");
                        if (disc != null) {
                            disc.setColor(BACKGROUND);
                            disc.setShadowLayer(1.0f, 0f, 0f, SHADOW);
                        }
                        Paint count = paint(renderer, "textPainter");
                        if (count != null) count.setColor(TEXT);
                        noThemeBubble(renderer, p.method.getDeclaringClass());
                    }));
            if (h != null && !h.isEmpty()) done.append(' ').append(name).append("#updateBadgePainter");
        } catch (Throwable t) {
            XLog.e("badge colours " + name, t);
        }
    }

    /** A Paint field of the renderer (declared in it or, for the taskbar's, in its superclass). */
    private static Paint paint(Object renderer, String field) {
        Field f = XposedHelpers.findFieldIfExists(renderer.getClass(), field);
        if (f == null) return null;
        try {
            Object v = f.get(renderer);
            return v instanceof Paint ? (Paint) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * DotBadgeRenderer asks the theme for COUNTER_BUBBLE inside draw(): it is turned off where the
     * theme gives it, in the theme source (only these renderers ask for it). The source is the
     * renderer's own, from its private getOpenThemeDataSource(); its class is hooked once.
     */
    private static void noThemeBubble(Object renderer, Class<?> declaring) {
        Object source;
        try {
            Method get = declaring.getDeclaredMethod("getOpenThemeDataSource");
            get.setAccessible(true);
            source = get.invoke(renderer);
        } catch (Throwable t) {
            return;
        }
        if (source == null) return;
        Class<?> c = source.getClass();
        synchronized (themeSources) {
            if (!themeSources.add(c)) return;
        }
        try {
            Set<?> h = XposedBridge.hookAllMethods(c, "loadDrawable",
                    SafeHook.before("badge theme bubble", p -> {
                        if (Config.iosBadges && p.args.length == 1 && p.args[0] instanceof Enum
                                && "COUNTER_BUBBLE".equals(((Enum<?>) p.args[0]).name())) {
                            p.setResult(null);
                        }
                    }));
            XLog.i("badge theme bubble: " + c.getName() + "#loadDrawable x"
                    + (h == null ? 0 : h.size()));
        } catch (Throwable t) {
            XLog.e("badge theme bubble", t);
        }
    }
}
