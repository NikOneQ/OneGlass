package dev.flexy.controlcenter;

import android.view.View;

/**
 * Added by a local patch. The notification center's unit (px per iOS point) was the screen's short side / 393; on the
 * Fold's inner screen that made everything 1.5x the size it is on the cover screen. Capped like the Control Center's
 * tablet scale: at most 1.25 dp per point (the cover screen comes out at ~1.21).
 */
final class NcScale {
    private NcScale() {
    }

    static float cap(View nc, float u) {
        try {
            float density = nc.getResources().getDisplayMetrics().density;
            return NcLayout.unit(nc, density > 0.0f ? Math.min(u, 1.25f * density) : u);
        } catch (Throwable th) {
            return u;
        }
    }

    private static String lastLog = "";

    /** Max scroll from the visible height: in landscape on the inner screen the view runs below the screen's edge,
     *  so content that was cut off counted as fitting (max scroll 0) and an upward swipe closed the shade. */
    static float maxScroll(View nc, float end, int height) {
        float visible = height;
        try {
            int[] at = new int[2];
            nc.getLocationOnScreen(at);
            android.graphics.Point real = new android.graphics.Point();
            nc.getDisplay().getRealSize(real);
            int bottom = real.y - at[1];
            if (bottom > 0 && bottom < height) {
                visible = bottom;
            }
            String log = "nc scroll: view " + nc.getWidth() + "x" + height + " at " + at[1] + ", screen " + real.x + "x"
                + real.y + ", content " + Math.round(end);
            if (!log.equals(lastLog)) {
                lastLog = log;
                XLog.i(log);
            }
        } catch (Throwable th) {
            XLog.e("nc scroll", th);
        }
        return Math.max(0.0f, end - visible);
    }

    /** Diagnostics: why a touch on the shade window does or does not reach the notification center. */
    static void routeLog(View win, android.view.MotionEvent e) {
        if (e.getActionMasked() != 0) return;
        try {
            java.lang.reflect.Field f = Class.forName("dev.flexy.controlcenter.NotifCenter").getDeclaredField("self");
            f.setAccessible(true);
            Object ref = f.get(null);
            View nc = ref == null ? null : (View) ((java.lang.ref.WeakReference<?>) ref).get();
            if (nc == null) { XLog.i("nc route: no nc"); return; }
            java.lang.reflect.Field sh = nc.getClass().getDeclaredField("shown"); sh.setAccessible(true);
            java.lang.reflect.Field sb = nc.getClass().getDeclaredField("statusBar"); sb.setAccessible(true);
            int[] at = new int[2]; nc.getLocationOnScreen(at);
            diag(win, "route: win " + win.getClass().getSimpleName() + "@" + System.identityHashCode(win) + " ncRoot "
                + System.identityHashCode(nc.getRootView()) + " shown " + sh.get(nc) + " attached " + nc.isAttachedToWindow()
                + " nc " + nc.getWidth() + "x" + nc.getHeight() + " at " + at[0] + "," + at[1] + " raw " + e.getRawX() + ","
                + e.getRawY() + " statusBar " + sb.get(nc) + " vis " + nc.getVisibility() + " a " + nc.getAlpha());
        } catch (Throwable th) {
            XLog.e("nc route log", th);
        }
    }

    private static final StringBuilder DIAG = new StringBuilder();

    /** Appends a line to Settings.Global cc_diag (logcat drops System UI's lines under load). */
    static void diag(View v, String line) {
        try {
            synchronized (DIAG) {
                if (DIAG.length() > 3000) DIAG.delete(0, DIAG.length() - 1500);
                DIAG.append(android.os.SystemClock.uptimeMillis() % 100000).append(' ').append(line).append('\n');
                android.provider.Settings.Global.putString(v.getContext().getContentResolver(), "cc_diag", DIAG.toString());
            }
        } catch (Throwable th) {
            android.util.Log.e("CCdiag", "diag", th);
        }
    }

    /** At Launch.collapse: who closes the shade. */
    static void diagCollapse() {
        try {
            android.app.Application app = (android.app.Application) Class.forName("android.app.ActivityThread")
                .getMethod("currentApplication").invoke(null);
            StackTraceElement[] st = new Throwable().getStackTrace();
            StringBuilder b = new StringBuilder("collapse from");
            for (int k = 2; k < Math.min(st.length, 6); k++) b.append(' ').append(st[k].getMethodName()).append(':').append(st[k].getLineNumber());
            View v = new View(app);
            diag(v, b.toString());
        } catch (Throwable th) {
            android.util.Log.e("CCdiag", "diagCollapse", th);
        }
    }

    private static java.lang.reflect.Field fSelf, fShown;

    /** The notification center is up: the pop-over's touch handling stays out (on the inner screen its column was
     *  wrong, so it took every touch and an upward swipe closed the shade instead of scrolling the list). */
    static boolean ncShown() {
        try {
            if (fSelf == null) {
                Class<?> c = Class.forName("dev.flexy.controlcenter.NotifCenter");
                fSelf = c.getDeclaredField("self");
                fSelf.setAccessible(true);
                fShown = c.getDeclaredField("shown");
                fShown.setAccessible(true);
            }
            Object ref = fSelf.get(null);
            Object nc = ref == null ? null : ((java.lang.ref.WeakReference<?>) ref).get();
            return nc != null && fShown.getBoolean(nc) && ((View) nc).isShown();
        } catch (Throwable th) {
            return false;
        }
    }

    static void diagStack(String tag) {
        try {
            android.app.Application app = (android.app.Application) Class.forName("android.app.ActivityThread")
                .getMethod("currentApplication").invoke(null);
            StackTraceElement[] st = new Throwable().getStackTrace();
            StringBuilder b = new StringBuilder(tag);
            for (int k = 1; k < Math.min(st.length, 8); k++) b.append(' ').append(st[k].getClassName().replace("dev.flexy.controlcenter.", "")).append('.').append(st[k].getMethodName()).append(':').append(st[k].getLineNumber());
            diag(new View(app), b.toString());
        } catch (Throwable th) {
            android.util.Log.e("CCdiag", "diagStack", th);
        }
    }
}
