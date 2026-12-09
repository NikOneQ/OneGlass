package dev.flexy.controlcenter;

import android.view.View;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;

/**
 * 3.09. Accidental app launches while swiping in the notification center: a gesture the cards don't take (a
 * diagonal swipe, down at the top of the list, sideways on empty space) is handed to One UI as a fresh touch at the
 * finger (NotifCenter.route, passOn). Under the notification center lies One UI's own (hidden) notification list:
 * when the finger then barely moved, One UI took it for a tap on its hidden notification under the finger and
 * opened the app. While the notification center is shown One UI's notification clicks
 * (NotificationClicker.onClick) are dropped; the notification center opens its notifications itself
 * (ActivityStarter / PendingIntent), not through it.
 */
final class NcTapGuard {
    private static final String CLICKER = "com.android.systemui.statusbar.notification.NotificationClicker";
    private static long lastLog;

    private NcTapGuard() {
    }

    /** From NotifCenter.installHooks. */
    static void install(ClassLoader cl) {
        try {
            Class<?> c = Class.forName(CLICKER, false, cl);
            int n = XposedBridge.hookAllMethods(c, "onClick", new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (FoldTouch.ncShown()) {
                            p.setResult(null);
                            long now = android.os.SystemClock.uptimeMillis();
                            if (now - lastLog > 2000L) {
                                lastLog = now;
                                XLog.i("notification center: One UI's click on its hidden notification dropped");
                            }
                        }
                    } catch (Throwable t) {
                        XLog.e("notification center: tap guard", t);
                    }
                }
            }).size();
            XLog.i("notification center: tap guard " + n + " hooks");
        } catch (Throwable t) {
            XLog.e("notification center: no " + CLICKER, t);
        }
    }
}
