package dev.flexy.controlcenter;

/**
 * Added by a local patch. The Control Center's fit used fixed heights for all 8 grid rows (phone 845/805 pt, tablet
 * 806 pt; then hand-set to 6 rows). Now the height it needs follows the rows the first page really uses (lowest
 * module edge, 4..8), so the grid is as big as the screen allows on any phone, Flip/Fold cover or Fold inner screen,
 * from its size in dp.
 */
final class FitRows {
    /** One grid row in points: tile 68.43 + gap 14.99. */
    static final float ROW = 83.42f;
    static int rows = 6;

    private FitRows() {
    }

    /** Before ScreenFit.fit: counts the rows the first page's modules reach. */
    static void count(Object cc) {
        try {
            java.lang.reflect.Field f = cc.getClass().getDeclaredField("pages");
            f.setAccessible(true);
            java.util.List<?> pages = (java.util.List<?>) f.get(cc);
            if (pages == null || pages.isEmpty()) {
                return;
            }
            java.util.List<?> first = (java.util.List<?>) pages.get(0);
            int max = 0;
            for (Object m : first) {
                Class<?> mc = Class.forName("dev.flexy.controlcenter.Module", false, cc.getClass().getClassLoader());
                java.lang.reflect.Field r = field(mc, "row");
                java.lang.reflect.Field h = field(mc, "h");
                if (r != null && h != null) {
                    max = Math.max(max, r.getInt(m) + h.getInt(m));
                }
            }
            if (max > 0) {
                int n = Math.max(4, Math.min(8, max));
                if (n != rows) {
                    XLog.i("fit: the first page uses " + n + " grid rows");
                }
                rows = n;
            }
        } catch (Throwable th) {
            XLog.e("fit rows", th);
        }
    }

    /** A height need given for all 8 rows, less the rows not used. */
    static float need(float forEight) {
        return forEight - (8 - rows) * ROW;
    }

    private static java.lang.reflect.Field field(Class<?> c, String name) {
        for (; c != null; c = c.getSuperclass()) {
            try {
                java.lang.reflect.Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (NoSuchFieldException e) {
                // the superclass
            }
        }
        return null;
    }
}
