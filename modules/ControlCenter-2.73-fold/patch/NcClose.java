package dev.flexy.controlcenter;

import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;

/**
 * Added by a local patch. The notification center scrolled its list on an upward swipe until the list's end and only
 * then passed the gesture on to One UI (late, with a new down mid-swipe: a lag, and sometimes a tap on the hidden
 * One UI notification under the finger, such as the media player). Now, once a vertical swipe is decided: a fast
 * upward swipe closes the shade at once; a slow one scrolls the list if it can, else closes the shade. Downward is
 * left as it was.
 */
final class NcClose {
    private static final int MODE_SCROLL = 1;
    private static final int MODE_DONE = 5;

    private NcClose() {
    }

    /**
     * A downward swipe that wouldn't scroll the list (it used to go to One UI, which closed the shade): on a stack it
     * opens the stack, on a card it expands the card (as a tap and a long press do), elsewhere it does nothing.
     */
    private static int down(View nc, int mode, MotionEvent ev) {
        if (mode == MODE_SCROLL) {
            return mode;
        }
        try {
            Object row = field(nc, "downRow");
            if (row != null) {
                int type = ((Integer) field(row, "type")).intValue();
                if (type == 4) {
                    Object stack = field(row, "stackId");
                    @SuppressWarnings("unchecked")
                    java.util.Set<Object> open = (java.util.Set<Object>) field(nc, "openStacks");
                    if (stack != null && open != null
                        && !NcPull.start(nc, ev, (String) stack, (String) field(row, "key"), null)) {
                        open.add(stack);
                    }
                } else if (type == 3) {
                    Object item = field(row, "item");
                    Object key = item != null ? field(item, "key") : null;
                    @SuppressWarnings("unchecked")
                    java.util.Set<Object> expanded = (java.util.Set<Object>) field(nc, "expanded");
                    if (key != null && expanded != null && !expanded.contains(key)) {
                        // Start the card's height spring from its present height, so it grows open (the rows
                        // below follow with their own position springs).
                        Object h = field(item, "h");
                        @SuppressWarnings("unchecked")
                        java.util.Map<Object, float[]> grow = (java.util.Map<Object, float[]>) field(nc, "grow");
                        if (h instanceof Float && grow != null) {
                            grow.put(key, new float[] {((Float) h).floatValue(), 0.0f, 1.0f, 0.0f});
                        }
                        if (!NcPull.start(nc, ev, null, null, (String) key)) {
                            expanded.add(key);
                        }
                    }
                }
                if (type == 3 || type == 4) {
                    // (When NcPull took it, it already laid the rows out; this is harmless.)
                    java.lang.reflect.Field laid = nc.getClass().getDeclaredField("laidOut");
                    laid.setAccessible(true);
                    laid.setBoolean(nc, false);
                    nc.performHapticFeedback(4);
                    nc.invalidate();
                }
            }
        } catch (Throwable th) {
            XLog.e("nc down", th);
        }
        return MODE_DONE;
    }

    private static Object field(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try {
                java.lang.reflect.Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(o);
            } catch (NoSuchFieldException e) {
                c = c.getSuperclass();
            }
        }
        return null;
    }

    static int vertical(View nc, MotionEvent event, int mode) {
        try {
            java.lang.reflect.Field downF = nc.getClass().getDeclaredField("downY");
            downF.setAccessible(true);
            float dy = event.getY() - downF.getFloat(nc);
            if (dy >= 0.0f) {
                return down(nc, mode, event);
            }
            // While the list can scroll up the swipe only scrolls it (its fling stops at the end); the shade closes
            // on a swipe that starts with the list already at its end.
            if (mode == MODE_SCROLL) {
                // The fling stops on a whole pixel (109.0 of 109.14): within 2 px of the end counts as the end.
                Object sy = field(nc, "scrollY");
                Object ms = field(nc, "maxScroll");
                boolean atEnd = sy instanceof Float && ms instanceof Float
                    && ((Float) ms).floatValue() - ((Float) sy).floatValue() < 2.0f;
                if (!atEnd) {
                    return mode;
                }
            }
            Object sbm = nc.getContext().getSystemService("statusbar");
            sbm.getClass().getMethod("collapsePanels").invoke(sbm);
            return MODE_DONE;
        } catch (Throwable th) {
            XLog.e("nc close", th);
            return mode;
        }
    }
}
