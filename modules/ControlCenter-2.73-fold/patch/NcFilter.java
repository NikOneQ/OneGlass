package dev.flexy.controlcenter;

import android.service.notification.StatusBarNotification;

import java.util.HashSet;
import java.util.Set;

/** Added by a local patch: notifications the notification center leaves out. */
final class NcFilter {
    /** Keys of ongoing (not clearable) notifications the user swiped away: hidden here while they stay ongoing. */
    private static final Set<String> swipedAway = new HashSet<>();
    /** Ongoing notifications being swiped right now (moved to swipedAway if the swipe completes). */
    private static final Set<String> swiping = new HashSet<>();

    private NcFilter() {
    }

    static boolean hide(StatusBarNotification sbn) {
        try {
            if (!sbn.isClearable() && swipedAway.contains(sbn.getKey())) {
                return true;
            }
            if (sbn.isClearable()) {
                swipedAway.remove(sbn.getKey());
            }
            // One UI's "N more notifications" card for silent ones (System UI, tag/channel INSIGNIFICANT).
            if (!"com.android.systemui".equals(sbn.getPackageName())) {
                return false;
            }
            String channel = sbn.getNotification().getChannelId();
            return "INSIGNIFICANT".equals(sbn.getTag()) || "INSIGNIFICANT".equals(channel);
        } catch (Throwable th) {
            return false;
        }
    }

    /**
     * At the start of NotifCenter.release(item, …): a notification Android won't let anyone clear (ongoing, foreground
     * service, …) can still be swiped away — it is marked clearable for this swipe and remembered, so the
     * notification center hides it once the swipe completes (cancelled() below); Android itself keeps it.
     */
    static void swiped(Object item) {
        try {
            java.lang.reflect.Field c = item.getClass().getDeclaredField("clearable");
            c.setAccessible(true);
            if (c.getBoolean(item)) {
                return;
            }
            java.lang.reflect.Field k = item.getClass().getDeclaredField("key");
            k.setAccessible(true);
            Object key = k.get(item);
            if (key instanceof String) {
                swiping.add((String) key);
                c.setBoolean(item, true);
            }
        } catch (Throwable th) {
            XLog.e("nc swipe ongoing", th);
        }
    }

    /** At the start of NotifCenter.cancel(key): the swipe went through. */
    static void cancelled(String key) {
        if (key != null && swiping.remove(key)) {
            swipedAway.add(key);
            systemClear(key);
        }
    }

    /**
     * Dismisses the notification the way One UI's shade does on a swipe: IStatusBarService.onNotificationClear
     * (System UI may call it; since Android 14 it clears ongoing notifications too, unless FLAG_NO_DISMISS). The
     * listener's cancel() ignores ongoing ones, so before this they came back after every System UI restart.
     */
    static void systemClear(String key) {
        try {
            String[] parts = key.split("\\|");
            if (parts.length < 2) {
                return;
            }
            int user = Integer.parseInt(parts[0]);
            String pkg = parts[1];
            Class<?> sm = Class.forName("android.os.ServiceManager");
            Object binder = sm.getMethod("getService", String.class).invoke(null, "statusbar");
            Class<?> stub = Class.forName("com.android.internal.statusbar.IStatusBarService$Stub");
            Object bar = stub.getMethod("asInterface", android.os.IBinder.class).invoke(null, binder);
            Class<?> nvClass = Class.forName("com.android.internal.statusbar.NotificationVisibility");
            Object nv = nvClass.getMethod("obtain", String.class, int.class, int.class, boolean.class)
                .invoke(null, key, 0, 1, true);
            for (java.lang.reflect.Method m : bar.getClass().getMethods()) {
                if (!m.getName().equals("onNotificationClear")) {
                    continue;
                }
                Class<?>[] t = m.getParameterTypes();
                Object[] args = new Object[t.length];
                int ints = 0;
                int strings = 0;
                for (int i = 0; i < t.length; i++) {
                    if (t[i] == String.class) {
                        args[i] = strings++ == 0 ? pkg : key;
                    } else if (t[i] == int.class) {
                        // userId, dismissalSurface (NotificationStats.DISMISSAL_SHADE = 3),
                        // dismissalSentiment (DISMISS_SENTIMENT_NEUTRAL = 1)
                        args[i] = ints == 0 ? user : ints == 1 ? 3 : 1;
                        ints++;
                    } else if (t[i] == nvClass) {
                        args[i] = nv;
                    } else if (t[i] == boolean.class) {
                        args[i] = Boolean.FALSE;
                    } else {
                        args[i] = null;
                    }
                }
                m.invoke(bar, args);
                XLog.i("notification center: cleared ongoing " + key);
                return;
            }
            XLog.i("notification center: no onNotificationClear");
        } catch (Throwable th) {
            XLog.e("nc clear ongoing", th);
        }
    }
}
