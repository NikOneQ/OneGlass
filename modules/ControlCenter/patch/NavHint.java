package dev.flexy.controlcenter;

import android.content.Context;
import android.provider.Settings;
import android.view.View;
import java.util.ArrayList;
import java.util.List;

/**
 * 3.09. With gesture navigation the notification center's own bar at the bottom (3.07, like iOS's home indicator)
 * showed together with One UI's gesture hint just under it: two bars. While the notification center is shown the
 * gesture hint (System UI's NavigationBar window) fades out, and comes back when it closes. Buttons navigation is
 * left alone.
 */
final class NavHint {
    private static final List<View> HIDDEN = new ArrayList<>();
    private static final List<Float> ALPHA = new ArrayList<>();

    private NavHint() {
    }

    /** NotifCenter.show: the notification center appears. */
    static void hide(Context ctx) {
        try {
            if (!HIDDEN.isEmpty() || !gestures(ctx)) {
                return;
            }
            for (View root : navRoots()) {
                HIDDEN.add(root);
                ALPHA.add(root.getAlpha());
                root.animate().cancel();
                root.animate().alpha(0f).setDuration(150L).start();
            }
        } catch (Throwable th) {
            XLog.e("nav hint hide", th);
        }
    }

    /** NotifCenter.show: the notification center is gone. */
    static void restore() {
        try {
            for (int i = 0; i < HIDDEN.size(); i++) {
                View root = HIDDEN.get(i);
                root.animate().cancel();
                root.animate().alpha(ALPHA.get(i)).setDuration(200L).start();
            }
        } catch (Throwable th) {
            XLog.e("nav hint restore", th);
        } finally {
            HIDDEN.clear();
            ALPHA.clear();
        }
    }

    /** Settings.Secure navigation_mode: 2 = gestures. */
    private static boolean gestures(Context ctx) {
        try {
            return Settings.Secure.getInt(ctx.getContentResolver(), "navigation_mode", 0) == 2;
        } catch (Throwable th) {
            return false;
        }
    }

    /** System UI's navigation bar windows (NavigationBar0, one per display). */
    private static List<View> navRoots() throws Exception {
        List<View> out = new ArrayList<>();
        Class<?> g = Class.forName("android.view.WindowManagerGlobal");
        Object wmg = g.getMethod("getInstance").invoke(null);
        java.lang.reflect.Field f = g.getDeclaredField("mRoots");
        f.setAccessible(true);
        for (Object r : new ArrayList<>((List<?>) f.get(wmg))) {
            View root = (View) r.getClass().getMethod("getView").invoke(r);
            if (root == null) {
                continue;
            }
            CharSequence title = null;
            try {
                title = (CharSequence) r.getClass().getMethod("getTitle").invoke(r);
            } catch (Throwable ignored) {
                // older ViewRootImpl: the class name below
            }
            String t = title != null ? title.toString() : "";
            if (t.startsWith("NavigationBar") || root.getClass().getName().endsWith("NavigationBarFrame")) {
                out.add(root);
            }
        }
        return out;
    }
}
