package com.monotonnoe.oneglass.engine;

import android.app.Application;
import android.app.Instrumentation;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.Looper;
import android.view.Display;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.TextView;

import java.util.Map;
import java.util.WeakHashMap;

import de.robv.android.xposed.XC_MethodHook.MethodHookParam;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;

/**
 * Liquid glass lock screen clock, in System UI. One UI's clock draws each digit as its own
 * TextView ({@link #DIGIT}); each is drawn as glass in the digit's shape instead: the wallpaper
 * under it, blurred and saturated like the icons' glass, refracted inwards along the glyph's
 * edges, with a light rim and a hint of the clock's own colour.
 *
 * <p>System UI cannot read a live lock wallpaper nor see the module, so One UI Home, which has
 * the picture the icons refract, sends it here with the settings ({@link LockLink}).
 */
final class LockGlass {
    static final String DIGIT = "com.samsung.android.uniform.widget.ClockNonePaddingTextView";
    static final String ACTION_PICTURE = "com.monotonnoe.oneglass.engine.LOCK_PICTURE";
    static final String ACTION_REQUEST = "com.monotonnoe.oneglass.engine.LOCK_REQUEST";
    static final String EXTRA_JPEG = "jpeg";
    static final String EXTRA_SETTINGS = "settings";
    /** The Home screen's glass values, and its opacity, style and tint (8.98). */
    static final String EXTRA_HOME_GLASS = "home_glass";
    static final String EXTRA_HOME_LOOK = "home_look";
    /** Settings sent by the launcher: on, refraction %, blur %, saturation %, tint %. */
    static final int ON = 0;
    static final int REFRACTION = 1;
    static final int BLUR = 2;
    static final int SATURATION = 3;
    static final int TINT = 4;
    /** White frost, bevel width (percent of the stroke) and highlight, percent. */
    static final int FROST = 5;
    static final int BEVEL = 6;
    static final int HIGHLIGHT = 7;
    /** iOS 27 over iOS 26: on, the frosted layer's opacity, rim light, dark hairline, %. */
    static final int IOS27 = 8;
    static final int IOS27_LAYER = 9;
    static final int RIM = 10;
    static final int HAIRLINE = 11;
    /**
     * iOS 26's lock screen clock (LockLink's [30]), measured on an iPhone screenshot. [31] was
     * the clock in a font of the module's: gone, the digits keep the font set in One UI.
     */
    static final int IOS26 = 30;
    static final int CLOCK_FONT = 31;
    /**
     * The candy clock glass's settings (9.05; on their own indices from 9.06): [34] the
     * brightness (%), [35] the lens's bend (%), [36] how much the clock's colour lightens the
     * glass (%), [37] the frost (dp), [38] the colour's saturation (%), [39] the depth at the
     * strokes' feet (%), [40] the lens's width (% of the stroke), [41] the rim's light (%).
     */
    static final int BRIGHT = 34;
    static final int C_REFRACTION = 35;
    static final int C_LIFT = 36;
    static final int C_BLUR = 37;
    static final int C_SATURATION = 38;
    static final int C_DEPTH = 39;
    static final int C_LENS = 40;
    static final int C_RIM = 41;
    /**
     * Always iOS 26's glass (9.01): the older refracting bevel ([30] off) is gone. It still
     * came up for some (One UI 8.0 among them) where the switch arrived off.
     */
    private static boolean ios26(int[] s) {
        return true;
    }

    /**
     * iOS 26's lock screen clock: thick frosted glass with a bright rim. Fitted on an iPhone's
     * screenshot (10:46 over a black wallpaper with glowing lines, the wallpaper registered
     * under it) and an iPad's (15:13 over the user's purple wallpaper). Its inside is the
     * wallpaper blurred by 16 pt (sigma) at 0.89 plus the glass's own light ({@link #veil}), so
     * no line of the wallpaper shows through (1.4 levels rms over 71 000 pixels).
     *
     * <p>Its edge: a bright rim right at the outline (0.5 pt in, 0.45 pt wide, +0.33), the
     * bevel's soft light inside it (2.2 pt in, 1.2 pt wide, +0.06) and a faint glow just out.
     * iOS lights the rim from the device's tilt, so it moves: the iPhone's lit only the edges
     * facing 60 degrees up from the right and the opposite ones, the iPad's the sides most
     * (+60 over the fill on the left, +49 right, +31 to +35 on those diagonals, +9 on top,
     * none at the bottom, 1 300 edge points). Here the rim runs all round, as on the iPad,
     * brightest on the edges facing 35 degrees up from the right and the opposite ones
     * (0.35 + 0.65 cos^2 of the angle); without it the One UI digits had no rim on their
     * sides. The depth stays at the bottom: there the bevel stops letting the wallpaper through
     * between 2.2 and 0.73 pt from the outline, so over a bright wallpaper a dark band runs
     * inside the rim (127, 89, 152 down the foot of the iPhone's 1).
     *
     * <p>9.05, asked for as iOS's candy (the fit above looked grey and baked): what is behind is
     * lightened by the clock's colour (a screen blend, so a lavender clock keeps a lavender
     * glass), made more vivid and brighter, and bent by a lens over the stroke's dome (the
     * glyph blurred into a height map, as the icons' depth), lit on its upper slopes and
     * shaded at its feet. Each is a setting ({@link #BRIGHT}).
     *
     * <p>Lengths are in points, taken as dp here; the glyph's distance field ({@link GlyphSdf})
     * gives each pixel's depth and the outline's normal.
     */
    private static final String IOS26_SHADER = ""
            + "uniform shader content;\n"
            + "uniform shader mask;\n"
            + "uniform shader sdf;\n"
            + "uniform float range;\n"
            + "uniform float unit;\n"
            + "uniform float2 light;\n"
            + "uniform shader height;\n"
            + "uniform float2 hs;\n"
            + "uniform float3 tone;\n"
            + "uniform float lift;\n"
            + "uniform float sat;\n"
            + "uniform float bright;\n"
            + "uniform float refr;\n"
            + "uniform float depth;\n"
            + "uniform float rim;\n"
            // A line of the bevel at depth c (pt), a gaussian w (pt) wide, averaged over the
            // pixel's breadth across the edge (fw px): lines thinner than a pixel would flicker
            // along curves if only sampled at pixel centres.
            + "float cdf(float x) {\n"
            + "    return 1.0 / (1.0 + exp(clamp(-1.702 * x, -30.0, 30.0)));\n"
            + "}\n"
            + "float line(float d, float c, float w, float fw) {\n"
            + "    float sg = w * unit;\n"
            + "    float h = 0.5 * fw;\n"
            + "    float m = c * unit;\n"
            + "    return (cdf((d + h - m) / sg) - cdf((d - h - m) / sg)) * sg * 2.5066 / fw;\n"
            + "}\n"
            // The dome's height and slope, from its small map: four texels mixed by hand
            // (a raw buffer is read unfiltered).
            + "half4 dome(float2 p) {\n"
            + "    float2 q = p / hs - 0.5;\n"
            + "    float2 i = floor(q);\n"
            + "    float2 t = q - i;\n"
            + "    half4 a = height.eval((i + float2(0.5, 0.5)) * hs);\n"
            + "    half4 b = height.eval((i + float2(1.5, 0.5)) * hs);\n"
            + "    half4 c = height.eval((i + float2(0.5, 1.5)) * hs);\n"
            + "    half4 d = height.eval((i + float2(1.5, 1.5)) * hs);\n"
            + "    return mix(mix(a, b, half(t.x)), mix(c, d, half(t.x)), half(t.y));\n"
            + "}\n"
            + "half4 main(float2 p) {\n"
            + "    half4 f = sdf.eval(p);\n"
            + "    float s = (float(f.r) - 0.5) * 2.0 * range;\n"
            + "    float2 n = float2(f.gb) * 2.0 - 1.0;\n"
            + "    n = length(n) > 0.05 ? normalize(n) : float2(0.0, -1.0);\n"
            + "    float c = abs(dot(n, light));\n"
            + "    float fw = abs(n.x) + abs(n.y);\n"
            + "    float k = 0.35 + 0.65 * c * c;\n"
            + "    float drop = smoothstep(0.3, 0.8, n.y);\n"
            + "    float d = -s;\n"
            + "    half a = mask.eval(p).a;\n"
            // The lens: the slope bends what is behind towards the edge (as the icons' glass).
            + "    float2 g = float2(dome(p).gb) * 2.0 - 1.0;\n"
            + "    half3 b = content.eval(p - refr * g).rgb;\n"
            // Candy: the wallpaper's colour lightened by the clock's (a screen), then made
            // more vivid and brighter.
            + "    half3 col = 1.0 - (1.0 - b) * (1.0 - half3(tone) * half(lift));\n"
            + "    half l = dot(col, half3(0.2126, 0.7152, 0.0722));\n"
            + "    col = clamp((half3(l) + (col - half3(l)) * half(sat)) * half(bright),"
            + " half3(0.0), half3(1.0));\n"
            // The dome lit from above, its foot in shade; the depth at the bottom of each stroke.
            + "    float top = clamp(g.y, 0.0, 1.0);\n"
            + "    float foot = clamp(-g.y, 0.0, 1.0);\n"
            + "    float t = mix(1.0, smoothstep(0.73 * unit, 2.2 * unit, d), drop * depth);\n"
            + "    t *= 1.0 - 0.35 * depth * foot * foot;\n"
            + "    float v = rim * (k * (0.33 * line(d, 0.5, 0.45, fw) + 0.06 * line(d, 2.2, 1.2, fw))"
            + " + 0.22 * top * top);\n"
            + "    half3 glass = clamp(col * half(t) + half3(v), half3(0.0), half3(1.0));\n"
            + "    float glow = s > 0.0 ? 0.03 * k * rim\n"
            + "        * (1.0 - smoothstep(1.2 * unit - 0.5, 1.2 * unit + 0.5, s)) : 0.0;\n"
            + "    return half4(glass * a + half3(glow) * (1.0 - a), a);\n"
            + "}\n";

    /** The frost (sigma, dp) as set: 0..40, 16.3 measured on the iPhone. */
    private static float blurDp(int[] s) {
        return s.length > C_BLUR ? Math.max(0, Math.min(40, s[C_BLUR])) : 12f;
    }

    private static float setting(int[] s, int i, float fallback) {
        return s.length > i ? s[i] / 100f : fallback;
    }

    /** The rim's light: from up and to the right, 35 degrees from the horizontal. */
    private static final float LIGHT_X = 0.81915f;
    private static final float LIGHT_Y = -0.57358f;
    /** The frosting's blur (sigma) on screen, and the depth the distance field keeps, in dp. */
    private static final float IOS26_RANGE_DP = 5f;
    /** The blur the distance field reads the outline through (dp): good to about 3.9 dp. */
    private static final float IOS26_SDF_BLUR_DP = 1.5f;

    private static final Map<View, Digit> DIGITS = new WeakHashMap<>();
    private static final Map<Class<?>, Boolean> IS_DIGIT = new WeakHashMap<>();
    private static final Paint BITMAP_PAINT = new Paint(Paint.FILTER_BITMAP_FLAG);
    private static final Matrix PICTURE_TO_SCREEN = new Matrix();
    private static volatile Bitmap picture;
    /**
     * The picture as iOS 26's clock sees it through its frosted glass: blurred once (16.3 dp
     * sigma on screen), at a small size, and where it goes on screen. Made off the main
     * thread when the picture changes; until then the clock blurs the picture on the GPU.
     */
    private static volatile Bitmap frosted;
    private static final Matrix FROSTED_TO_SCREEN = new Matrix();
    private static int frostRequest;
    private static RuntimeShader ios26Shader;

    private static long requestedAt;

    /**
     * Asks the Home screen for the picture again, at most every 5 s: after a reboot the
     * launcher may start after System UI and miss its first request.
     */
    static void requestPicture() {
        long now = android.os.SystemClock.uptimeMillis();
        if (app == null || now - requestedAt < 5000) return;
        requestedAt = now;
        try {
            app.sendBroadcast(new Intent(ACTION_REQUEST).setPackage(Settings.LAUNCHER));
        } catch (Throwable t) {
            XLog.e("lock glass request", t);
        }
    }

    /** The picture from the Home screen (for the notification cards' refraction), or null. */
    static Bitmap picture() {
        return picture;
    }

    /** The picture's place on the screen applied to {@code c} (every card draw: no copy). */
    static void concatPictureToScreen(android.graphics.Canvas c) {
        synchronized (PICTURE_TO_SCREEN) {
            c.concat(PICTURE_TO_SCREEN);
        }
    }

    static volatile int[] settings = {1, 163, 1, 95, 10, 20, 14, 5, 1, 49, 93, 58, 1, 24, 15, 6, 50, 0, 0, 60, 0, 1, 0, 1, 8, 30, 0, 3, 1, 1, 1, 0, 0, 0, 115, 100, 55, 12, 160, 60, 35, 100};
    private static Context app;
    /** Bumped when the picture or the settings change, so digits rebuild their glass. */
    private static int generation;
    private static boolean drawnReported;
    static volatile String state = "waiting for the picture from the Home screen";

    private LockGlass() {
    }

    static void install(XC_LoadPackage.LoadPackageParam lpparam) {
        XposedBridge.hookAllMethods(Instrumentation.class, "callApplicationOnCreate",
                SafeHook.after("callApplicationOnCreate", p -> {
                    if (p.args.length > 0 && p.args[0] instanceof Application && app == null) {
                        app = (Application) p.args[0];
                        listen();
                    }
                }));
        // The digits' own onDraw: hooking View#draw would run for every view System UI draws,
        // all day. The digit class may come from another class loader (a keyguard plugin), and
        // later: it is hooked when the first digit is made, as the class it really is.
        try {
            hookDigitClass(Class.forName(DIGIT, false, lpparam.classLoader));
        } catch (Throwable t) {
            XLog.i("lock glass: " + DIGIT + " not loadable yet, waiting for the first digit");
        }
        XposedBridge.hookAllConstructors(TextView.class, SafeHook.after("digit", p -> {
            if (isDigit(p.thisObject)) hookDigitClass(p.thisObject.getClass());
        }));
    }

    /** Digit classes whose onDraw is hooked. */
    private static final java.util.Set<Class<?>> HOOKED = new java.util.HashSet<>();

    /** Hooks the onDraw the digit really runs: the nearest class declaring one. */
    private static synchronized void hookDigitClass(Class<?> digit) {
        if (!HOOKED.add(digit)) return;
        Class<?> target = TextView.class;
        for (Class<?> c = digit; c != null && c != TextView.class; c = c.getSuperclass()) {
            if (declaresOnDraw(c)) {
                target = c;
                break;
            }
        }
        if (target != digit && !HOOKED.add(target)) return;
        XposedBridge.hookAllMethods(target, "onDraw", SafeHook.before("onDraw", p -> {
            if (p.args.length == 1 && p.args[0] instanceof Canvas && isDigit(p.thisObject)) {
                drawDigit(p);
            }
        }));
        XLog.i("lock glass draws in " + target.getName() + "#onDraw (loader "
                + digit.getClassLoader() + ")");
    }

    private static boolean declaresOnDraw(Class<?> c) {
        for (java.lang.reflect.Method m : c.getDeclaredMethods()) {
            if (m.getName().equals("onDraw") && m.getParameterTypes().length == 1) return true;
        }
        return false;
    }

    private static boolean isDigit(Object v) {
        Class<?> c = v.getClass();
        Boolean b = IS_DIGIT.get(c);
        if (b == null) {
            b = DIGIT.equals(c.getName());
            IS_DIGIT.put(c, b);
        }
        return b;
    }

    /** Picture and settings from the Home screen; asks for them when System UI starts. */
    private static void listen() {
        BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                try {
                    receive(intent);
                } catch (Throwable t) {
                    XLog.e("lock glass picture", t);
                }
            }
        };
        app.registerReceiver(receiver, new IntentFilter(ACTION_PICTURE),
                Context.RECEIVER_EXPORTED);
        app.sendBroadcast(new Intent(ACTION_REQUEST).setPackage(Settings.LAUNCHER));
        XLog.i("lock glass listening");
        try {
            android.app.WallpaperManager.getInstance(app).addOnColorsChangedListener(
                    (colors, which) -> loadLockPicture(), new Handler(Looper.getMainLooper()));
        } catch (Throwable t) {
            XLog.e("lock wallpaper listener", t);
        }
        loadLockPicture();
    }

    /**
     * The lock screen's own wallpaper, read here (System UI may read it; the launcher may not):
     * the glass then refracts what is behind it. Only a live lock wallpaper has no picture to
     * read, and the Home screen's picture stands in. Read again when the wallpaper's id changes.
     */
    private static volatile Bitmap lockPicture;
    private static String lockSource = "";

    private static void loadLockPicture() {
        new Thread(() -> {
            Bitmap b = null;
            String source;
            try {
                android.app.WallpaperManager wm = android.app.WallpaperManager.getInstance(app);
                int lockId = wm.getWallpaperId(android.app.WallpaperManager.FLAG_LOCK);
                int which = lockId > 0 ? android.app.WallpaperManager.FLAG_LOCK
                        : android.app.WallpaperManager.FLAG_SYSTEM;
                source = which + ":" + wm.getWallpaperId(which);
                if (source.equals(lockSource) && lockPicture != null) return;
                lockSource = source;
                b = readWallpaper(wm, which);
                XLog.i("lock glass: lock wallpaper " + (b == null ? "not readable (live?)"
                        : b.getWidth() + "x" + b.getHeight()) + " from "
                        + (which == android.app.WallpaperManager.FLAG_LOCK ? "the lock screen"
                        : "the Home screen's wallpaper"));
            } catch (Throwable t) {
                XLog.e("lock wallpaper", t);
            }
            Bitmap read = b;
            // The Home screen's picture stands in only when the lock screen's cannot be read:
            // it is decoded then, here, off the main thread.
            Bitmap home = read == null ? homePicture() : null;
            new Handler(Looper.getMainLooper()).post(() -> {
                lockPicture = read;
                if (read == null) {
                    if (home != null) {
                        homePicture = home;
                        usePicture(home, "from the Home screen");
                    }
                    return;
                }
                homePicture = null;
                usePicture(read, "of the lock screen");
            });
        }, "BlurIconsLockWallpaper").start();
    }

    /** The wallpaper's file, decoded at about half the screen's size. */
    private static Bitmap readWallpaper(android.app.WallpaperManager wm, int which)
            throws Exception {
        try (android.os.ParcelFileDescriptor pfd = wm.getWallpaperFile(which)) {
            if (pfd == null) return null;
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            try (java.io.FileInputStream in = new java.io.FileInputStream(
                    pfd.getFileDescriptor())) {
                BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor(), null, o);
                if (o.outWidth <= 0 || o.outHeight <= 0) return null;
                Point size = new Point();
                app.getSystemService(DisplayManager.class).getDisplay(Display.DEFAULT_DISPLAY)
                        .getRealSize(size);
                float cover = Math.max(Math.min(size.x, size.y) / (float) o.outWidth,
                        Math.max(size.x, size.y) / (float) o.outHeight);
                float keep = Math.min(1f, cover * 0.5f);
                int sample = 1;
                while (sample * 2 <= 1f / keep) sample *= 2;
                in.getChannel().position(0);
                BitmapFactory.Options d = new BitmapFactory.Options();
                d.inSampleSize = sample;
                // Drawn only into display lists: a HARDWARE bitmap has the same pixels and
                // keeps no second copy in System UI's memory.
                d.inPreferredConfig = Bitmap.Config.HARDWARE;
                Bitmap b = BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor(), null, d);
                if (b != null) return b;
                in.getChannel().position(0);
                d.inPreferredConfig = Bitmap.Config.ARGB_8888;
                return BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor(), null, d);
            }
        }
    }

    /**
     * The Home screen's picture, kept for when the lock screen's cannot be read: as the JPEG
     * the launcher sent (about 100 KB), decoded only while it is the picture in use.
     */
    private static volatile byte[] homeJpeg;
    private static volatile Bitmap homePicture;

    /** The Home screen's picture, decoded from its JPEG if it is not decoded yet; or null. */
    private static Bitmap homePicture() {
        Bitmap b = homePicture;
        if (b != null) return b;
        byte[] jpeg = homeJpeg;
        return jpeg != null ? decodeJpeg(jpeg) : null;
    }

    /** A JPEG as a HARDWARE bitmap (drawn only into display lists), or as ARGB if it cannot be. */
    private static Bitmap decodeJpeg(byte[] jpeg) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inPreferredConfig = Bitmap.Config.HARDWARE;
        Bitmap b = BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length, o);
        return b != null ? b : BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length);
    }

    /** Gives the clock and the cards this picture to refract. Main thread. */
    private static void usePicture(Bitmap b, String from) {
        mapPicture(b);
        picture = b;
        frost(b);
        state = "picture " + b.getWidth() + "x" + b.getHeight() + " " + from;
        generation++;
        drawnReported = false;
        for (View v : DIGITS.keySet()) v.invalidate();
        try {
            LockNotifications.refreshAll();
        } catch (Throwable t) {
            XLog.e("lock notifications after the picture", t);
        }
        LockScreenDiag.report();
    }

    /** The picture's place on the screen, into {@code out}. */
    static void pictureToScreen(Matrix out) {
        synchronized (PICTURE_TO_SCREEN) {
            out.set(PICTURE_TO_SCREEN);
        }
    }

    private static void receive(Intent intent) {
        int[] home = intent.getIntArrayExtra(EXTRA_HOME_GLASS);
        int[] look = intent.getIntArrayExtra(EXTRA_HOME_LOOK);
        if (home != null && look != null && look.length >= 3) {
            // This process's Config as the launcher's: the cards in the widgets' glass.
            Settings.preview(home, look[0], look[1], look[2]);
            LockWidgetGlass.onSettings();
        }
        int[] s = intent.getIntArrayExtra(EXTRA_SETTINGS);
        if (s != null && s.length >= 12) {
            // An older launcher side sends only the clock's: the rest keep their values.
            int[] merged = settings.clone();
            System.arraycopy(s, 0, merged, 0, Math.min(s.length, merged.length));
            boolean refrost = blurDp(merged) != blurDp(settings);
            settings = merged;
            // Another frost: the frosted copy is made again (the GPU blurs meanwhile).
            Bitmap pic = picture;
            if (refrost && pic != null) {
                frosted = null;
                frost(pic);
            }
            LockButtons.refresh();
        }
        byte[] jpeg = intent.getByteArrayExtra(EXTRA_JPEG);
        if (jpeg != null) {
            homeJpeg = jpeg;
            homePicture = null;
            // The lock screen's own wallpaper wins when it could be read: the Home screen's
            // is then kept as its JPEG only.
            if (lockPicture == null) {
                Bitmap b = decodeJpeg(jpeg);
                if (b != null) {
                    homePicture = b;
                    mapPicture(b);
                    picture = b;
                    frost(b);
                    state = "picture " + b.getWidth() + "x" + b.getHeight()
                            + " from the Home screen";
                }
            }
        }
        generation++;
        drawnReported = false;
        for (View v : DIGITS.keySet()) v.invalidate();
        // The notification cards drawn before the picture came had no glass to draw from.
        try {
            LockNotifications.refreshAll();
        } catch (Throwable t) {
            XLog.e("lock notifications after the picture", t);
        }
        LockScreenDiag.report();
    }

    private static float density() {
        return app != null ? app.getResources().getDisplayMetrics().density : 2.75f;
    }

    /** Makes the frosted copy of {@code b} in the background, then redraws the digits. */
    private static void frost(Bitmap b) {
        int request = ++frostRequest;
        float scale;
        synchronized (PICTURE_TO_SCREEN) {
            scale = PICTURE_TO_SCREEN.mapRadius(1f);
        }
        float sigma = Math.max(0.5f, blurDp(settings)) * density() / Math.max(0.01f, scale);
        new Thread(() -> {
            Bitmap made = null;
            try {
                made = frostedCopy(b, sigma);
            } catch (Throwable t) {
                XLog.e("lock glass frost", t);
            }
            Bitmap f = made;
            new Handler(Looper.getMainLooper()).post(() -> {
                // A newer picture came meanwhile: its own copy is on the way.
                if (request != frostRequest || picture != b) return;
                if (f != null) {
                    synchronized (FROSTED_TO_SCREEN) {
                        synchronized (PICTURE_TO_SCREEN) {
                            FROSTED_TO_SCREEN.set(PICTURE_TO_SCREEN);
                        }
                        FROSTED_TO_SCREEN.preScale(b.getWidth() / (float) f.getWidth(),
                                b.getHeight() / (float) f.getHeight());
                    }
                }
                frosted = f;
                generation++;
                for (View v : DIGITS.keySet()) v.invalidate();
            });
        }, "BlurIconsClockFrost").start();
    }

    /**
     * {@code b} blurred by {@code sigma} of its pixels: halved (each halving an exact 2 by 2
     * mean) until the blur is about 6 px, then box-blurred three times each way, close to a
     * gaussian. A HARDWARE picture is read back first.
     */
    static Bitmap frostedCopy(Bitmap b, float sigma) {
        Bitmap src = b.getConfig() == Bitmap.Config.HARDWARE
                ? b.copy(Bitmap.Config.ARGB_8888, false) : b;
        if (src == null) return null;
        Bitmap cur = src;
        float sg = sigma;
        while (sg > 6f && cur.getWidth() >= 32 && cur.getHeight() >= 32) {
            Bitmap half = Bitmap.createScaledBitmap(cur, cur.getWidth() / 2, cur.getHeight() / 2,
                    true);
            if (cur != b) cur.recycle();
            cur = half;
            sg /= 2f;
        }
        if (cur == b || !cur.isMutable() || cur.getConfig() != Bitmap.Config.ARGB_8888) {
            Bitmap copy = cur.copy(Bitmap.Config.ARGB_8888, true);
            if (cur != b) cur.recycle();
            cur = copy;
        }
        int r = Math.max(1, Math.round(((float) Math.sqrt(4f * sg * sg + 1f) - 1f) / 2f));
        int w = cur.getWidth();
        int h = cur.getHeight();
        int[] px = new int[w * h];
        cur.getPixels(px, 0, w, 0, 0, w, h);
        int[][] ch = new int[3][w * h];
        for (int i = 0; i < px.length; i++) {
            ch[0][i] = (px[i] >> 16) & 0xFF;
            ch[1][i] = (px[i] >> 8) & 0xFF;
            ch[2][i] = px[i] & 0xFF;
        }
        int[] tmp = new int[Math.max(w, h)];
        for (int[] c : ch) {
            for (int pass = 0; pass < 3; pass++) {
                box(c, w, h, r, true, tmp);
                box(c, w, h, r, false, tmp);
            }
        }
        for (int i = 0; i < px.length; i++) {
            px[i] = 0xFF000000 | (ch[0][i] << 16) | (ch[1][i] << 8) | ch[2][i];
        }
        cur.setPixels(px, 0, w, 0, 0, w, h);
        return cur;
    }

    /** The iOS 26 clock's shader, compiled once (main thread). */
    private static RuntimeShader ios26Shader() {
        if (ios26Shader == null) ios26Shader = new RuntimeShader(IOS26_SHADER);
        return ios26Shader;
    }

    /** Centre crop to the screen, like the wallpaper. */
    private static void mapPicture(Bitmap b) {
        Point size = new Point();
        app.getSystemService(DisplayManager.class).getDisplay(Display.DEFAULT_DISPLAY)
                .getRealSize(size);
        int sw = Math.min(size.x, size.y);
        int sh = Math.max(size.x, size.y);
        float s = Math.max(sw / (float) b.getWidth(), sh / (float) b.getHeight());
        synchronized (PICTURE_TO_SCREEN) {
            PICTURE_TO_SCREEN.setScale(s, s);
            PICTURE_TO_SCREEN.postTranslate((sw - b.getWidth() * s) / 2f,
                    (sh - b.getHeight() * s) / 2f);
        }
    }

    private static void drawDigit(MethodHookParam p) {
        View v = (View) p.thisObject;
        Canvas canvas = (Canvas) p.args[0];
        int[] s = settings;
        if (s[ON] == 0 || picture == null || v.getWidth() <= 0 || v.getHeight() <= 0) return;
        Digit d = DIGITS.get(v);
        if (d == null) {
            d = new Digit();
            DIGITS.put(v, d);
        }
        if (!canvas.isHardwareAccelerated()) {
            softwareDraws++;
            hardwareLayer(v);
            if (d.onGpu) {
                // One UI also draws the digits into a bitmap in software (for gradient clock
                // colours) and lays that over them: with the glass on, that copy stays empty.
                p.setResult(null);
                softwareSkipped++;
            }
            stats();
            return;
        }
        hardwareDraws++;
        try {
            if (d.draw(v, canvas, p)) {
                p.setResult(null);
                stats();
                if (!drawnReported) {
                    drawnReported = true;
                    state = state.replace("; drawing the clock as glass", "")
                            + "; drawing the clock as glass";
                    LockScreenDiag.report();
                }
            }
        } catch (Throwable t) {
            XLog.e("lock glass digit", t);
            state = "digit failed: " + t;
            LockScreenDiag.report();
        }
    }

    private static final Map<View, Boolean> SWITCHED = new WeakHashMap<>();
    private static int softwareDraws;
    private static int softwareSkipped;
    private static int hardwareDraws;
    private static String switched = "";
    private static int reportedAt;

    /**
     * A digit drawn into a software layer (One UI does so for some clock colours) cannot get the
     * GPU glass, and shows the original digit: the nearest view with a software layer, the digit
     * or a parent, gets a hardware layer instead. Once per view.
     */
    private static void hardwareLayer(View v) {
        for (View x = v; x != null; ) {
            if (x.getLayerType() == View.LAYER_TYPE_SOFTWARE) {
                View target = x;
                if (SWITCHED.put(target, Boolean.TRUE) == null) {
                    String name = target.getClass().getSimpleName();
                    if (!switched.contains(name)) switched += " " + name;
                    target.post(() -> target.setLayerType(View.LAYER_TYPE_HARDWARE, null));
                }
                return;
            }
            x = x.getParent() instanceof View ? (View) x.getParent() : null;
        }
    }

    /** Draw counts in the status, now and then: shows which way the clock is drawn. */
    private static void stats() {
        int total = softwareDraws + hardwareDraws;
        if (total < reportedAt) return;
        reportedAt = Math.max(1, total) * 2;
        String base = state.replaceAll(" \\[draws.*", "");
        state = base + " [draws: gpu " + hardwareDraws + ", software " + softwareDraws
                + " (skipped " + softwareSkipped + ")"
                + (switched.isEmpty() ? "" : ", software layer turned off on" + switched) + "]";
        LockScreenDiag.report();
    }

    /** One digit's glass: its masks, its effect, and its node following it on screen. */
    private static final class Digit implements ViewTreeObserver.OnPreDrawListener {
        private final RenderNode node = new RenderNode("BlurIconsClockDigit");
        private final Matrix toWindow = new Matrix();
        private final Matrix fromWindow = new Matrix();
        private final float[] recorded = new float[9];
        private final float[] current = new float[9];
        private final Matrix probe = new Matrix();
        private final float[] probed = new float[9];
        /**
         * The glass's size in pixels: the view's, times how much it is enlarged on screen
         * (8.99). One UI 8.5's big clock scales the digits up several times; a glass made at
         * the view's own size was then magnified, its pixels showing as blocks and steps.
         */
        private int width;
        private int height;
        /** Weak: the view is the key of DIGITS, and a clock One UI inflates anew must go. */
        private java.lang.ref.WeakReference<View> viewRef;
        private boolean listening;
        /** The observer this digit listens on, to leave it once the view is detached. */
        private ViewTreeObserver observer;
        /** When the masks were last built (uptime). */
        private long builtAt;
        /**
         * The digit's masks: the glyph as drawn and the same blurred by the bevel, at
         * {@code heldW}x{@code heldH} for {@code heldText}. Rasterizing and blurring them is
         * CPU work of a few milliseconds per digit, so it is done when the glyph or its size
         * really changes, not while One UI animates the clock.
         */
        private Bitmap mask;
        private BitmapShader maskShader;
        /** iOS 26's look: the glyph's distance field and the depth it keeps (px). */
        private Bitmap sdf;
        private BitmapShader sdfShader;
        private float sdfRange;
        /** The glyph as a dome of glass, for its lens (9.05): a map f times smaller. */
        private BitmapShader domeShader;
        private int domeF = 1;
        private float domeSigma;
        private float stroke;
        private final Matrix domeMatrix = new Matrix();
        /** The node shows the frosted picture (else the picture, blurred by the effect). */
        private boolean frostedUsed;
        private int heldW;
        private int heldH;
        private String heldText;
        private int builtColor;
        private int builtGeneration = -1;
        /** The view's size at the last draw, and when it last changed (uptime). */
        private int seenW;
        private int seenH;
        private long sizeChangedAt;
        /** The size the effect was last made for. */
        private int effectW;
        private int effectH;
        /** The masks are stretched to another size (the clock is animating). */
        private boolean stretched;
        /** The size has stopped changing: the next draw builds the masks for it. */
        private boolean settle;
        private final Matrix stretch = new Matrix();
        /** Drawn as glass on the GPU at least once: its software copies can then stay empty. */
        boolean onGpu;
        /**
         * The digit drew nothing into its mask (its text is painted elsewhere, or not yet, as
         * right after a reboot): the glass would be empty, so the clock is left as it is.
         */
        private boolean empty;

        private View view() {
            java.lang.ref.WeakReference<View> r = viewRef;
            return r != null ? r.get() : null;
        }

        /** How many glass pixels a view pixel needs, each way: its scale on screen. */
        private void resolution(View v, int[] out) {
            probe.reset();
            v.transformMatrixToGlobal(probe);
            probe.getValues(probed);
            float sx = (float) Math.hypot(probed[Matrix.MSCALE_X], probed[Matrix.MSKEW_Y]);
            float sy = (float) Math.hypot(probed[Matrix.MSKEW_X], probed[Matrix.MSCALE_Y]);
            int vw = v.getWidth();
            int vh = v.getHeight();
            // In steps of an eighth (an animation does not rebuild on every frame), from an
            // eighth of the view's size (One UI may draw the clock huge and shrink it: a glass
            // made at that size aliased into stripes, its frost and rim too small) to 4 times
            // it, and at most 2 megapixels a digit (its field is made on the main thread).
            float rx = Math.max(0.125f, Math.min(4f, Math.round(sx * 8f) / 8f));
            float ry = Math.max(0.125f, Math.min(4f, Math.round(sy * 8f) / 8f));
            float area = vw * rx * vh * ry;
            if (area > 2e6f) {
                float k = (float) Math.sqrt(2e6f / area);
                rx *= k;
                ry *= k;
            }
            out[0] = Math.max(1, Math.round(vw * rx));
            out[1] = Math.max(1, Math.round(vh * ry));
        }

        private final int[] sized = new int[2];

        boolean draw(View v, Canvas canvas, MethodHookParam p) throws Exception {
            if (view() != v) viewRef = new java.lang.ref.WeakReference<>(v);
            resolution(v, sized);
            width = sized[0];
            height = sized[1];
            int[] s = settings;
            String text = v instanceof TextView ? String.valueOf(((TextView) v).getText()) : "";
            int color = v instanceof TextView ? ((TextView) v).getCurrentTextColor() : Color.WHITE;
            if (width != seenW || height != seenH) {
                seenW = width;
                seenH = height;
                sizeChangedAt = android.os.SystemClock.uptimeMillis();
            }
            boolean sized = width != heldW || height != heldH || mask == null
                    || !text.equals(heldText);
            if (sized && (mask == null || settle || !text.equals(heldText))) {
                build(v, p, s, color);
            } else if (sized) {
                // The lock screen going to Always On Display (and back) resizes and recolours
                // the clock on every frame of the transition. The masks are stretched to the new
                // size meanwhile, and built again once the size has settled (onPreDraw, or
                // settleLater when no frame comes). A digit that drew nothing waits the same
                // way, without the bitmap and the scan on every frame.
                if (empty) {
                    if (!stretched) {
                        stretched = true;
                        askSettle(v);
                    }
                } else if (width != effectW || height != effectH || color != builtColor
                        || generation != builtGeneration) {
                    stretchMasks(s, color);
                }
            } else if (generation != builtGeneration) {
                build(v, p, s, color);
            } else if (!empty && (width != effectW || height != effectH)) {
                // Back at the masks' own size (the transition undone): unstretched.
                maskShader.setLocalMatrix(null);
                if (sdfShader != null) sdfShader.setLocalMatrix(null);
                stretched = false;
                placeDome();
                effect(s, color);
            } else if (color != builtColor) {
                if (!empty) {
                    // Only the colour: the same masks, the tint set again (no CPU work).
                    effect(s, color);
                } else {
                    // A digit first drawn in a colour too faint to shape a mask (One UI starts
                    // the clock transparent): tried again in the new colour, twice a second at
                    // most while the colour keeps changing. One UI may draw nothing more after
                    // the colour has settled, so the retry is asked for when it is too soon.
                    long left = 500 - (android.os.SystemClock.uptimeMillis() - builtAt);
                    if (left <= 0) {
                        build(v, p, s, color);
                    } else if (!retryPosted) {
                        retryPosted = true;
                        v.postDelayed(this::retryLater, left);
                    }
                }
            }
            settle = false;
            if (empty) {
                // Its software copies are the clock now: they must be drawn again.
                if (onGpu) {
                    onGpu = false;
                    state = state.replace("; drawing the clock as glass", "")
                            + "; a digit drew nothing to shape the glass with, clock left as is";
                    LockScreenDiag.report();
                }
                return false;
            }
            if (!record()) return false;
            onGpu = true;
            // The glass's pixels back to the view's: on screen, one to one again.
            int save = canvas.save();
            canvas.scale(v.getWidth() / (float) width, v.getHeight() / (float) height);
            try {
                if (canvas instanceof RecordingCanvas) {
                    ((RecordingCanvas) canvas).drawRenderNode(node);
                } else {
                    // A hardware canvas of another class: same method.
                    canvas.getClass().getMethod("drawRenderNode", RenderNode.class)
                            .invoke(canvas, node);
                }
            } finally {
                canvas.restoreToCount(save);
            }
            if (!listening) {
                listening = true;
                observer = v.getViewTreeObserver();
                observer.addOnPreDrawListener(this);
            }
            return true;
        }

        /** The digit's masks (it is drawn as usual into a bitmap) and its glass effect. */
        private void build(View v, MethodHookParam p, int[] s, int color) throws Exception {
            // Noted first: a digit that draws nothing is not built again until something
            // changes (its masks are empty, there is no effect to make).
            builtColor = color;
            builtGeneration = generation;
            builtAt = android.os.SystemClock.uptimeMillis();
            heldW = width;
            heldH = height;
            heldText = v instanceof TextView ? String.valueOf(((TextView) v).getText()) : "";
            stretched = false;
            try {
                Bitmap drawn = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
                Canvas into = new Canvas(drawn);
                // At the glass's resolution: the glyph drawn as large as it shows.
                into.scale(width / (float) v.getWidth(), height / (float) v.getHeight());
                XposedBridge.invokeOriginalMethod(p.method, v, new Object[]{into});
                // In the status: how much One UI scales the clock, and the glass's size.
                state = state.replaceAll("; digit [0-9]+x[0-9]+ px for [0-9]+x[0-9]+ \\w+", "")
                        + "; digit " + width + "x" + height + " px for " + v.getWidth() + "x"
                        + v.getHeight() + " ios26";
                LockScreenDiag.report();
                // The digit as drawn is the mask: its alpha is the glyph, and the glass reads
                // only that, so the mask keeps one byte a pixel instead of four.
                mask = drawn.extractAlpha();
                drawn.recycle();
                // A digit drawn empty (no glyph yet) gets no glass.
                stroke = strokeWidth(mask);
                empty = stroke < 0f;
                domeShader = null;
                if (empty) {
                    maskShader = null;
                    sdf = null;
                    sdfShader = null;
                    return;
                }
                maskShader = new BitmapShader(mask, Shader.TileMode.CLAMP,
                        Shader.TileMode.CLAMP);
                // iOS 26's edges come from the glyph's distance field.
                sdfRange = IOS26_RANGE_DP * density();
                sdf = GlyphSdf.build(mask, sdfRange, IOS26_SDF_BLUR_DP * density());
                sdfShader = new BitmapShader(sdf, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                effect(s, color);
            } catch (Throwable t) {
                // Nothing half built: the next draw starts over.
                heldW = 0;
                heldH = 0;
                mask = null;
                maskShader = null;
                sdf = null;
                sdfShader = null;
                domeShader = null;
                empty = true;
                throw t;
            }
        }

        /** The masks of {@code heldW}x{@code heldH} stretched to the view's size for now. */
        private void stretchMasks(int[] s, int color) {
            stretch.setScale(width / (float) heldW, height / (float) heldH);
            maskShader.setLocalMatrix(stretch);
            if (sdfShader != null) sdfShader.setLocalMatrix(stretch);
            stretched = true;
            placeDome();
            effect(s, color);
            askSettle(view());
        }

        private boolean settlePosted;
        private boolean retryPosted;

        /** Draws an empty digit again, so a colour it gained meanwhile shapes its glass. */
        private void retryLater() {
            retryPosted = false;
            View v = view();
            if (v != null && v.isAttachedToWindow() && empty) v.invalidate();
        }

        /**
         * The lock screen may draw no frame at all once the clock has settled (Always On
         * Display stays still until the minute changes): the settle is asked for.
         */
        private void askSettle(View v) {
            if (!settlePosted && v != null) {
                settlePosted = true;
                v.postDelayed(this::settleLater, 160);
            }
        }

        /** Builds the masks for the settled size, or waits more while the size still moves. */
        private void settleLater() {
            settlePosted = false;
            View v = view();
            if (!stretched || v == null || !v.isAttachedToWindow()) return;
            if (android.os.SystemClock.uptimeMillis() - sizeChangedAt >= 150) {
                stretched = false;
                settle = true;
                v.invalidate();
            } else {
                settlePosted = true;
                v.postDelayed(this::settleLater, 160);
            }
        }

        /**
         * The glass effect for the masks as they are, in {@code color}. The glyph shader is
         * compiled once for the process: a RenderEffect takes a copy of its inputs and
         * uniforms when it is made, so the one shader serves every digit in turn.
         */
        private void effect(int[] s, int color) {
            builtColor = color;
            builtGeneration = generation;
            effectW = width;
            effectH = height;
            derived(s);
            RuntimeShader glass = ios26Shader();
            glass.setInputShader("mask", maskShader);
            glass.setInputBuffer("sdf", sdfShader);
            glass.setInputBuffer("height", domeShader);
            float unit = density();
            glass.setFloatUniform("range", sdfRange);
            glass.setFloatUniform("unit", unit);
            glass.setFloatUniform("light", LIGHT_X, LIGHT_Y);
            float sx = stretched ? width / (float) heldW : 1f;
            float sy = stretched ? height / (float) heldH : 1f;
            glass.setFloatUniform("hs", domeF * sx, domeF * sy);
            // The candy: the clock's colour, as One UI picks it from the wallpaper.
            glass.setFloatUniform("tone", Color.red(color) / 255f, Color.green(color) / 255f,
                    Color.blue(color) / 255f);
            glass.setFloatUniform("lift", setting(s, C_LIFT, 0.55f));
            glass.setFloatUniform("sat", setting(s, C_SATURATION, 1.6f));
            glass.setFloatUniform("bright", setting(s, BRIGHT, 1.15f));
            glass.setFloatUniform("refr", setting(s, C_REFRACTION, 1f) * 1.2f * domeSigma * sx);
            glass.setFloatUniform("depth", setting(s, C_DEPTH, 0.6f));
            glass.setFloatUniform("rim", setting(s, C_RIM, 1f));
            RenderEffect shade = RenderEffect.createRuntimeShaderEffect(glass, "content");
            frostedUsed = frosted != null;
            if (frostedUsed) {
                node.setRenderEffect(shade);
            } else {
                // No frosted copy yet: the GPU blurs the picture by the same sigma.
                float radius = Math.max(0f, (blurDp(s) * unit - 0.5f) / 0.57735f);
                node.setRenderEffect(RenderEffect.createChainEffect(shade,
                        RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP)));
            }
            node.setPosition(0, 0, width, height);
        }

        /** The dome's map where the glass now is (its own scale, and the stretch if any). */
        private void placeDome() {
            if (domeShader == null) return;
            domeMatrix.setScale(domeF, domeF);
            if (stretched) domeMatrix.postConcat(stretch);
            domeShader.setLocalMatrix(domeMatrix);
        }

        /** The glyph's distance field and dome, made now from the mask when it has none yet. */
        private void derived(int[] s) {
            if (domeShader == null) {
                // The lens as wide as the setting's share of the stroke, made on a map small
                // enough that its blur is about 3 px.
                float bevel = s.length > C_LENS ? Math.max(5, Math.min(80, s[C_LENS])) : 35;
                float st = stroke > 0f ? stroke : strokeWidth(mask);
                domeSigma = Math.max(1.5f * density(), st * bevel / 100f);
                domeF = Math.max(1, Math.round(domeSigma / 3f));
                Bitmap dome = GlyphSdf.height(mask, domeF, domeSigma / domeF);
                domeShader = new BitmapShader(dome, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                placeDome();
            }
            if (sdfShader == null) {
                sdfRange = IOS26_RANGE_DP * density();
                sdf = GlyphSdf.build(mask, sdfRange, IOS26_SDF_BLUR_DP * density());
                sdfShader = new BitmapShader(sdf, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                if (stretched) sdfShader.setLocalMatrix(stretch);
            }
        }

        /** Records the picture under the digit, for where it is now on screen. */
        private boolean record() {
            Bitmap pic = picture;
            Bitmap frost = frostedUsed ? frosted : null;
            View view = view();
            if (pic == null || view == null || view.getWidth() <= 0 || view.getHeight() <= 0) {
                return false;
            }
            toWindow.reset();
            view.transformMatrixToGlobal(toWindow);
            toWindow.getValues(recorded);
            if (!toWindow.invert(fromWindow)) return false;
            RecordingCanvas rc = node.beginRecording(width, height);
            try {
                rc.scale(width / (float) view.getWidth(), height / (float) view.getHeight());
                rc.concat(fromWindow);
                if (frost != null) {
                    synchronized (FROSTED_TO_SCREEN) {
                        rc.concat(FROSTED_TO_SCREEN);
                    }
                    rc.drawBitmap(frost, 0f, 0f, BITMAP_PAINT);
                    return true;
                }
                synchronized (PICTURE_TO_SCREEN) {
                    rc.concat(PICTURE_TO_SCREEN);
                }
                rc.drawBitmap(pic, 0f, 0f, BITMAP_PAINT);
            } finally {
                node.endRecording();
            }
            return true;
        }

        /** Follows the digit as the lock screen animates, re-recording only the glass node. */
        @Override
        public boolean onPreDraw() {
            try {
                View v = view();
                if (v == null || !v.isAttachedToWindow()) {
                    // Gone from the window: this digit's glass goes with it.
                    ViewTreeObserver o = observer;
                    observer = null;
                    listening = false;
                    if (o != null) {
                        try {
                            o.removeOnPreDrawListener(this);
                        } catch (IllegalStateException dead) {
                            // The observer is gone too.
                        }
                    }
                    return true;
                }
                if (mask == null) return true;
                // Enlarged or shrunk on screen without a draw of its own (a parent scaled):
                // drawn again, at the resolution it needs now.
                resolution(v, sized);
                if (sized[0] != width || sized[1] != height) {
                    v.invalidate();
                    return true;
                }
                if (stretched && !settlePosted
                        && android.os.SystemClock.uptimeMillis() - sizeChangedAt > 150) {
                    // The clock has kept its size for a while: masks for it, in the next draw.
                    stretched = false;
                    settle = true;
                    v.invalidate();
                }
                toWindow.reset();
                v.transformMatrixToGlobal(toWindow);
                toWindow.getValues(current);
                for (int i = 0; i < 9; i++) {
                    float limit = i == Matrix.MTRANS_X || i == Matrix.MTRANS_Y ? 0.5f : 0.002f;
                    if (Math.abs(current[i] - recorded[i]) > limit) {
                        record();
                        break;
                    }
                }
            } catch (Throwable t) {
                XLog.e("lock glass follow", t);
            }
            return true;
        }
    }

    /** Average stroke width of the glyph in {@code mask}: twice its area over its outline. */
    private static float strokeWidth(Bitmap mask) {
        int w = mask.getWidth();
        int h = mask.getHeight();
        int[] px = new int[w * h];
        mask.getPixels(px, 0, w, 0, 0, w, h);
        int area = 0;
        int outline = 0;
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int i = y * w + x;
                if ((px[i] >>> 24) < 128) continue;
                area++;
                if (x == 0 || y == 0 || x == w - 1 || y == h - 1
                        || (px[i - 1] >>> 24) < 128 || (px[i + 1] >>> 24) < 128
                        || (px[i - w] >>> 24) < 128 || (px[i + w] >>> 24) < 128) {
                    outline++;
                }
            }
        }
        // A glyph needs a few pixels; fewer is a digit drawn empty (-1).
        if (area < 8) return -1f;
        return outline == 0 ? h * 0.1f : 2f * area / outline;
    }

    private static void box(int[] a, int w, int h, int r, boolean rows, int[] out) {
        int lines = rows ? h : w;
        int len = rows ? w : h;
        int step = rows ? 1 : w;
        int div = 2 * r + 1;
        for (int line = 0; line < lines; line++) {
            int base = rows ? line * w : line;
            int sum = 0;
            for (int i = -r; i <= r; i++) sum += a[base + Math.max(0, Math.min(len - 1, i)) * step];
            for (int i = 0; i < len; i++) {
                out[i] = (sum + div / 2) / div;
                sum += a[base + Math.min(len - 1, i + r + 1) * step]
                        - a[base + Math.max(0, i - r) * step];
            }
            for (int i = 0; i < len; i++) a[base + i * step] = out[i];
        }
    }
}
