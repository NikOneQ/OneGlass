package com.monotonnoe.oneglass.engine;

import android.app.WallpaperManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.Looper;
import android.service.wallpaper.WallpaperService;
import android.view.Choreographer;
import android.view.Display;
import android.view.SurfaceControl;
import android.view.SurfaceHolder;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

import de.robv.android.xposed.XposedBridge;

/**
 * The wallpaper's side of the Home screen's parallax (9.02), in System UI, which draws the
 * static wallpaper (its ImageWallpaper engine): while the launcher says the Home screen is in
 * front ({@link Parallax#ACTION}), the wallpaper's surface moves against the icons by up to
 * 2 dp, scaled a little about its middle so no edge shows. The tilt is worked out here as the
 * launcher works it out ({@link Parallax.Motion}), so no message is needed per frame.
 *
 * <p>The surface is the engine's own (its buffer layer, under the window the system zooms):
 * only a transform is set on it. If no engine of the Home screen's wallpaper runs here (a live
 * wallpaper, another One UI), nothing moves and the status says so.
 */
final class WallpaperParallax {
    /** Enough to keep 2 dp a side covered on a phone's width (about 6 px of 1080). */
    private static final float SCALE = 1.012f;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    static volatile String status = "no wallpaper engine seen";

    private static Context app;
    private static WeakReference<WallpaperService.Engine> engine;
    private static Field surfaceField;
    private static Field bbqField;
    private static SensorManager sensors;
    private static Sensor sensor;
    private static boolean on;
    private static boolean listening;
    private static boolean framePosted;
    /** The surface has the transform (a relayout may take it away). */
    private static boolean applied;
    private static boolean reportedScale;
    private static float density = 2.75f;
    private static final Parallax.Motion MOTION = new Parallax.Motion();

    private WallpaperParallax() {
    }

    /** At System UI's load: notes the wallpaper engines as they make their surfaces. */
    static void hook() {
        try {
            Class<?> e = WallpaperService.Engine.class;
            surfaceField = field(e, "mSurfaceControl");
            bbqField = field(e, "mBbqSurfaceControl");
            java.util.Set<?> h = XposedBridge.hookAllMethods(e, "updateSurface",
                    SafeHook.after("wallpaper updateSurface", p -> seen(p.thisObject)));
            XLog.i("wallpaper parallax hooks: " + (h == null ? 0 : h.size()));
        } catch (Throwable t) {
            status = "not hooked: " + t;
            XLog.e("wallpaper parallax hook", t);
        }
    }

    private static Field field(Class<?> c, String name) {
        try {
            Field f = c.getDeclaredField(name);
            f.setAccessible(true);
            return f;
        } catch (Throwable t) {
            return null;
        }
    }

    /** Once System UI's Application exists. */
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
                try {
                    setOn(i.getBooleanExtra(Parallax.EXTRA_ON, false));
                } catch (Throwable t) {
                    XLog.e("wallpaper parallax", t);
                }
            }
        }, new IntentFilter(Parallax.ACTION), null, MAIN, Context.RECEIVER_EXPORTED);
    }

    /** An engine made or relaid its surface: the Home screen's own is kept (not a preview). */
    private static void seen(Object o) {
        if (!(o instanceof WallpaperService.Engine)) return;
        WallpaperService.Engine e = (WallpaperService.Engine) o;
        if (e.isPreview()) return;
        int flags = WallpaperManager.FLAG_SYSTEM;
        try {
            Method m = WallpaperService.Engine.class.getMethod("getWallpaperFlags");
            flags = (Integer) m.invoke(e);
        } catch (Throwable ignored) {
            // Older Android: one engine for both.
        }
        if ((flags & WallpaperManager.FLAG_SYSTEM) == 0) return;
        WallpaperService.Engine was = engine != null ? engine.get() : null;
        if (was != e) {
            engine = new WeakReference<>(e);
            status = "engine " + e.getClass().getName();
            LockScreenDiag.report();
        }
        // A relayout may have reset the surface: set again.
        // (and kept scaled once the launcher reads it so, on or off).
        applied = false;
        if (on || reportedScale) MAIN.post(WallpaperParallax::apply);
    }

    private static void setOn(boolean want) {
        if (want == on) return;
        on = want;
        if (want) {
            MOTION.reset();
            rotationNow = rotation();
            // A launcher started anew learns the scale again.
            if (reportedScale) report();
            if (sensor != null && !listening) {
                try {
                    listening = sensors.registerListener(LISTENER, sensor,
                            SensorManager.SENSOR_DELAY_GAME, MAIN);
                } catch (Throwable t) {
                    XLog.e("wallpaper parallax sensor", t);
                }
            }
            apply();
        } else {
            if (listening) {
                try {
                    sensors.unregisterListener(LISTENER);
                } catch (Throwable ignored) {
                }
                listening = false;
            }
            // Back in the middle at once (as the icons are), the scale kept.
            MOTION.reset();
            MOTION.x = 0f;
            MOTION.y = 0f;
            apply();
        }
    }

    private static int rotation() {
        try {
            Display d = app.getSystemService(DisplayManager.class)
                    .getDisplay(Display.DEFAULT_DISPLAY);
            return d != null ? d.getRotation() : 0;
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int rotationNow;

    private static final SensorEventListener LISTENER = new SensorEventListener() {
        @Override
        public void onSensorChanged(SensorEvent ev) {
            if (!on) return;
            MOTION.onGravity(ev.values, rotationNow);
            if (!framePosted) {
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
        public void doFrame(long nanos) {
            framePosted = false;
            if (!on) return;
            boolean moving = MOTION.step();
            apply();
            if (moving) {
                framePosted = true;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }
    };

    /** The surface's transform for the tilt now: against the icons, scaled about the middle. */
    private static void apply() {
        WallpaperService.Engine e = engine != null ? engine.get() : null;
        if (e == null) return;
        SurfaceControl sc = surface(e);
        if (sc == null || !sc.isValid()) return;
        SurfaceHolder holder = e.getSurfaceHolder();
        Rect frame = holder != null ? holder.getSurfaceFrame() : null;
        if (frame == null || frame.isEmpty()) return;
        float dx = -MOTION.x * Parallax.WALLPAPER_DP * density;
        float dy = -MOTION.y * Parallax.WALLPAPER_DP * density;
        // Scaled about the middle: the corner moves in by half the growth, then the shift.
        float x = frame.width() * (1f - SCALE) / 2f + dx;
        float y = frame.height() * (1f - SCALE) / 2f + dy;
        try {
            SurfaceControl.Transaction t = new SurfaceControl.Transaction();
            t.setScale(sc, SCALE, SCALE);
            t.setPosition(sc, x, y);
            t.apply();
            applied = true;
        } catch (Throwable t) {
            status = "could not move the surface: " + t;
            LockScreenDiag.report();
            return;
        }
        if (!reportedScale) {
            reportedScale = true;
            status = "moving " + e.getClass().getSimpleName();
            LockScreenDiag.report();
            report();
        }
    }

    /** The launcher's glass reads the wallpaper at this scale from now on. */
    private static void report() {
        try {
            app.sendBroadcast(new Intent(Parallax.ACTION_WALLPAPER).setPackage(Settings.LAUNCHER)
                    .putExtra(Parallax.EXTRA_SCALE, SCALE));
        } catch (Throwable t) {
            XLog.e("wallpaper parallax report", t);
        }
    }

    /** The engine's buffer layer (under the window's own surface), else that surface. */
    private static SurfaceControl surface(WallpaperService.Engine e) {
        try {
            Object bbq = bbqField != null ? bbqField.get(e) : null;
            if (bbq instanceof SurfaceControl) return (SurfaceControl) bbq;
            Object s = surfaceField != null ? surfaceField.get(e) : null;
            if (s instanceof SurfaceControl) return (SurfaceControl) s;
        } catch (Throwable ignored) {
        }
        if (!"no surface".equals(status)) {
            status = "no surface";
            LockScreenDiag.report();
        }
        return null;
    }
}
