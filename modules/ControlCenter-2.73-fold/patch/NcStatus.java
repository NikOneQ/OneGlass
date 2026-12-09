package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.view.View;

/**
 * Added by a local patch. The notification center drew its own small status (bars and a battery only); this draws the
 * Control Center's status row instead (carrier, network type, icons, percentage, battery), moved up to the status
 * bar's middle.
 */
final class NcStatus {
    private static StatusRow row;
    private static boolean failed;
    private static final int[] AT = new int[2];

    private NcStatus() {
    }

    static boolean draw(View nc, Canvas canvas, float alpha) {
        if (failed) {
            return false;
        }
        try {
            if (ControlCenter.splitState == 2) {
                // Sliding to the quick settings: this row leaves with the notification center (theirs comes in).
                alpha *= NotifCenter.ncShare();
            }
            alpha *= FingerSwitch.ncStatus();
            if (alpha <= 0.0f) {
                return true;
            }
            CCView cc = ControlCenter.current();
            if (cc == null || cc.pt() <= 0.0f) {
                return false;
            }
            if (row == null) {
                row = new StatusRow();
            }
            int id = nc.getResources().getIdentifier("status_bar_height", "dimen", "android");
            float bar = id != 0 ? nc.getResources().getDimensionPixelSize(id) : 0.0f;
            if (bar <= 0.0f) {
                bar = 16.0f * 2.0f * cc.pt();
            }
            // The row's centre (statusRowY, in the Control Center's coordinates) goes to the status bar's middle.
            nc.getLocationOnScreen(AT);
            float ncX = AT[0];
            float ncY = AT[1];
            cc.getLocationOnScreen(AT);
            float dx = AT[0] - ncX;
            float dy = (bar / 2.0f - ncY) - (cc.statusRowY() + AT[1] - ncY);
            // The row is laid out on the Control Center's grid. Where the notification center is much wider than
            // that grid (the Fold's inner screen: the Control Center is a column on the right), the left part
            // (carrier) goes to the notification column's left edge and the right part (icons) to its right edge.
            float pt = cc.pt();
            boolean land = cc.landscape();
            float gl = land ? cc.gridLeft() + 5.8f * pt : cc.sx(42.87f);
            float gr = land ? cc.gridRight() - 4.6f * pt : cc.sx(351.14f);
            float[] col = column(nc);
            if (col != null && (col[1] - col[0] > (gr - gl) * 1.25f || NcLayout.active(nc))) {
                float mid = (gl + gr) / 2.0f;
                int save = canvas.save();
                canvas.translate(col[0] - gl, dy);
                canvas.clipRect(-100000.0f, -100000.0f, mid, 100000.0f);
                row.draw(canvas, cc, alpha);
                canvas.restoreToCount(save);
                save = canvas.save();
                canvas.translate(col[1] - gr, dy);
                canvas.clipRect(mid, -100000.0f, 100000.0f, 100000.0f);
                row.draw(canvas, cc, alpha);
                canvas.restoreToCount(save);
                return true;
            }
            int save = canvas.save();
            canvas.translate(dx, dy);
            row.draw(canvas, cc, alpha);
            canvas.restoreToCount(save);
            return true;
        } catch (Throwable th) {
            failed = true;
            XLog.e("nc status row", th);
            return false;
        }
    }

    /** The notification column's left and right (the notification center's own coordinates), or null. */
    private static float[] column(View nc) {
        try {
            java.lang.reflect.Field l = nc.getClass().getDeclaredField("left");
            java.lang.reflect.Field r = nc.getClass().getDeclaredField("right");
            l.setAccessible(true);
            r.setAccessible(true);
            float a = l.getFloat(nc);
            float b = r.getFloat(nc);
            return b > a ? new float[] {a, b} : null;
        } catch (Throwable th) {
            return null;
        }
    }
}
