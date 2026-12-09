package dev.flexy.controlcenter;

import android.os.SystemClock;

/**
 * Added by a local patch. NotifCenter.hideOneUi rescans the shade for One UI's views to hide (header clock, date,
 * carrier, system icons…) only every 400 ms. After a slide back from the quick settings One UI shows its notification
 * header again, and it showed through the notification center's own clock for ~0.3 s until the next scan. For a
 * while after every split state change the scan now runs on every pre-draw, so a view is hidden before its first frame.
 */
final class NcGuard {
    private static final long FRESH_MS = 900L;
    private static int lastState = Integer.MIN_VALUE;
    private static long changedAt;
    private static java.lang.reflect.Field scannedAt;

    private NcGuard() {
    }

    /** At the start of NotifCenter.hideOneUi(boolean). */
    static void tick() {
        try {
            long now = SystemClock.uptimeMillis();
            int s = ControlCenter.splitState;
            if (s != lastState) {
                lastState = s;
                changedAt = now;
            }
            if (now - changedAt < FRESH_MS) {
                if (scannedAt == null) {
                    scannedAt = NotifCenter.class.getDeclaredField("scannedAt");
                    scannedAt.setAccessible(true);
                }
                scannedAt.setLong(null, 0L);
            }
        } catch (Throwable th) {
            XLog.e("nc guard", th);
        }
    }
}
