package com.monotonnoe.oneglass.engine;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.view.Choreographer;
import android.view.Surface;
import android.view.View;
import android.view.ViewGroup;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * The Home screen's parallax (9.02), as iOS's: the icons float over the wallpaper. Tilting the
 * phone moves each icon of the Home screen's pages by up to 8 dp and turns it by up to 2.5
 * degrees (seen from 800 dp), its glyph a further 2 dp over its glass, while the wallpaper
 * moves the other way by up to 2 dp ({@link WallpaperParallax}, in System UI, where the
 * wallpaper is drawn). The widgets and the dock stay where they are; the glass's material is
 * not touched (its light already follows the tilt, {@link GlassLight}).
 *
 * <p>The tilt is the gravity sensor's, measured from the way the phone has been held for the
 * last few seconds (so holding it at any angle is the middle), smoothed per frame by a linear
 * interpolation of 0.12. Nothing runs while One UI Home is not in front, with the screen off,
 * with "Remove animations" on, or while the phone is held still. Main thread only.
 */
final class Parallax {
    /** Launcher to System UI: the Home screen is in front with the parallax on (or not). */
    static final String ACTION = "com.monotonnoe.oneglass.engine.PARALLAX";
    /** System UI to launcher: the wallpaper's surface is moved, at this scale. */
    static final String ACTION_WALLPAPER = "com.monotonnoe.oneglass.engine.PARALLAX_WALLPAPER";
    static final String EXTRA_ON = "on";
    static final String EXTRA_SCALE = "scale";

    /** Reach of each layer at full tilt (dp), and the icons' turn (degrees). */
    static final float ICON_DP = 8f;
    static final float GLYPH_DP = 2f;
    static final float WALLPAPER_DP = 2f;
    static final float TILT_DEG = 2.5f;
    /** CSS's perspective(800px): the camera 800 dp from the icon. */
    static final float CAMERA_DP = 800f;

    private static final String WORKSPACE = ".WorkspaceCellLayout";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    /**
     * The tilt, as both processes work it out from the same sensor: each side smooths it alike,
     * so the icons and the wallpaper move together without a message per frame.
     */
    static final class Motion {
        /** Gravity (in g) that is a full tilt, the tremor ignored, how fast rest follows. */
        private static final float FULL = 0.14f;
        private static final float DEAD = 0.008f;
        private static final float REST_DRIFT = 0.004f;
        /** The interpolation each frame takes towards the sensor (lerp 0.12). */
        static final float LERP = 0.12f;

        private boolean rested;
        private float restX;
        private float restY;
        /** Where the sensor says the layers go, and where they are, -1..1 each way. */
        float targetX;
        float targetY;
        float x;
        float y;

        void reset() {
            rested = false;
            targetX = 0f;
            targetY = 0f;
        }

        /**
         * A gravity reading (device axes, m/s^2) for a display at {@code rotation}. Screen
         * terms: x right, y down. Tilting the right edge away moves the near layer right,
         * tilting the top away moves it up.
         */
        void onGravity(float[] v, int rotation) {
            float gx = v[0] / SensorManager.GRAVITY_EARTH;
            float gy = v[1] / SensorManager.GRAVITY_EARTH;
            float sx;
            float sy;
            switch (rotation) {
                case Surface.ROTATION_90:
                    sx = -gy;
                    sy = gx;
                    break;
                case Surface.ROTATION_180:
                    sx = -gx;
                    sy = -gy;
                    break;
                case Surface.ROTATION_270:
                    sx = gy;
                    sy = -gx;
                    break;
                default:
                    sx = gx;
                    sy = gy;
            }
            if (!rested) {
                rested = true;
                restX = sx;
                restY = sy;
            }
            restX += (sx - restX) * REST_DRIFT;
            restY += (sy - restY) * REST_DRIFT;
            targetX = clamp(-dead(sx - restX) / FULL);
            targetY = clamp(dead(sy - restY) / FULL);
        }

        /** One frame's step; true while it still moves. */
        boolean step() {
            x += (targetX - x) * LERP;
            y += (targetY - y) * LERP;
            boolean moving = Math.abs(targetX - x) > 0.002f || Math.abs(targetY - y) > 0.002f;
            if (!moving) {
                x = targetX;
                y = targetY;
            }
            return moving;
        }

        private static float dead(float v) {
            return Math.signum(v) * Math.max(0f, Math.abs(v) - DEAD);
        }

        private static float clamp(float v) {
            return Math.max(-1f, Math.min(1f, v));
        }
    }

    /** What the parallax changed on an icon, so the launcher's own values are kept. */
    private static final class Moved {
        float baseX;
        float baseY;
        float baseRx;
        float baseRy;
        float setX = Float.NaN;
        float setY = Float.NaN;
        float setRx = Float.NaN;
        float setRy = Float.NaN;
    }

    private static final Motion MOTION = new Motion();
    private static final Map<View, Moved> MOVED = new WeakHashMap<>();
    private static final ArrayList<WeakReference<View>> ICONS = new ArrayList<>();

    private static Context app;
    private static SensorManager sensors;
    private static Sensor sensor;
    private static boolean active;
    private static boolean listening;
    private static boolean framePosted;
    private static long iconsFoundAt;
    private static float density = 2.75f;
    /** The glyph's own offset over its glass (px), read by the icons as they draw. */
    static float glyphDx;
    static float glyphDy;
    /** The wallpaper's scale System UI reports while it moves it (1: not moved). */
    static float wallpaperScale = 1f;

    private Parallax() {
    }

    static void install(Context context) {
        if (app != null) return;
        app = context;
        density = context.getResources().getDisplayMetrics().density;
        sensors = (SensorManager) context.getSystemService(Context.SENSOR_SERVICE);
        if (sensors != null) {
            sensor = sensors.getDefaultSensor(Sensor.TYPE_GRAVITY);
            if (sensor == null) sensor = sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER);
        }
        context.registerReceiver(new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent i) {
                float s = i.getFloatExtra(EXTRA_SCALE, 1f);
                if (!(s >= 1f && s < 1.2f)) s = 1f;
                if (s != wallpaperScale) {
                    wallpaperScale = s;
                    // The glass reads the wallpaper where it now is.
                    LiquidGlass.onParallaxScale(s);
                }
            }
        }, new IntentFilter(ACTION_WALLPAPER), null, MAIN, Context.RECEIVER_EXPORTED);
    }

    /** Starts or stops as the Home screen and the settings now say (GlassLight's state). */
    static void reconsider() {
        if (app == null) return;
        boolean want = Config.homeParallax && GlassLight.homeInFront()
                && ValueAnimator.areAnimatorsEnabled() && sensor != null;
        if (want == active) return;
        active = want;
        try {
            app.sendBroadcast(new Intent(ACTION).setPackage(LockScreenDiag.SYSTEMUI)
                    .putExtra(EXTRA_ON, want));
        } catch (Throwable t) {
            XLog.e("parallax link", t);
        }
        if (want) {
            MOTION.reset();
            iconsFoundAt = 0;
            try {
                listening = sensors.registerListener(LISTENER, sensor,
                        SensorManager.SENSOR_DELAY_GAME, MAIN);
            } catch (Throwable t) {
                listening = false;
                XLog.e("parallax sensor", t);
            }
        } else {
            if (listening) {
                try {
                    sensors.unregisterListener(LISTENER);
                } catch (Throwable ignored) {
                }
            }
            listening = false;
            // Gone at once: an app opening from an icon starts where the icon really is.
            MOTION.reset();
            MOTION.x = 0f;
            MOTION.y = 0f;
            restoreAll();
        }
    }

    private static final SensorEventListener LISTENER = new SensorEventListener() {
        @Override
        public void onSensorChanged(SensorEvent e) {
            if (!active) return;
            MOTION.onGravity(e.values, GlassLight.rotation());
            if (!framePosted && (Math.abs(MOTION.targetX - MOTION.x) > 0.002f
                    || Math.abs(MOTION.targetY - MOTION.y) > 0.002f)) {
                framePosted = true;
                Choreographer.getInstance().postFrameCallback(FRAME);
            }
        }

        @Override
        public void onAccuracyChanged(Sensor s, int accuracy) {
        }
    };

    private static final Choreographer.FrameCallback FRAME = new Choreographer.FrameCallback() {
        @Override
        public void doFrame(long frameTimeNanos) {
            framePosted = false;
            if (!active) return;
            boolean moving = MOTION.step();
            try {
                applyAll();
            } catch (Throwable t) {
                XLog.e("parallax frame", t);
            }
            if (moving) {
                framePosted = true;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }
    };

    /** The Home screen's icons, found again every second (pages and icons come and go). */
    private static void findIcons() {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - iconsFoundAt < 1000) return;
        iconsFoundAt = now;
        ICONS.clear();
        Activity a = GlassLight.homeActivity();
        View root = a != null && a.getWindow() != null ? a.getWindow().getDecorView() : null;
        if (root != null) collect(root, false);
    }

    private static void collect(View v, boolean onPage) {
        if (onPage && isIcon(v)) {
            ICONS.add(new WeakReference<>(v));
            return;
        }
        if (!(v instanceof ViewGroup)) return;
        boolean page = onPage || v.getClass().getName().endsWith(WORKSPACE);
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i), page);
    }

    /** An app or folder icon (One UI's IconViewImpl or FolderIconViewImpl), not a widget. */
    private static boolean isIcon(View v) {
        for (Class<?> c = v.getClass(); c != null && c != View.class; c = c.getSuperclass()) {
            String n = c.getName();
            if (n.endsWith(".IconViewImpl") || n.endsWith(".FolderIconViewImpl")) return true;
        }
        return false;
    }

    private static void applyAll() {
        findIcons();
        float dx = MOTION.x * ICON_DP * density;
        float dy = MOTION.y * ICON_DP * density;
        // Turned to keep facing the eye: the edge that went away comes back towards it.
        float ry = -MOTION.x * TILT_DEG;
        float rx = MOTION.y * TILT_DEG;
        float gx = MOTION.x * GLYPH_DP * density;
        float gy = MOTION.y * GLYPH_DP * density;
        boolean glyphMoved = Math.abs(gx - glyphDx) >= 0.2f || Math.abs(gy - glyphDy) >= 0.2f;
        if (glyphMoved) {
            glyphDx = gx;
            glyphDy = gy;
        }
        for (int i = ICONS.size() - 1; i >= 0; i--) {
            View v = ICONS.get(i).get();
            if (v == null || !v.isAttachedToWindow()) {
                ICONS.remove(i);
                continue;
            }
            move(v, dx, dy, rx, ry);
            if (glyphMoved && v.isShown()) v.invalidate();
        }
    }

    private static void move(View v, float dx, float dy, float rx, float ry) {
        Moved m = MOVED.get(v);
        if (m == null) {
            m = new Moved();
            MOVED.put(v, m);
            v.setCameraDistance(CAMERA_DP * density);
        }
        // A value the launcher set meanwhile (its own animation) is the new base.
        float tx = v.getTranslationX();
        if (tx != m.setX) m.baseX = tx;
        float ty = v.getTranslationY();
        if (ty != m.setY) m.baseY = ty;
        float ax = v.getRotationX();
        if (ax != m.setRx) m.baseRx = ax;
        float ay = v.getRotationY();
        if (ay != m.setRy) m.baseRy = ay;
        m.setX = m.baseX + dx;
        m.setY = m.baseY + dy;
        m.setRx = m.baseRx + rx;
        m.setRy = m.baseRy + ry;
        if (m.setX != tx) v.setTranslationX(m.setX);
        if (m.setY != ty) v.setTranslationY(m.setY);
        if (m.setRx != ax) v.setRotationX(m.setRx);
        if (m.setRy != ay) v.setRotationY(m.setRy);
    }

    /** Every icon back to the launcher's own values. */
    private static void restoreAll() {
        boolean glyph = glyphDx != 0f || glyphDy != 0f;
        glyphDx = 0f;
        glyphDy = 0f;
        for (Map.Entry<View, Moved> e : new ArrayList<>(MOVED.entrySet())) {
            View v = e.getKey();
            Moved m = e.getValue();
            if (v == null) continue;
            if (v.getTranslationX() == m.setX) v.setTranslationX(m.baseX);
            if (v.getTranslationY() == m.setY) v.setTranslationY(m.baseY);
            if (v.getRotationX() == m.setRx) v.setRotationX(m.baseRx);
            if (v.getRotationY() == m.setRy) v.setRotationY(m.baseRy);
            if (glyph) v.invalidate();
        }
        MOVED.clear();
        ICONS.clear();
    }

    /** The glyph's offset for an icon of the Home screen's pages that is drawn as glass. */
    static boolean glyphMoves() {
        return active && (glyphDx != 0f || glyphDy != 0f);
    }
}
