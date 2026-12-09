package dev.flexy.controlcenter;

import android.view.View;

/**
 * Fold (from the 2.73 Fold build, patch 34). On the Fold's inner screen the pop-over's touch hook (PopNotif.touch, on
 * NotificationShadeWindowView) measured a wrong column and took every touch while the notification center was up, so
 * the list could not scroll and an upward swipe closed the shade. It now leaves touches alone while the notification
 * center is shown.
 */
final class FoldTouch {
    private FoldTouch() {
    }

    private static java.lang.reflect.Field fSelf, fShown;

    static boolean ncShown() {
        try {
            if (fSelf == null) {
                Class<?> c = NotifCenter.class;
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
}
