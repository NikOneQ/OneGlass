package dev.flexy.controlcenter;

import android.app.Activity;
import android.content.SharedPreferences;
import android.view.MotionEvent;
import android.view.View;

/**
 * Added by a local patch. On big screens (the Fold's inner screen, tablets: shortest side ≥ 600 dp) the notification
 * center can be a column on the left, the mirror of One UI's quick settings column on the right, instead of filling
 * the screen. Settings app: section "Уведомления", switch "Колонкой слева" (pref nc_column → bit 16 of ios_motion).
 */
final class NcLayout implements GlassToggle.Listener {
    static final int BIT = 1 << 16;
    static volatile boolean column;
    /** The current touch started outside the column: NotifCenter.rowAt finds no row (a tap closes the shade). */
    static boolean outside;

    private final Activity activity;

    private NcLayout(Activity activity) {
        this.activity = activity;
    }

    // ---- transport ----

    static int pack(SharedPreferences p) {
        return p.getInt("nc_column", 0) != 0 ? BIT : 0;
    }

    static void unpack(int raw) {
        boolean c = (raw & BIT) != 0;
        if (c != column) {
            column = c;
            relayout();
        }
    }

    // ---- System UI ----

    /** Column mode applies here: the setting is on and the screen is tablet-sized. */
    static boolean active(View nc) {
        return column && bigScreen(nc);
    }

    /** A tablet-sized screen (shortest side ≥ 600 dp, or squarish ≥ 520 dp): the Fold's inner screen. */
    static boolean bigScreen(View nc) {
        if (nc == null) {
            return false;
        }
        try {
            android.graphics.Point p = new android.graphics.Point();
            nc.getDisplay().getRealSize(p);
            float d = nc.getResources().getDisplayMetrics().density;
            float min = Math.min(p.x, p.y);
            float sw = min / d;
            return sw >= 600.0f || (min / Math.max(p.x, p.y) >= 0.72f && sw >= 520.0f);
        } catch (Throwable th) {
            return false;
        }
    }

    /** CCView.drawSafely's full-screen dim: 0 while sliding between the panels in the column layout (it moved with
     *  the Control Center and uncovered the screen; FixedBackdrop's screen-fixed 45 % dims instead). */
    static float ccDim(float dim) {
        View cc = ControlCenter.current();
        if (cc != null && bigScreen(cc)) {
            follow((CCView) cc);
        }
        if (!column || !columnHere(cc)) {
            if (ControlCenter.expansion > 0.0f && flatHere(cc)) {
                hideOneUiOnly(cc);
            }
            return dim;
        }
        if (ControlCenter.expansion > 0.0f) {
            hideOneUiOnly(cc);
        }
        if (ControlCenter.splitState == 2) {
            return 0.0f;
        }
        // its own slide to the notifications fades the dim with the page: kept at the open value instead
        return ControlCenter.expansion >= 0.99f ? Math.max(dim, 0.45f) : dim;
    }

    /** NotifCenter.dimShare (the Control Center's dim × its page share): held at 1 in the column layout while the
     *  shade is open and One UI isn't sliding — its own slide to the notifications faded the dim (a flash). */
    static boolean holdCcDim() {
        View cc = ControlCenter.current();
        if (cc != null && bigScreen(cc)) {
            follow((CCView) cc);
        }
        if (!column || !columnHere(cc)) {
            return false;
        }
        if (ControlCenter.expansion > 0.0f) {
            hideOneUiOnly(cc);
        }
        return ControlCenter.splitState != 2 && ControlCenter.expansion >= 0.99f;
    }

    // ---- quick settings → notifications: the column comes in from the left with the finger ----

    /** 0..1 while the Control Center slides out by itself toward the notifications (its page share), else 0. */
    static float followProgress;
    private static boolean following;

    private static void follow(CCView cc) {
        if (true) {
            // no side slide: the notifications open as on a normal pull (cards from the top) at the switch; the
            // band sliding in with the finger showed as a white strip
            return;
        }
        try {
            View nc = nc();
            if (nc == null) {
                return;
            }
            float prog = 0.0f;
            if (ControlCenter.splitState == 0 && ControlCenter.expansion >= 0.99f) {
                // pageShare = 1 - damping × swipe / width: undo the damping to get the column's own travel, and
                // compare it with the way out (from the column's left edge to the screen's right edge)
                float w = Math.max(1.0f, cc.getWidth());
                float swipePx = (1.0f - cc.pageShare()) / damping(cc) * w;
                float way = Math.max(1.0f, w - (ccFrameLeft(cc)));
                prog = Math.max(0.0f, Math.min(1.0f, swipePx / way));
            }
            if (prog > 0.01f) {
                followProgress = prog;
                if (!following) {
                    following = true;
                    java.lang.reflect.Method show = nc.getClass().getDeclaredMethod("show", boolean.class, float.class);
                    show.setAccessible(true);
                    show.invoke(nc, true, 1.0f);
                }
                float travel;
                if (active(nc)) {
                    travel = mirror(nc)[2] + 44.0f * get(nc, "u");
                } else {
                    travel = nc.getWidth();
                }
                nc.setTranslationX(-(1.0f - prog) * travel);
                nc.invalidate();
            } else if (following) {
                following = false;
                followProgress = 0.0f;
                nc.setTranslationX(0.0f);
                if (ControlCenter.splitState == 0) {
                    // let go short of the switch: the notification center goes away again
                    java.lang.reflect.Method show = nc.getClass().getDeclaredMethod("show", boolean.class, float.class);
                    show.setAccessible(true);
                    show.invoke(nc, false, 1.0f);
                }
            }
        } catch (Throwable th) {
            XLog.e("nc column follow", th);
        }
    }

    private static float dampingV = -1.0f;

    private static float damping(CCView cc) {
        if (dampingV < 0.0f) {
            try {
                java.lang.reflect.Field f = cc.getClass().getDeclaredField("COL_ACT_DAMPING");
                f.setAccessible(true);
                dampingV = f.getFloat(null);
            } catch (Throwable th) {
                dampingV = 1.0f;
            }
            if (dampingV <= 0.0f) {
                dampingV = 1.0f;
            }
        }
        return dampingV;
    }

    private static float ccFrameLeft(CCView cc) {
        try {
            java.lang.reflect.Field fx = cc.getClass().getDeclaredField("frameX");
            fx.setAccessible(true);
            return fx.getFloat(cc);
        } catch (Throwable th) {
            return cc.getWidth() * 0.5f;
        }
    }

    /** At the split state change to the notifications: the follow ends where it is (the column is in place). */
    static void followDone() {
        following = false;
        followProgress = 0.0f;
        final View nc = nc();
        if (nc == null) {
            return;
        }
        nc.setTranslationX(0.0f);
        // shown early (by the follow, in the quick settings' state) it skipped what a show in the notifications'
        // state sets up, and its content stayed hidden: shown again now, as a normal open does
        Runnable reshow = () -> {
            try {
                java.lang.reflect.Method show = nc.getClass().getDeclaredMethod("show", boolean.class, float.class);
                show.setAccessible(true);
                // the band's capture is kept (onShow would drop it and take a new one: the band went missing for
                // the capture's time — a flash)
                android.graphics.Bitmap keep = band;
                long keepAt = bandAt;
                // only "not shown" (a full hide gave One UI's hidden views back for a frame: a flash)
                java.lang.reflect.Field shown = nc.getClass().getDeclaredField("shown");
                shown.setAccessible(true);
                shown.setBoolean(nc, false);
                show.invoke(nc, true, 1.0f);
                if (keep != null && band == null) {
                    band = keep;
                    bandAt = keepAt;
                }
            } catch (Throwable th) {
                XLog.e("nc column follow done", th);
            }
        };
        reshow.run();
    }

    /** FixedBackdrop.update (every split state change): at the switch to the notifications the follow ends and the
     *  Control Center hides in the same frame (it stayed for a few frames: dims doubled, a dark blink). */
    static void onSplit(int state) {
        FingerSwitch.onSplit(state);
        if (state == 0) {
            NcSwitch.replayOpen();
        }
        if (state != 1 || !column) {
            return;
        }
        View nc = nc();
        if (nc == null || !active(nc)) {
            return;
        }
        if (following) {
            followDone();
        }
        View cc = ControlCenter.current();
        if (cc != null && cc.getVisibility() == View.VISIBLE) {
            if (!CC_ALPHA.containsKey(cc)) {
                CC_ALPHA.put(cc, cc.getAlpha());
            }
            cc.setAlpha(0.0f);
        }
    }

    /** CCView's scrim (drawn while its band capture hasn't appeared): off during One UI's slide in the column
     *  layout — it covered the whole screen there, darker than either panel (only in that direction). */
    static int scrimAlpha(int alpha) {
        return column && ControlCenter.splitState == 2 && columnHere(ControlCenter.current()) ? 0 : alpha;
    }

    /** FixedBackdrop: the column layout is on for this screen (it then dims between the panels). */
    static boolean columnHere(View any) {
        return column && any != null && active(any);
    }

    /** NotifCenter's unit in column mode: the Control Center's own (CCView.pt), so cards and tiles match. */
    static float unit(View nc, float u) {
        if (!active(nc)) {
            return u;
        }
        try {
            CCView cc = ControlCenter.current();
            if (cc != null && cc.pt() > 0.0f) {
                return cc.pt();
            }
            android.graphics.Point p = new android.graphics.Point();
            nc.getDisplay().getRealSize(p);
            return Math.min(u, Math.min(p.x, p.y) * 0.42f / 318.69f);
        } catch (Throwable th) {
            return u;
        }
    }

    /** The quick settings column mirrored to the left: {grid left, grid right, frame right} in NotifCenter's x. */
    static float[] mirror(View nc) {
        float w = nc.getWidth();
        try {
            CCView cc = ControlCenter.current();
            if (cc != null && cc.pt() > 0.0f && cc.getWidth() > 0) {
                int[] at = new int[2];
                int[] me = new int[2];
                cc.getLocationOnScreen(at);
                nc.getLocationOnScreen(me);
                float dx = at[0] - me[0];
                float gl = dx + cc.gridLeft();
                float gr = dx + cc.gridRight();
                java.lang.reflect.Field fx = cc.getClass().getDeclaredField("frameX");
                fx.setAccessible(true);
                float frameL = dx + fx.getFloat(cc);
                if (gr > gl) {
                    return new float[] {w - gr, w - gl, w - frameL};
                }
            }
        } catch (Throwable th) {
            // the fallback below
        }
        float u = 1.0f;
        try {
            u = get(nc, "u");
        } catch (Throwable ignored) {
            // 1
        }
        float l = (14.9f + 37.15f) * u;
        return new float[] {l, l + 318.69f * u, (14.9f + 393.0f) * u};
    }

    /** After NotifCenter.layoutRows set left/cw/right: the column where the quick settings' grid is, mirrored. */
    static void place(View nc) {
        if (!active(nc)) {
            return;
        }
        try {
            float[] m = mirror(nc);
            set(nc, "cw", m[1] - m[0]);
            set(nc, "left", m[0]);
            set(nc, "right", m[1]);
        } catch (Throwable th) {
            XLog.e("nc column", th);
        }
    }

    /** The notification center is up as a column (not sliding, the Control Center not shown). */
    static boolean up() {
        if (!column || ControlCenter.splitState != 1 || !NcScale.ncShown()) {
            return false;
        }
        View nc = nc();
        return nc != null && active(nc);
    }

    /** SystemBlur.write: no window blur behind the column (the band below blurs, as the quick settings' does). */
    static float windowBlur(float radius) {
        return shadeOpen() ? 0.0f : radius;
    }

    /** The column layout with the shade open, in any state (notifications, quick settings, sliding between):
     *  One UI's window blur and tint stay off (during its slide they came back and darkened the screen). */
    static boolean shadeOpen() {
        if (ControlCenter.expansion <= 0.0f) {
            return false;
        }
        View nc = nc();
        // full-screen layout too (big screens): the notifications' backdrop is the quick settings' flat dim, One
        // UI's blur (and its first-open stand-in: the wallpaper, blue) stays off
        return nc != null && bigScreen(nc);
    }

    /** The full-screen notification layout on a big screen: its backdrop is a flat dim, as left of the Control
     *  Center's band (no jump at the switch between the panels). */
    static boolean flatHere(View nc) {
        return !column && nc != null && bigScreen(nc);
    }

    private static boolean flatUp() {
        View nc = nc();
        return flatHere(nc) && ControlCenter.splitState == 1 && NcScale.ncShown();
    }

    /** SystemBlur.onBuilder (One UI 9 tint): with the column up, the amounts are 0 (no tint over the screen; the
     *  band's own dims darken, as for the quick settings). */
    static Object[] tintArgs(Object[] args) {
        if (args == null || args.length == 0 || !shadeOpen() || !(args[0] instanceof Float[])) {
            return args;
        }
        Object[] out = args.clone();
        Float[] a = ((Float[]) args[0]).clone();
        java.util.Arrays.fill(a, 0.0f);
        out[0] = a;
        return out;
    }

    // ---- the band: a blurred capture behind the column, feathered on its right (BackdropPainter.drawBand's look) ----

    private static android.graphics.Bitmap band;
    private static long bandAt;
    private static final android.graphics.Paint BAND = new android.graphics.Paint(android.graphics.Paint.FILTER_BITMAP_FLAG);
    private static final android.graphics.Paint MASK = new android.graphics.Paint();
    private static final android.graphics.Matrix M = new android.graphics.Matrix();
    private static final android.graphics.Paint DIM = new android.graphics.Paint();
    private static android.graphics.RenderNode node;
    static int dcount;

    /** NotifCenter.show, live blur: capture the screen like the capture mode does (for the band). */
    /** The dim outside the band (tunable: settings put global cc_nc_outer 0..1, read at each show). */
    private static float outerDim = 0.45f;
    private static float bandDim = 0.45f;

    static void onShow(View nc) {
        // the last capture stays until the new one lands (the band went missing for the capture's time)
        if (column && active(nc) && ControlCenter.splitState == 1) {
            View cc = ControlCenter.current();
            if (cc != null && cc.getVisibility() == View.VISIBLE) {
                if (!CC_ALPHA.containsKey(cc)) {
                    CC_ALPHA.put(cc, cc.getAlpha());
                }
                cc.setAlpha(0.0f);
            }
        }
        try {
            android.content.ContentResolver cr = nc.getContext().getContentResolver();
            outerDim = android.provider.Settings.Global.getFloat(cr, "cc_nc_outer", 0.45f);
            bandDim = android.provider.Settings.Global.getFloat(cr, "cc_nc_band", 0.45f);
        } catch (Throwable th) {
            // defaults
        }
        if (!column || !active(nc)) {
            return;
        }
        try {
            java.lang.reflect.Method c = nc.getClass().getDeclaredMethod("capture");
            c.setAccessible(true);
            c.invoke(nc);
        } catch (Throwable th) {
            XLog.e("nc column capture", th);
        }
    }

    /** First in NotifCenter.drawBackdrop (after the slide check): takes the capture and draws the band and the
     *  dims (as BackdropPainter.drawBand); true = the notification center's own backdrop is skipped. */
    private static long flatShownAt;

    /** FingerSwitch's re-show at the switch to the notifications is not a new open: the capture stays. */
    static void keepFlat(View nc) {
        try {
            java.lang.reflect.Field sa = nc.getClass().getDeclaredField("shownAt");
            sa.setAccessible(true);
            flatShownAt = sa.getLong(nc);
        } catch (Throwable th) {
            // a new capture then
        }
    }
    private static android.graphics.RenderNode flatNode;

    /**
     * The full-screen notifications' backdrop on a big screen: the quick settings' band look over the whole screen
     * (the screen's capture blurred, 45 % darker and 18 % more), as one opaque layer whose opacity follows the shade
     * (and the finger while switching: share) — fading over whatever the Control Center draws underneath, so no
     * jump or blink. Before the capture lands (first ~100 ms of an open) the dims alone.
     */
    private static void drawFlat(View nc, android.graphics.Canvas canvas, float share) {
        hideOneUiOnly(nc);
        if (ControlCenter.splitState == 1 || FingerSwitch.waiting()) {
            View cc = ControlCenter.current();
            if (cc != null && cc.getVisibility() == View.VISIBLE && !FingerSwitch.active()) {
                if (!CC_ALPHA.containsKey(cc)) {
                    CC_ALPHA.put(cc, cc.getAlpha());
                }
                if (cc.getAlpha() != 0.0f) {
                    cc.setAlpha(0.0f);
                }
            }
        }
        try {
            // a new open: the last open's capture would show the old screen
            java.lang.reflect.Field sa = nc.getClass().getDeclaredField("shownAt");
            sa.setAccessible(true);
            long shownAt = sa.getLong(nc);
            if (shownAt != flatShownAt) {
                flatShownAt = shownAt;
                band = null;
                java.lang.reflect.Field lv = nc.getClass().getDeclaredField("live");
                lv.setAccessible(true);
                if (lv.getBoolean(nc)) {
                    // the system-blur mode doesn't capture: asked here (the backdrop is ours now)
                    java.lang.reflect.Method cap = nc.getClass().getDeclaredMethod("capture");
                    cap.setAccessible(true);
                    cap.invoke(nc);
                }
            }
            java.lang.reflect.Field ff = nc.getClass().getDeclaredField("bdFull");
            ff.setAccessible(true);
            android.graphics.Bitmap full = (android.graphics.Bitmap) ff.get(nc);
            if (full != null) {
                boolean had = band != null;
                band = full;
                bandAt = had ? 0L : android.os.SystemClock.uptimeMillis();
                ff.set(nc, null);
                for (String n : new String[] {"bdMid", "bdSharp"}) {
                    java.lang.reflect.Field f = nc.getClass().getDeclaredField(n);
                    f.setAccessible(true);
                    f.set(nc, null);
                }
            }
        } catch (Throwable th) {
            XLog.e("nc flat capture", th);
        }
        float a = Math.max(0.0f, Math.min(1.0f, SystemBlur.dimDrive(ControlCenter.expansion))) * share;
        if (a <= 0.003f) {
            return;
        }
        int w = nc.getWidth();
        int h = nc.getHeight();
        android.graphics.Bitmap b = band;
        float fade = b == null ? 0.0f : Math.min(1.0f, (android.os.SystemClock.uptimeMillis() - bandAt) / 120.0f);
        if (b != null && fade < 1.0f) {
            nc.postInvalidateOnAnimation();
        }
        int save = canvas.saveLayerAlpha(0.0f, 0.0f, w, h, Math.round(255.0f * a));
        try {
            if (b != null && fade > 0.0f) {
                int[] me = new int[2];
                nc.getLocationOnScreen(me);
                android.graphics.Point p = new android.graphics.Point();
                nc.getDisplay().getRealSize(p);
                M.setScale(p.x / (float) b.getWidth(), p.y / (float) b.getHeight());
                M.postTranslate(-me[0], -me[1]);
                BAND.setAlpha(Math.round(255.0f * fade));
                if (canvas.isHardwareAccelerated()) {
                    if (flatNode == null) {
                        flatNode = new android.graphics.RenderNode("ncFlat");
                    }
                    flatNode.setPosition(0, 0, Math.max(1, w), Math.max(1, h));
                    float r = 10.0f * get(nc, "u");
                    flatNode.setRenderEffect(android.graphics.RenderEffect.createBlurEffect(r, r,
                        android.graphics.Shader.TileMode.CLAMP));
                    android.graphics.RecordingCanvas rc = flatNode.beginRecording(Math.max(1, w), Math.max(1, h));
                    try {
                        rc.drawBitmap(b, M, BAND);
                    } finally {
                        flatNode.endRecording();
                    }
                    canvas.drawRenderNode(flatNode);
                } else {
                    canvas.drawBitmap(b, M, BAND);
                }
            }
            // 45 % everywhere (as outside the quick settings' band), 18 % more over the capture (as in the band)
            DIM.setShader(null);
            DIM.setColor(0xff000000);
            float dim = 1.0f - 0.55f * (1.0f - 0.18f * fade);
            DIM.setAlpha(Math.round(255.0f * dim));
            canvas.drawRect(0.0f, 0.0f, w, h, DIM);
        } catch (Throwable th) {
            XLog.e("nc flat", th);
        } finally {
            canvas.restoreToCount(save);
        }
    }

    private static android.graphics.RenderNode switchNode;

    /**
     * Column layout while FingerSwitch runs: the notifications' band (capture blurred, 18 % and the band's 45 %
     * darker, feathered on its right) as ONE layer at the finger's share, drawn over the Control Center (its 45 %
     * everywhere, its own band fading the other way: FingerSwitch.band). At share 1 that is exactly the column's
     * finished look, inside the band and in its feather; outside it the Control Center's 45 % is the column's outer
     * dim — once its view is hidden (the switch done) the outer dim is drawn here.
     */
    private static void drawColumnSwitch(View nc, android.graphics.Canvas canvas, float share) {
        try {
            java.lang.reflect.Field ff = nc.getClass().getDeclaredField("bdFull");
            ff.setAccessible(true);
            android.graphics.Bitmap full = (android.graphics.Bitmap) ff.get(nc);
            if (full != null) {
                boolean had = band != null;
                band = full;
                bandAt = had ? 0L : android.os.SystemClock.uptimeMillis();
                ff.set(nc, null);
                for (String n : new String[] {"bdMid", "bdSharp"}) {
                    java.lang.reflect.Field f = nc.getClass().getDeclaredField(n);
                    f.setAccessible(true);
                    f.set(nc, null);
                }
            }
            hideOneUiCard(nc);
            hideOneUiOnly(nc);
            float a = Math.max(0.0f, Math.min(1.0f, SystemBlur.dimDrive(ControlCenter.expansion)));
            int w = nc.getWidth();
            int h = nc.getHeight();
            View ccNow = ControlCenter.current();
            boolean ccStill = ccNow != null && ccNow.isShown() && ccNow.getAlpha() > 0.01f;
            float u = get(nc, "u");
            float edge = mirror(nc)[2];
            float feather = 44.0f * u;
            float right = Math.min(w, edge + feather);
            android.graphics.Bitmap b = band;
            float fade = b == null ? 0.0f : Math.min(1.0f, (android.os.SystemClock.uptimeMillis() - bandAt) / 120.0f);
            if (b != null && fade < 1.0f) {
                nc.postInvalidateOnAnimation();
            }
            float sa = share * a;
            if (sa > 0.003f && b != null && fade > 0.0f) {
                // the column's finished look rendered whole from the capture (the screen sharp outside the band,
                // blurred inside it, 18 % more in the band, 45 % everywhere) as one opaque layer at the finger's
                // share: it covers whatever the quick settings show (One UI's blurred band included)
                int save = canvas.saveLayerAlpha(0.0f, 0.0f, w, h, Math.round(255.0f * sa));
                int[] me = new int[2];
                nc.getLocationOnScreen(me);
                android.graphics.Point p = new android.graphics.Point();
                nc.getDisplay().getRealSize(p);
                M.setScale(p.x / (float) b.getWidth(), p.y / (float) b.getHeight());
                M.postTranslate(-me[0], -me[1]);
                BAND.setAlpha(255);
                canvas.drawBitmap(b, M, BAND);
                int inner = canvas.saveLayer(0.0f, 0.0f, right, h, null);
                if (canvas.isHardwareAccelerated()) {
                    if (switchNode == null) {
                        switchNode = new android.graphics.RenderNode("ncBandSwitch");
                    }
                    int nw = Math.max(1, Math.round(right));
                    switchNode.setPosition(0, 0, nw, Math.max(1, h));
                    float r = 10.0f * u;
                    switchNode.setRenderEffect(android.graphics.RenderEffect.createBlurEffect(r, r,
                        android.graphics.Shader.TileMode.CLAMP));
                    android.graphics.RecordingCanvas rc = switchNode.beginRecording(nw, Math.max(1, h));
                    try {
                        rc.drawBitmap(b, M, BAND);
                    } finally {
                        switchNode.endRecording();
                    }
                    canvas.drawRenderNode(switchNode);
                } else {
                    canvas.drawBitmap(b, M, BAND);
                }
                DIM.setShader(null);
                DIM.setColor(0xff000000);
                DIM.setAlpha(Math.round(255.0f * 0.18f));
                canvas.drawRect(0.0f, 0.0f, right, h, DIM);
                MASK.setShader(new android.graphics.LinearGradient(edge, 0.0f, edge + feather, 0.0f, 0xff000000,
                    0x00000000, android.graphics.Shader.TileMode.CLAMP));
                MASK.setXfermode(new android.graphics.PorterDuffXfermode(android.graphics.PorterDuff.Mode.DST_IN));
                canvas.drawRect(edge, 0.0f, right, h, MASK);
                canvas.restoreToCount(inner);
                DIM.setAlpha(Math.round(255.0f * bandDim));
                canvas.drawRect(0.0f, 0.0f, right, h, DIM);
                DIM.setAlpha(Math.round(255.0f * outerDim));
                canvas.drawRect(right, 0.0f, w, h, DIM);
                canvas.restoreToCount(save);
                // the capture lands ~0.1 s after the start: it fades in
                if (fade < 1.0f) {
                    nc.postInvalidateOnAnimation();
                }
            } else if (sa > 0.003f) {
                // no capture yet: the band's dims only
                int save = canvas.saveLayerAlpha(0.0f, 0.0f, right, h, Math.round(255.0f * sa));
                DIM.setShader(null);
                DIM.setColor(0xff000000);
                DIM.setAlpha(Math.round(255.0f * bandDim));
                canvas.drawRect(0.0f, 0.0f, right, h, DIM);
                MASK.setShader(new android.graphics.LinearGradient(edge, 0.0f, edge + feather, 0.0f, 0xff000000,
                    0x00000000, android.graphics.Shader.TileMode.CLAMP));
                MASK.setXfermode(new android.graphics.PorterDuffXfermode(android.graphics.PorterDuff.Mode.DST_IN));
                canvas.drawRect(edge, 0.0f, right, h, MASK);
                canvas.restoreToCount(save);
                if (!ccStill && a > 0.003f) {
                    DIM.setAlpha(Math.round(255.0f * outerDim * a));
                    canvas.drawRect(right, 0.0f, w, h, DIM);
                }
            }
        } catch (Throwable th) {
            XLog.e("nc column switch", th);
        }
    }

    static boolean drawBand(View nc, android.graphics.Canvas canvas, float t) {
        if (flatHere(nc)) {
            // the full-screen layout: its backdrop fades with the finger over the Control Center's (one layer)
            drawFlat(nc, canvas, FingerSwitch.active() ? FingerSwitch.ncBackdrop() : 1.0f);
            return true;
        }
        if (FingerSwitch.active() && column && active(nc)) {
            // the column layout: its band comes (goes) with the finger over the Control Center's dim
            drawColumnSwitch(nc, canvas, FingerSwitch.ncBackdrop());
            return true;
        }
        if (FingerSwitch.cardsOnly()) {
            // both panels are up while the finger switches them: the cards only, over the Control Center's dim
            return true;
        }
        if (ControlCenter.splitState == 1 && following) {
            followDone();
        }
        if (!column || !active(nc)) {
            return false;
        }
        try {
            java.lang.reflect.Field ff = nc.getClass().getDeclaredField("bdFull");
            ff.setAccessible(true);
            android.graphics.Bitmap full = (android.graphics.Bitmap) ff.get(nc);
            if (full != null) {
                boolean had = band != null;
                try {
                    android.content.ContentResolver cr = nc.getContext().getContentResolver();
                    outerDim = android.provider.Settings.Global.getFloat(cr, "cc_nc_outer", 0.45f);
                    bandDim = android.provider.Settings.Global.getFloat(cr, "cc_nc_band", 0.45f);
                } catch (Throwable th) {
                    // defaults
                }
                // ours now: NotifCenter would draw it across the whole screen
                band = full;
                // replacing a shown band: no fade from nothing
                bandAt = had ? 0L : android.os.SystemClock.uptimeMillis();
                ff.set(nc, null);
                for (String n : new String[] {"bdMid", "bdSharp"}) {
                    java.lang.reflect.Field f = nc.getClass().getDeclaredField(n);
                    f.setAccessible(true);
                    f.set(nc, null);
                }
            }
            android.graphics.Bitmap b = band;
            // the dims don't wait for the capture (the screen flashed between the panels); with the shade already
            // open (coming from the quick settings) they are there at once
            // as the Control Center: the dims follow how far the shade is pulled (SystemBlur.dimDrive), not a timer
            float a = Math.max(0.0f, Math.min(1.0f, SystemBlur.dimDrive(ControlCenter.expansion)));
            boolean followingNow = ControlCenter.splitState == 0 && followProgress > 0.0f;
            float fade = b == null ? 0.0f : Math.min(1.0f, (android.os.SystemClock.uptimeMillis() - bandAt) / 120.0f);
            if (fade < 1.0f) {
                nc.postInvalidateOnAnimation();
            }
            if (a <= 0.003f) {
                return true;
            }
            float u = get(nc, "u");
            float edge = mirror(nc)[2];
            float feather = 44.0f * u;
            int h = nc.getHeight();
            int[] me = new int[2];
            nc.getLocationOnScreen(me);
            android.graphics.Point p = new android.graphics.Point();
            nc.getDisplay().getRealSize(p);
            int w = nc.getWidth();
            hideOneUiCard(nc);
            hideOneUiBackdrop(nc);
            // as the quick settings: the whole screen 45 % darker, the band blurred and 18 % darker still
            DIM.setShader(null);
            DIM.setColor(0xff000000);
            int save = canvas.saveLayer(0.0f, 0.0f, edge + feather, h, null);
            if (b != null) {
            M.setScale(p.x / (float) b.getWidth(), p.y / (float) b.getHeight());
            M.postTranslate(-me[0], -me[1]);
            BAND.setAlpha(Math.round(255.0f * a * fade * (followingNow ? followProgress : 1.0f)));
            if (canvas.isHardwareAccelerated()) {
                if (node == null) {
                    node = new android.graphics.RenderNode("ncBand");
                }
                int nw = Math.max(1, Math.round(edge + feather));
                node.setPosition(0, 0, nw, Math.max(1, h));
                float r = 10.0f * u;
                node.setRenderEffect(android.graphics.RenderEffect.createBlurEffect(r, r,
                    android.graphics.Shader.TileMode.CLAMP));
                android.graphics.RecordingCanvas rc = node.beginRecording(nw, Math.max(1, h));
                try {
                    rc.drawBitmap(b, M, BAND);
                } finally {
                    node.endRecording();
                }
                canvas.drawRenderNode(node);
            } else {
                canvas.drawBitmap(b, M, BAND);
            }
            }
            DIM.setAlpha(followingNow ? 0 : Math.round(255.0f * 0.18f * a * fade));
            canvas.drawRect(0.0f, 0.0f, edge + feather, h, DIM);
            MASK.setShader(new android.graphics.LinearGradient(edge, 0.0f, edge + feather, 0.0f, 0xff000000, 0x00000000,
                android.graphics.Shader.TileMode.CLAMP));
            MASK.setXfermode(new android.graphics.PorterDuffXfermode(android.graphics.PorterDuff.Mode.DST_IN));
            canvas.drawRect(edge, 0.0f, edge + feather, h, MASK);
            canvas.restoreToCount(save);
            // outside the band the Control Center's own dim may still be drawn underneath (its view stays shown in
            // landscape): together they make the quick settings' 45 %
            float under = ccDimUnder();
            float outer = under > 0.0f ? Math.max(0.0f, 1.0f - 0.55f / (1.0f - under)) : outerDim;
            View ccNow = ControlCenter.current();
            boolean ccStill = ccNow != null && ccNow.isShown() && ccNow.getAlpha() > 0.01f;
            if (ccStill) {
                // the Control Center is still drawn this frame (hidden from the next): its dim is there already
            } else if (!followingNow) {
                DIM.setAlpha(Math.round(255.0f * bandDim * a));
                canvas.drawRect(0.0f, 0.0f, edge + feather, h, DIM);
                DIM.setAlpha(Math.round(255.0f * outer * a));
                canvas.drawRect(edge + feather, 0.0f, w, h, DIM);
            } else {
                // coming in with the finger: the band's own 45 %, inside the band only (the Control Center
                // still dims the screen) — without it the light capture showed white
                canvas.save();
                canvas.clipRect(0.0f, 0.0f, edge, h);
                // 48 %: measured equal to the column's band once the switch is done (the extra 18 % stays off)
                DIM.setAlpha(Math.round(255.0f * 0.48f * a));
                canvas.drawRect(0.0f, 0.0f, edge, h, DIM);
                canvas.restore();
            }
            return true;
        } catch (Throwable th) {
            XLog.e("nc column band", th);
            return false;
        }
    }

    // ---- One UI's own notification pop-over card (PopOver.views) sits under the column, wider than it: hidden
    //      while the column is up (it used to be covered by the full-screen backdrop) ----

    private static final java.util.Map<View, Float> HIDDEN = new java.util.WeakHashMap<>();
    private static final java.util.Map<View, Integer> VIS = new java.util.WeakHashMap<>();
    /** The Control Center's view: hidden only while the notification column is up (back at a switch). */
    private static final java.util.Map<View, Float> CC_ALPHA = new java.util.WeakHashMap<>();
    private static final android.graphics.Rect NONE = new android.graphics.Rect();
    private static boolean watching;

    private static void hideOneUiCard(View nc) {
        try {
            Class<?> po = Class.forName("dev.flexy.controlcenter.PopOver");
            java.lang.reflect.Field vf = po.getDeclaredField("views");
            java.lang.reflect.Field mf = po.getDeclaredField("manager");
            vf.setAccessible(true);
            mf.setAccessible(true);
            java.lang.reflect.Field[] views = (java.lang.reflect.Field[]) vf.get(null);
            Object ref = mf.get(null);
            Object manager = ref == null ? null : ((java.lang.ref.WeakReference<?>) ref).get();
            if (views == null || manager == null) {
                return;
            }
            for (java.lang.reflect.Field f : views) {
                if (f == null) {
                    continue;
                }
                Object o = f.get(manager);
                if (o instanceof View) {
                    View v = (View) o;
                    if (!HIDDEN.containsKey(v)) {
                        HIDDEN.put(v, v.getAlpha());
                        VIS.put(v, v.getVisibility());
                    }
                    // INVISIBLE: an alpha-0 view keeps its blur region in SurfaceFlinger (a dark blurred strip)
                    if (v.getVisibility() == View.VISIBLE) {
                        v.setVisibility(View.INVISIBLE);
                    }
                    if (v.getAlpha() != 0.0f) {
                        v.setAlpha(0.0f);
                    }
                    android.graphics.Rect c = v.getClipBounds();
                    if (c == null || !c.isEmpty()) {
                        v.setClipBounds(NONE);
                    }
                }
            }
            if (!watching && !HIDDEN.isEmpty()) {
                watching = true;
                nc.postDelayed(RESTORE, 250L);
            }
        } catch (Throwable th) {
            XLog.e("nc column: One UI card", th);
        }
    }

    private static final java.util.Map<android.graphics.drawable.Drawable, Integer> BG = new java.util.WeakHashMap<>();

    /** One UI's own shade backdrop under the notification center (sec_qs_new_blur_view, the panel's background):
     *  shown for its notifications, not for the quick settings — so the screen came out twice as dark. */
    private static void hideOneUiBackdrop(View nc) {
        hideOneUiOnly(nc);
        if (ControlCenter.splitState != 1) {
            return;
        }
        try {
            // the Control Center's view stays shown under the notification center and draws its own dim
            View cc = ControlCenter.current();
            if (cc != null && cc.getVisibility() == View.VISIBLE) {
                if (!CC_ALPHA.containsKey(cc)) {
                    CC_ALPHA.put(cc, cc.getAlpha());
                }
                if (cc.getAlpha() != 0.0f) {
                    cc.setAlpha(0.0f);
                }
            }
        } catch (Throwable th) {
            XLog.e("nc column: Control Center", th);
        }
    }

    /** One UI's own backdrop (sec_qs_new_blur_view, the panel's background): also from the Control Center's
     *  frames, since One UI shows it again during its slide between the panels. */
    static void hideOneUiOnly(View any) {
        try {
            View root = any.getRootView();
            View blur = find(root, "sec_qs_new_blur_view");
            if (blur != null) {
                if (!HIDDEN.containsKey(blur)) {
                    HIDDEN.put(blur, blur.getAlpha());
                    VIS.put(blur, blur.getVisibility());
                }
                if (blur.getAlpha() != 0.0f) {
                    blur.setAlpha(0.0f);
                }
                if (blur.getVisibility() == View.VISIBLE) {
                    blur.setVisibility(View.INVISIBLE);
                }
            }
            // the panel's background, and One UI's own quick panel's (it slides in with One UI's slide between
            // the panels: its dark background darkened the screen in that direction only)
            for (String name : new String[] {"notification_panel", "sec_quick_panel_compose_root"}) {
                View panel = find(root, name);
                android.graphics.drawable.Drawable d = panel == null ? null : panel.getBackground();
                if (d != null) {
                    if (!BG.containsKey(d)) {
                        BG.put(d, d.getAlpha());
                    }
                    if (d.getAlpha() != 0) {
                        d.setAlpha(0);
                    }
                }
            }
            if (!watching && (!HIDDEN.isEmpty() || !BG.isEmpty())) {
                watching = true;
                any.postDelayed(RESTORE, 250L);
            }
        } catch (Throwable th) {
            XLog.e("nc column: One UI backdrop", th);
        }
    }

    private static View find(View v, String name) {
        try {
            if (v.getId() > 0 && name.equals(v.getResources().getResourceEntryName(v.getId()))) {
                return v;
            }
        } catch (Throwable ignored) {
            // no name
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View r = find(g.getChildAt(i), name);
                if (r != null) {
                    return r;
                }
            }
        }
        return null;
    }

    /** At the start of a switch to the quick settings: put One UI's and the Control Center's views back now. */
    static void restoreNow() {
        restoreCc();
    }

    private static void restoreCc() {
        for (java.util.Map.Entry<View, Float> e : new java.util.ArrayList<>(CC_ALPHA.entrySet())) {
            if (e.getKey() != null) {
                e.getKey().setAlpha(e.getValue());
            }
        }
        CC_ALPHA.clear();
    }

    private static final Runnable RESTORE = new Runnable() {
        @Override
        public void run() {
            View nc = nc();
            if (!up() && !flatUp()) {
                restoreCc();
            }
            // One UI's own backdrop and card stay hidden while the shade is open (also in the quick settings and
            // between the panels: they came back mid-slide and darkened it)
            boolean open = nc != null && (column && active(nc) || flatHere(nc)) && ControlCenter.expansion > 0.01f;
            if (open) {
                nc.postDelayed(this, 250L);
                return;
            }
            restore();
        }
    };

    private static void restore() {
        {
            restoreCc();
            watching = false;
            for (java.util.Map.Entry<View, Float> e : new java.util.ArrayList<>(HIDDEN.entrySet())) {
                View v = e.getKey();
                if (v != null) {
                    Integer vis = VIS.get(v);
                    if (vis != null && v.getVisibility() == View.INVISIBLE) {
                        v.setVisibility(vis);
                    }
                    v.setAlpha(e.getValue());
                    android.graphics.Rect c = v.getClipBounds();
                    if (c != null && c.isEmpty()) {
                        v.setClipBounds(null);
                    }
                }
            }
            HIDDEN.clear();
            VIS.clear();
            for (java.util.Map.Entry<android.graphics.drawable.Drawable, Integer> e : new java.util.ArrayList<>(BG.entrySet())) {
                if (e.getKey() != null) {
                    e.getKey().setAlpha(e.getValue());
                }
            }
            BG.clear();
        }
    }

    /** The Control Center's full-screen dim drawn under the notification center now (0 if its view isn't shown). */
    static float ccDimUnder() {
        try {
            View cc = ControlCenter.current();
            if (cc == null || !cc.isShown() || cc.getAlpha() <= 0.0f) {
                return 0.0f;
            }
            java.lang.reflect.Field f = cc.getClass().getDeclaredField("shownDim");
            f.setAccessible(true);
            return Math.max(0.0f, Math.min(0.99f, f.getFloat(null))) * cc.getAlpha();
        } catch (Throwable th) {
            return 0.0f;
        }
    }

    static boolean probed;

    /** Diagnostics: the views over a point, in drawing order, into Settings.Global cc_diag. */
    static void probe(View v, float x, float y, int depth, StringBuilder b, View nc) {
        if (v.getVisibility() != View.VISIBLE) {
            return;
        }
        int[] at = new int[2];
        v.getLocationOnScreen(at);
        if (x < at[0] || y < at[1] || x >= at[0] + v.getWidth() * Math.max(0.01f, v.getScaleX()) || y >= at[1] + v.getHeight()) {
            return;
        }
        String id = "";
        try {
            if (v.getId() > 0) {
                id = v.getResources().getResourceEntryName(v.getId());
            }
        } catch (Throwable ignored) {
            // no name
        }
        android.graphics.drawable.Drawable bg = v.getBackground();
        b.append(depth).append(' ').append(v.getClass().getSimpleName()).append(' ').append(id)
            .append(" a=").append(v.getAlpha()).append(" z=").append(v.getZ())
            .append(" bg=").append(bg == null ? "-" : bg.getClass().getSimpleName())
            .append(" ").append(v.getWidth()).append('x').append(v.getHeight()).append('@').append(at[0]).append(',').append(at[1])
            .append(v == nc ? " <NC>" : "").append('\n');
        if (v instanceof android.view.ViewGroup && depth < 14) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                probe(g.getChildAt(i), x, y, depth + 1, b, nc);
            }
        }
        if (depth == 0) {
            try {
                android.provider.Settings.Global.putString(nc.getContext().getContentResolver(), "cc_probe", b.toString());
            } catch (Throwable th) {
                XLog.e("probe", th);
            }
        }
    }

    private static View nc() {
        try {
            java.lang.reflect.Field f = Class.forName("dev.flexy.controlcenter.NotifCenter").getDeclaredField("self");
            f.setAccessible(true);
            Object ref = f.get(null);
            return ref == null ? null : (View) ((java.lang.ref.WeakReference<?>) ref).get();
        } catch (Throwable th) {
            return null;
        }
    }

    /** First in NotifCenter.onTouchEvent. */
    static void touch(View nc, MotionEvent e) {
        if (e.getActionMasked() != MotionEvent.ACTION_DOWN) {
            return;
        }
        outside = false;
        if (!active(nc)) {
            return;
        }
        try {
            float u = get(nc, "u");
            float x = e.getX();
            outside = x < get(nc, "left") - 4.0f * u || x > get(nc, "right") + 4.0f * u;
        } catch (Throwable th) {
            outside = false;
        }
    }

    static boolean outside() {
        return outside;
    }

    private static void relayout() {
        try {
            java.lang.reflect.Field f = Class.forName("dev.flexy.controlcenter.NotifCenter").getDeclaredField("self");
            f.setAccessible(true);
            Object ref = f.get(null);
            final View nc = ref == null ? null : (View) ((java.lang.ref.WeakReference<?>) ref).get();
            if (nc != null) {
                nc.post(() -> {
                    try {
                        java.lang.reflect.Field l = nc.getClass().getDeclaredField("laidOut");
                        l.setAccessible(true);
                        l.setBoolean(nc, false);
                        nc.invalidate();
                    } catch (Throwable th) {
                        XLog.e("nc column relayout", th);
                    }
                });
            }
        } catch (Throwable th) {
            // not in System UI
        }
    }

    private static float get(Object o, String n) throws Exception {
        java.lang.reflect.Field f = o.getClass().getDeclaredField(n);
        f.setAccessible(true);
        return f.getFloat(o);
    }

    private static void set(Object o, String n, float v) throws Exception {
        java.lang.reflect.Field f = o.getClass().getDeclaredField(n);
        f.setAccessible(true);
        f.setFloat(o, v);
    }

    // ---- settings app ----

    /** Settings app: a switch in the notification center's card (after "Иконки уведомлений"). */
    static void addToCard(Activity activity, Object card) {
        try {
            java.lang.reflect.Field rf = activity.getClass().getDeclaredField("rows");
            rf.setAccessible(true);
            Object rows = rf.get(activity);
            java.lang.reflect.Method toggle = null;
            for (java.lang.reflect.Method m : rows.getClass().getDeclaredMethods()) {
                if (m.getName().equals("toggleRow") && m.getParameterTypes().length == 5) {
                    toggle = m;
                }
            }
            toggle.setAccessible(true);
            boolean on = activity.getSharedPreferences("controlcenter", 0).getInt("nc_column", 0) != 0;
            toggle.invoke(rows, card, Lang.t("Колонкой слева", "Column on the left"),
                Lang.t("Раскрытый Fold и планшеты: уведомления колонкой слева, как быстрые настройки справа. "
                    + "Выкл. — на весь экран. Телефоны и внешний экран — всегда на весь экран",
                    "Unfolded Fold and tablets: notifications as a column on the left, like the quick settings on "
                    + "the right. Off: the whole screen. Phones and cover screens always use the whole screen"),
                on, new NcLayout(activity));
        } catch (Throwable th) {
            XLog.e("nc column row", th);
        }
    }

    @Override
    public void onChanged(boolean on) {
        try {
            activity.getSharedPreferences("controlcenter", 0).edit().putInt("nc_column", on ? 1 : 0).commit();
            activity.getContentResolver().notifyChange(
                android.net.Uri.parse("content://dev.flexy.controlcenter.settings"), null);
        } catch (Throwable th) {
            XLog.e("nc column set", th);
        }
    }
}
