package dev.flexy.controlcenter;

import android.app.ActivityManager;
import android.app.WallpaperManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorSpace;
import android.graphics.HardwareRenderer;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.hardware.HardwareBuffer;
import android.hardware.display.DisplayManager;
import android.media.Image;
import android.media.ImageReader;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.system.Os;
import android.system.OsConstants;
import android.system.StructPollfd;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.SurfaceControl;
import android.view.View;
import android.view.WindowManager;
import dev.flexy.controlcenter.Glass;
import java.io.FileDescriptor;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
final class Backdrop {
    private static final int MAX_STREAM_BYTES = 67108864;
    private static final long MIN_INTERVAL_MS = 120;
    private static final long REFRESH_MIN_MS = 150;
    private static final long SAY_EVERY_MS = 60000;
    static final float SCALE = 0.25f;
    static final float SOFT = 0.3f;
    private static final long STREAM_TIMEOUT_MS = 2000;
    private static final int TYPE_BASE_APPLICATION = 1;
    private static final int TYPE_STATUS_BAR = 2000;
    private static int captures;
    private static volatile Snapshot current;
    private static boolean cycleAsked;
    private static long cycleAt;
    private static boolean cycleKeyguard;
    private static int cycleRotation;
    private static int edgeGen;
    private static Job edgePending;
    private static boolean edgeRunning;
    private static int generation;
    private static Job pending;
    private static RenderNode renderNode;
    private static HardwareRenderer renderer;
    private static boolean running;
    private static Handler worker;
    private static final List<WeakReference<Listener>> LISTENERS = new ArrayList();
    private static final Object LOCK = new Object();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile float sigmaPx = 18.0f;
    private static final HashSet<String> FAILED = new HashSet<>();
    private static final HashMap<String, Long> SAID_AT = new HashMap<>();
    private static long agedAt = Long.MIN_VALUE;
    private static final List<WeakReference<EdgeListener>> EDGE = new ArrayList();

    interface EdgeListener {
        void onEdge(Snapshot snapshot);
    }

    interface Listener {
        void onBackdrop(Snapshot snapshot);
    }

    static final class Snapshot {
        final Bitmap blurred;
        final Glass.Luma luma;
        final int rotation;
        final float scale;
        final int screenH;
        final int screenW;
        final Bitmap sharp;
        final Bitmap soft;
        final String source;
        final long uptime;
        final boolean wallpaper;

        Snapshot(Bitmap bitmap, Bitmap bitmap2, Bitmap bitmap3, float f, int i, int i2, int i3, String str, boolean z) {
            this(bitmap, bitmap2, bitmap3, f, i, i2, i3, str, z, null);
        }

        Snapshot(Bitmap bitmap, Bitmap bitmap2, Bitmap bitmap3, float f, int i, int i2, int i3, String str, boolean z, Glass.Luma luma) {
            this.sharp = bitmap;
            this.soft = bitmap2;
            this.blurred = bitmap3;
            this.scale = f;
            this.screenW = i;
            this.screenH = i2;
            this.rotation = i3;
            this.source = str;
            this.wallpaper = z;
            this.uptime = SystemClock.uptimeMillis();
            this.luma = luma;
        }

        Matrix toView(View view, Matrix matrix) {
            view.getLocationOnScreen(new int[2]);
            matrix.setScale(1.0f / this.scale, 1.0f / this.scale);
            matrix.postTranslate(-r0[0], -r0[Backdrop.TYPE_BASE_APPLICATION]);
            return matrix;
        }

        BitmapShader shader(Bitmap bitmap, View view) {
            BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            bitmapShader.setLocalMatrix(toView(view, new Matrix()));
            return bitmapShader;
        }
    }

    private Backdrop() {
    }

    static void failOnce(String str, Throwable th) {
        synchronized (FAILED) {
            if (FAILED.add(str)) {
                XLog.e(str + " (logged once)", th);
            }
        }
    }

    private static boolean due(String str) {
        boolean z;
        long uptimeMillis = SystemClock.uptimeMillis();
        synchronized (SAID_AT) {
            Long l = SAID_AT.get(str);
            if (l == null || uptimeMillis - l.longValue() >= SAY_EVERY_MS) {
                SAID_AT.put(str, Long.valueOf(uptimeMillis));
                z = true;
            } else {
                z = false;
            }
        }
        return z;
    }

    static boolean refreshTooSoon() {
        return cycleAsked && SystemClock.uptimeMillis() - cycleAt < REFRESH_MIN_MS;
    }

    static void init(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        sigmaPx = (Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels) / 393.0f) * 6.5f;
    }

    static void setPointScale(float f) {
        if (f > 0.0f) {
            sigmaPx = 6.5f * f;
        }
    }

    static Snapshot current() {
        return current;
    }

    static int captures() {
        return captures;
    }

    static void listen(Listener listener) {
        unlisten(listener);
        LISTENERS.add(new WeakReference<>(listener));
        Snapshot snapshot = current;
        if (snapshot != null) {
            listener.onBackdrop(snapshot);
        }
    }

    static void unlisten(Listener listener) {
        for (int size = LISTENERS.size() - 1; size >= 0; size--) {
            Listener listener2 = LISTENERS.get(size).get();
            if (listener2 == null || listener2 == listener) {
                LISTENERS.remove(size);
            }
        }
    }

    static void age(String str) {
        if (current != null) {
            agedAt = SystemClock.uptimeMillis();
        }
    }

    static boolean aged(Snapshot snapshot) {
        return snapshot != null && snapshot.uptime <= agedAt;
    }

    static void forget(String str) {
        generation += TYPE_BASE_APPLICATION;
        cycleAsked = false;
        if (current != null) {
            current = null;
            publish(null);
        }
    }

    static void forgetScreen(String str) {
        Snapshot snapshot = current;
        if (snapshot != null && snapshot.wallpaper) {
            generation += TYPE_BASE_APPLICATION;
            cycleAsked = false;
        } else {
            forget(str);
        }
    }

    static boolean fits(View view) {
        Display display;
        Snapshot snapshot = current;
        if (snapshot == null || (display = view.getDisplay()) == null) {
            return false;
        }
        Point point = new Point();
        display.getRealSize(point);
        return snapshot.rotation == display.getRotation() && snapshot.screenW == point.x && snapshot.screenH == point.y;
    }

    static void endCycle() {
        cycleAsked = false;
    }

    private static final class Job {
        Context ctx;
        int displayId;
        boolean edge;
        int generation;
        int h;
        boolean keyguard;
        int rotation;
        int w;
        String why;

        private Job() {
        }
    }

    static void request(View view, boolean z, boolean z2, String str) {
        if (!SystemBlur.live()) {
            Context context = view.getContext();
            Display display = view.getDisplay();
            Display display2 = display == null ? ((DisplayManager) context.getSystemService(DisplayManager.class)).getDisplay(0) : display;
            if (display2 != null) {
                long uptimeMillis = SystemClock.uptimeMillis();
                int rotation = display2.getRotation();
                if (!((cycleAsked && cycleKeyguard == z && cycleRotation == rotation) ? TYPE_BASE_APPLICATION : false) || (z2 && uptimeMillis - cycleAt >= REFRESH_MIN_MS)) {
                    Snapshot snapshot = current;
                    if (z2 || snapshot == null || snapshot.rotation != rotation || snapshot.wallpaper != z || uptimeMillis - snapshot.uptime >= MIN_INTERVAL_MS) {
                        captures += TYPE_BASE_APPLICATION;
                        cycleAsked = true;
                        cycleKeyguard = z;
                        cycleRotation = rotation;
                        cycleAt = uptimeMillis;
                        Point point = new Point();
                        display2.getRealSize(point);
                        Job job = new Job();
                        job.ctx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
                        job.displayId = display2.getDisplayId();
                        job.w = point.x;
                        job.h = point.y;
                        job.rotation = rotation;
                        job.keyguard = z;
                        job.why = str;
                        job.generation = generation;
                        synchronized (LOCK) {
                            pending = job;
                            if (!running) {
                                running = true;
                                worker().post(Backdrop$$Lambda$1.instance);
                            }
                        }
                    }
                }
            }
        }
    }

    private static Handler worker() {
        Handler handler;
        synchronized (LOCK) {
            if (worker == null) {
                HandlerThread handlerThread = new HandlerThread("CCBackdrop", -2);
                handlerThread.start();
                worker = new Handler(handlerThread.getLooper());
            }
            handler = worker;
        }
        return handler;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void drain() {
        Job job;
        Runnable runnable;
        while (true) {
            synchronized (LOCK) {
                job = pending;
                pending = null;
                if (job == null) {
                    running = false;
                    return;
                }
            }
            try {
                Snapshot capture = capture(job);
                int i = job.generation;
                if (capture != null) {
                    MAIN.post(Backdrop$$Lambda$2.lambdaFactory$(i, capture));
                } else if (job.keyguard) {
                    Handler handler = MAIN;
                    runnable = Backdrop$$Lambda$3.instance;
                    handler.post(runnable);
                }
            } catch (Throwable th) {
                failOnce("backdrop: " + job.why, th);
            }
        }
    }

    static /* synthetic */ void lambda$drain$1(int i, Snapshot snapshot) {
        if (i == generation) {
            publish(snapshot);
        }
    }

    static /* synthetic */ void lambda$drain$2() {
        Snapshot snapshot = current;
        if (snapshot == null || snapshot.wallpaper) {
            return;
        }
        forget("keyguard, nothing usable");
    }

    private static void publish(Snapshot snapshot) {
        current = snapshot;
        for (int size = LISTENERS.size() - 1; size >= 0; size--) {
            Listener listener = LISTENERS.get(size).get();
            if (listener == null) {
                LISTENERS.remove(size);
            } else {
                try {
                    listener.onBackdrop(snapshot);
                } catch (Throwable th) {
                    failOnce("backdrop listener", th);
                }
            }
        }
    }

    static void listenEdge(EdgeListener edgeListener) {
        for (int size = EDGE.size() - 1; size >= 0; size--) {
            EdgeListener edgeListener2 = EDGE.get(size).get();
            if (edgeListener2 == null) {
                EDGE.remove(size);
            } else if (edgeListener2 == edgeListener) {
                return;
            }
        }
        EDGE.add(new WeakReference<>(edgeListener));
    }

    static void unlistenEdge(EdgeListener edgeListener) {
        for (int size = EDGE.size() - 1; size >= 0; size--) {
            EdgeListener edgeListener2 = EDGE.get(size).get();
            if (edgeListener2 == null || edgeListener2 == edgeListener) {
                EDGE.remove(size);
            }
        }
    }

    static void requestEdge(View view, String str) {
        Runnable runnable;
        if (view != null) {
            try {
                Context context = view.getContext();
                Display display = view.getDisplay();
                Display display2 = display == null ? ((DisplayManager) context.getSystemService(DisplayManager.class)).getDisplay(0) : display;
                if (display2 != null) {
                    Point point = new Point();
                    display2.getRealSize(point);
                    Job job = new Job();
                    job.ctx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
                    job.displayId = display2.getDisplayId();
                    job.w = point.x;
                    job.h = point.y;
                    job.rotation = display2.getRotation();
                    job.keyguard = false;
                    job.edge = true;
                    job.why = str;
                    job.generation = edgeGen;
                    synchronized (LOCK) {
                        edgePending = job;
                        if (!edgeRunning) {
                            edgeRunning = true;
                            Handler worker2 = worker();
                            runnable = Backdrop$$Lambda$4.instance;
                            worker2.post(runnable);
                        }
                    }
                }
            } catch (Throwable th) {
                failOnce("backdrop: edge request", th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void edgeDrain() {
        Job job;
        while (true) {
            synchronized (LOCK) {
                job = edgePending;
                edgePending = null;
                if (job == null) {
                    edgeRunning = false;
                    return;
                }
            }
            try {
                Snapshot capture = capture(job);
                int i = job.generation;
                if (capture != null) {
                    MAIN.post(Backdrop$$Lambda$5.lambdaFactory$(i, capture));
                }
            } catch (Throwable th) {
                failOnce("backdrop edge: " + job.why, th);
            }
        }
    }

    static /* synthetic */ void lambda$edgeDrain$4(int i, Snapshot snapshot) {
        if (i == edgeGen) {
            publishEdge(snapshot);
        }
    }

    private static void publishEdge(Snapshot snapshot) {
        for (int size = EDGE.size() - 1; size >= 0; size--) {
            EdgeListener edgeListener = EDGE.get(size).get();
            if (edgeListener == null) {
                EDGE.remove(size);
            } else {
                try {
                    edgeListener.onEdge(snapshot);
                } catch (Throwable th) {
                    failOnce("edge listener", th);
                }
            }
        }
    }

    static void dropEdge(String str) {
        edgeGen += TYPE_BASE_APPLICATION;
        publishEdge(null);
    }

    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    private static Snapshot capture(Job job) {
        String str;
        Bitmap bitmap;
        Bitmap bitmap2;
        Bitmap bitmap3;
        Bitmap bitmap4;
        boolean z = false;
        SystemClock.uptimeMillis();
        int max = Math.max(2, Math.round(job.w * SCALE));
        int max2 = Math.max(2, Math.round(job.h * SCALE));
        if (job.keyguard) {
            str = null;
            bitmap = null;
        } else {
            try {
                str = "sem";
                bitmap = accept(semScreenshot(job.displayId, TYPE_STATUS_BAR, max, max2), max, max2);
            } catch (Throwable th) {
                failOnce("backdrop: SemWindowManager.screenshot", th);
                str = null;
                bitmap = null;
            }
            if (bitmap == null) {
                bitmap = accept(aospCapture(job.displayId), max, max2);
                str = "aosp";
            }
        }
        if (bitmap == null) {
            String[] strArr = new String[TYPE_BASE_APPLICATION];
            bitmap = wallpaper(job.ctx, job.keyguard, max, max2, job.displayId, strArr);
            str = strArr[0];
            z = TYPE_BASE_APPLICATION;
        }
        if (bitmap == null && job.keyguard) {
            try {
                bitmap = accept(semScreenshot(job.displayId, TYPE_STATUS_BAR, max, max2), max, max2);
                str = "sem (keyguard fallback)";
                bitmap2 = bitmap;
            } catch (Throwable th2) {
                bitmap2 = bitmap;
            }
        } else {
            bitmap2 = bitmap;
        }
        if (bitmap2 == null) {
            if (!due("nothing")) {
                return null;
            }
            XLog.i("backdrop: nothing usable for " + job.why);
            return null;
        }
        Glass.Luma of = job.edge ? null : Glass.Luma.of(bitmap2, bitmap2.getWidth() / Math.max(TYPE_BASE_APPLICATION, job.w));
        SystemClock.uptimeMillis();
        Bitmap blur = blur(bitmap2, sigmaPx * SCALE);
        if (job.edge) {
            bitmap4 = null;
        } else {
            try {
                bitmap3 = blur(bitmap2, sigmaPx * SCALE * SOFT);
            } catch (Throwable th3) {
                failOnce("backdrop: light blur", th3);
                bitmap3 = null;
            }
            bitmap4 = bitmap3 == bitmap2 ? null : bitmap3;
        }
        SystemClock.uptimeMillis();
        if (blur != bitmap2) {
            bitmap2.recycle();
            bitmap2 = null;
        }
        return new Snapshot(bitmap2, bitmap4, blur, max / job.w, job.w, job.h, job.rotation, str, z, of);
    }

    static Bitmap semScreenshot(int i, int i2, int i3, int i4) throws Throwable {
        Class<?> cls = Class.forName("com.samsung.android.view.SemWindowManager");
        Object invoke = cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
        Method method = method(cls, "screenshot", Integer.TYPE, Integer.TYPE, Boolean.TYPE, Rect.class, Integer.TYPE, Integer.TYPE, Boolean.TYPE, Integer.TYPE, Boolean.TYPE);
        if (method != null) {
            return (Bitmap) method.invoke(invoke, Integer.valueOf(i), Integer.valueOf(i2), false, new Rect(), Integer.valueOf(i3), Integer.valueOf(i4), false, 0, true);
        }
        Method method2 = method(cls, "screenshot", Integer.TYPE, Integer.TYPE, Boolean.TYPE, Rect.class, Integer.TYPE, Integer.TYPE, Boolean.TYPE, Integer.TYPE);
        if (method2 != null) {
            return (Bitmap) method2.invoke(invoke, Integer.valueOf(i), Integer.valueOf(i2), false, new Rect(), Integer.valueOf(i3), Integer.valueOf(i4), false, 0);
        }
        Method method3 = method(cls, "screenshot", Integer.TYPE, Integer.TYPE, Boolean.TYPE, Rect.class, Integer.TYPE, Integer.TYPE, Boolean.TYPE);
        if (method3 != null) {
            return (Bitmap) method3.invoke(invoke, Integer.valueOf(i), Integer.valueOf(i2), false, new Rect(), Integer.valueOf(i3), Integer.valueOf(i4), false);
        }
        return null;
    }

    private static Bitmap aospCapture(int i) {
        boolean z = false;
        Object[] objArr = new Object[2];
        CountDownLatch countDownLatch = new CountDownLatch(TYPE_BASE_APPLICATION);
        MAIN.post(Backdrop$$Lambda$6.lambdaFactory$(objArr, i, countDownLatch));
        try {
            if (!countDownLatch.await(500L, TimeUnit.MILLISECONDS)) {
                return null;
            }
            Object obj = objArr[0];
            Class cls = (Class) objArr[TYPE_BASE_APPLICATION];
            if (obj == null || cls == null) {
                return null;
            }
            Object invoke = Class.forName(cls.getName() + "$SynchronousScreenCaptureListener").getMethod("getBuffer", new Class[0]).invoke(obj, new Object[0]);
            if (invoke == null) {
                return null;
            }
            Class<?> cls2 = Class.forName(cls.getName() + "$ScreenshotHardwareBuffer");
            try {
                z = ((Boolean) cls2.getMethod("containsSecureLayers", new Class[0]).invoke(invoke, new Object[0])).booleanValue();
            } catch (Throwable th) {
            }
            Bitmap bitmap = (Bitmap) cls2.getMethod("asBitmap", new Class[0]).invoke(invoke, new Object[0]);
            if (z) {
                if (bitmap != null) {
                    bitmap.recycle();
                }
                return null;
            }
            return bitmap;
        } catch (Throwable th2) {
            failOnce("backdrop: captureDisplay result", th2);
            return null;
        }
    }

    static /* synthetic */ void lambda$aospCapture$5(Object[] objArr, int i, CountDownLatch countDownLatch) {
        try {
            objArr[0] = sendCaptureDisplay(i, SCALE, shadeLayers(), objArr);
        } catch (Throwable th) {
            failOnce("backdrop: captureDisplay", th);
        } finally {
            countDownLatch.countDown();
        }
    }

    static Object sendCaptureDisplay(int i, float f, SurfaceControl[] surfaceControlArr, Object[] objArr) throws Throwable {
        Method[] methods = Class.forName("android.view.IWindowManager").getMethods();
        int length = methods.length;
        int i2 = 0;
        Method method = null;
        while (i2 < length) {
            Method method2 = methods[i2];
            Class<?>[] parameterTypes = method2.getParameterTypes();
            if (!method2.getName().equals("captureDisplay") || parameterTypes.length != 3 || parameterTypes[0] != Integer.TYPE) {
                method2 = method;
            }
            i2 += TYPE_BASE_APPLICATION;
            method = method2;
        }
        if (method == null) {
            return null;
        }
        Class<?> cls = method.getParameterTypes()[TYPE_BASE_APPLICATION];
        Class<?> declaringClass = cls.getDeclaringClass();
        Class<?> cls2 = Class.forName(cls.getName() + "$Builder");
        Object newInstance = cls2.getConstructor(new Class[0]).newInstance(new Object[0]);
        try {
            cls2.getMethod("setFrameScale", Float.TYPE).invoke(newInstance, Float.valueOf(f));
        } catch (NoSuchMethodException e) {
        }
        if (surfaceControlArr != null && surfaceControlArr.length > 0) {
            cls2.getMethod("setExcludeLayers", SurfaceControl[].class).invoke(newInstance, surfaceControlArr);
        }
        Object invoke = cls2.getMethod("build", new Class[0]).invoke(newInstance, new Object[0]);
        Object invoke2 = declaringClass.getMethod("createSyncCaptureListener", new Class[0]).invoke(null, new Object[0]);
        method.invoke(Class.forName("android.view.WindowManagerGlobal").getMethod("getWindowManagerService", new Class[0]).invoke(null, new Object[0]), Integer.valueOf(i), invoke, invoke2);
        objArr[TYPE_BASE_APPLICATION] = declaringClass;
        return invoke2;
    }

    private static boolean overlay(int i) {
        return i == TYPE_STATUS_BAR || i == 2040 || i == 2041 || i == 2017 || i == 2014 || i == 2019 || i == 2024 || i == 2020;
    }

    static SurfaceControl[] shadeLayers() {
        ArrayList arrayList;
        ArrayList arrayList2;
        SurfaceControl surfaceControl;
        ArrayList arrayList3 = new ArrayList();
        try {
            Class<?> cls = Class.forName("android.view.WindowManagerGlobal");
            Object invoke = cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
            Object field = field(cls, invoke, "mLock");
            synchronized ((field != null ? field : invoke)) {
                arrayList = new ArrayList((List) field(cls, invoke, "mRoots"));
                arrayList2 = new ArrayList((List) field(cls, invoke, "mParams"));
            }
            Method method = Class.forName("android.view.ViewRootImpl").getMethod("getSurfaceControl", new Class[0]);
            for (int i = 0; i < arrayList.size() && i < arrayList2.size(); i += TYPE_BASE_APPLICATION) {
                WindowManager.LayoutParams layoutParams = (WindowManager.LayoutParams) arrayList2.get(i);
                if (layoutParams != null && overlay(layoutParams.type) && (surfaceControl = (SurfaceControl) method.invoke(arrayList.get(i), new Object[0])) != null && surfaceControl.isValid()) {
                    arrayList3.add(surfaceControl);
                }
            }
        } catch (Throwable th) {
            failOnce("backdrop: shade layers", th);
        }
        return (SurfaceControl[]) arrayList3.toArray(new SurfaceControl[0]);
    }

    static Bitmap wallpaper(Context context, boolean z, int i, int i2, int i3, String[] strArr) {
        int i4;
        WallpaperManager wallpaperManager = WallpaperManager.getInstance(context);
        if (z) {
            try {
                i4 = wallpaperManager.getWallpaperId(2) <= 0 ? TYPE_BASE_APPLICATION : 2;
            } catch (Throwable th) {
                i4 = TYPE_BASE_APPLICATION;
            }
        } else {
            i4 = TYPE_BASE_APPLICATION;
        }
        try {
            Bitmap accept = accept(decode((ParcelFileDescriptor) WallpaperManager.class.getMethod("semGetScreenshotFileDescriptor", Integer.TYPE, Integer.TYPE, Bundle.class).invoke(wallpaperManager, Integer.valueOf(i4), Integer.valueOf(currentUser()), null), i, i2), i, i2);
            if (accept != null) {
                strArr[0] = "wallpaper:sem";
                return accept;
            }
        } catch (Throwable th2) {
            failOnce("backdrop: semGetScreenshotFileDescriptor", th2);
        }
        if (i4 == TYPE_BASE_APPLICATION) {
            try {
                Bitmap accept2 = accept(semScreenshot(i3, TYPE_BASE_APPLICATION, i, i2), i, i2);
                if (accept2 != null) {
                    strArr[0] = "wallpaper:sem-layer";
                    return accept2;
                }
            } catch (Throwable th3) {
            }
            try {
                Bitmap accept3 = accept((Bitmap) Class.forName("android.view.IWindowManager").getMethod("screenshotWallpaper", new Class[0]).invoke(Class.forName("android.view.WindowManagerGlobal").getMethod("getWindowManagerService", new Class[0]).invoke(null, new Object[0]), new Object[0]), i, i2);
                if (accept3 != null) {
                    strArr[0] = "wallpaper:wm";
                    return accept3;
                }
            } catch (Throwable th4) {
            }
        }
        try {
            Bitmap accept4 = accept(decode(wallpaperManager.getWallpaperFile(i4), i, i2), i, i2);
            if (accept4 != null) {
                strArr[0] = "wallpaper:file";
                return accept4;
            }
        } catch (Throwable th5) {
            failOnce("backdrop: getWallpaperFile", th5);
        }
        try {
            Drawable drawable = wallpaperManager.getDrawable(i4);
            Drawable drawable2 = drawable == null ? wallpaperManager.getDrawable() : drawable;
            if (drawable2 != null) {
                Bitmap createBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
                int max = Math.max(TYPE_BASE_APPLICATION, drawable2.getIntrinsicWidth());
                int max2 = Math.max(TYPE_BASE_APPLICATION, drawable2.getIntrinsicHeight());
                float max3 = Math.max(i / max, i2 / max2);
                int round = Math.round(max * max3);
                int round2 = Math.round(max2 * max3);
                drawable2.setBounds((i - round) / 2, (i2 - round2) / 2, round + ((i - round) / 2), round2 + ((i2 - round2) / 2));
                drawable2.draw(new Canvas(createBitmap));
                try {
                    wallpaperManager.forgetLoadedWallpaper();
                } catch (Throwable th6) {
                }
                strArr[0] = "wallpaper:drawable";
                return createBitmap;
            }
        } catch (Throwable th7) {
            failOnce("backdrop: wallpaper drawable", th7);
        }
        return null;
    }

    private static int currentUser() {
        String[] strArr = {"semGetCurrentUser", "getCurrentUser"};
        int length = strArr.length;
        for (int i = 0; i < length; i += TYPE_BASE_APPLICATION) {
            try {
                return ((Integer) ActivityManager.class.getMethod(strArr[i], new Class[0]).invoke(null, new Object[0])).intValue();
            } catch (Throwable th) {
            }
        }
        return 0;
    }

    private static Bitmap decode(ParcelFileDescriptor parcelFileDescriptor, int i, int i2) throws Exception {
        boolean z;
        byte[] readAll;
        int i3 = 0;
        Bitmap bitmap = null;
        if (parcelFileDescriptor != null) {
            try {
                FileDescriptor fileDescriptor = parcelFileDescriptor.getFileDescriptor();
                try {
                    z = OsConstants.S_ISREG(Os.fstat(fileDescriptor).st_mode);
                } catch (Throwable th) {
                    z = false;
                }
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inJustDecodeBounds = true;
                if (z) {
                    BitmapFactory.decodeFileDescriptor(fileDescriptor, null, options);
                    readAll = null;
                } else {
                    int[] iArr = new int[TYPE_BASE_APPLICATION];
                    readAll = readAll(fileDescriptor, iArr);
                    if (readAll != null) {
                        i3 = iArr[0];
                        BitmapFactory.decodeByteArray(readAll, 0, i3, options);
                    }
                }
                if (options.outWidth > 0 && options.outHeight > 0) {
                    float max = Math.max(i / options.outWidth, i2 / options.outHeight);
                    int i4 = TYPE_BASE_APPLICATION;
                    while (i4 * 2 * max <= 1.0f) {
                        i4 *= 2;
                    }
                    BitmapFactory.Options options2 = new BitmapFactory.Options();
                    options2.inSampleSize = i4;
                    options2.inPreferredConfig = Bitmap.Config.ARGB_8888;
                    if (readAll != null) {
                        bitmap = BitmapFactory.decodeByteArray(readAll, 0, i3, options2);
                    } else {
                        Os.lseek(fileDescriptor, 0L, OsConstants.SEEK_SET);
                        bitmap = BitmapFactory.decodeFileDescriptor(fileDescriptor, null, options2);
                    }
                }
            } finally {
                parcelFileDescriptor.close();
            }
        }
        return bitmap;
    }

    private static byte[] readAll(FileDescriptor fileDescriptor, int[] iArr) throws Exception {
        byte[] bArr = new byte[1048576];
        long uptimeMillis = SystemClock.uptimeMillis() + STREAM_TIMEOUT_MS;
        StructPollfd[] structPollfdArr = {new StructPollfd()};
        structPollfdArr[0].fd = fileDescriptor;
        structPollfdArr[0].events = (short) OsConstants.POLLIN;
        int i = 0;
        while (true) {
            if (i == bArr.length) {
                if (bArr.length >= MAX_STREAM_BYTES) {
                    return null;
                }
                bArr = Arrays.copyOf(bArr, Math.min(MAX_STREAM_BYTES, bArr.length * 2));
            }
            long uptimeMillis2 = uptimeMillis - SystemClock.uptimeMillis();
            if (uptimeMillis2 <= 0) {
                return null;
            }
            structPollfdArr[0].revents = (short) 0;
            if (Os.poll(structPollfdArr, (int) uptimeMillis2) <= 0) {
                return null;
            }
            int read = Os.read(fileDescriptor, bArr, i, bArr.length - i);
            if (read > 0) {
                i += read;
            } else {
                if (i == 0) {
                    return null;
                }
                iArr[0] = i;
                return bArr;
            }
        }
    }

    static Bitmap accept(Bitmap bitmap, int i, int i2) {
        Bitmap bitmap2;
        if (bitmap == null || bitmap.getWidth() < 2 || bitmap.getHeight() < 2) {
            return null;
        }
        if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
            if (bitmap.getWidth() == i && bitmap.getHeight() == i2) {
                bitmap2 = bitmap;
            } else {
                try {
                    bitmap2 = gpuRender(bitmap, i, i2, 0.0f);
                } catch (Throwable th) {
                    bitmap2 = null;
                }
                if (bitmap2 == null) {
                    bitmap2 = bitmap;
                }
            }
            Bitmap copy = bitmap2.copy(Bitmap.Config.ARGB_8888, false);
            if (bitmap2 != bitmap) {
                bitmap2.recycle();
            }
            bitmap.recycle();
            if (copy == null) {
                return null;
            }
            bitmap = copy;
        }
        if (bitmap.getWidth() != i || bitmap.getHeight() != i2) {
            Bitmap createBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
            new Canvas(createBitmap).drawBitmap(bitmap, cover(bitmap.getWidth(), bitmap.getHeight(), i, i2), new Paint(6));
            bitmap.recycle();
            bitmap = createBitmap;
        }
        if (!lit(bitmap)) {
            bitmap.recycle();
            return null;
        }
        return bitmap;
    }

    private static Matrix cover(int i, int i2, int i3, int i4) {
        float max = Math.max(i3 / i, i4 / i2);
        Matrix matrix = new Matrix();
        matrix.setScale(max, max);
        matrix.postTranslate((i3 - (i * max)) / 2.0f, (i4 - (max * i2)) / 2.0f);
        return matrix;
    }

    private static boolean lit(Bitmap bitmap) {
        int i = 0;
        for (int i2 = 0; i2 < 8; i2 += TYPE_BASE_APPLICATION) {
            for (int i3 = 0; i3 < 8; i3 += TYPE_BASE_APPLICATION) {
                int pixel = bitmap.getPixel((((i3 * 2) + TYPE_BASE_APPLICATION) * bitmap.getWidth()) / 16, (((i2 * 2) + TYPE_BASE_APPLICATION) * bitmap.getHeight()) / 16);
                int i4 = (((((pixel >> 16) & 255) * 54) + (((pixel >> 8) & 255) * 183)) + ((pixel & 255) * 19)) >> 8;
                if ((pixel >>> 24) > 8 && i4 > 6) {
                    i += TYPE_BASE_APPLICATION;
                }
            }
        }
        return i >= 7;
    }

    static Bitmap blur(Bitmap bitmap, float f) {
        if (f >= 0.6f) {
            try {
                Bitmap gpuRender = gpuRender(bitmap, bitmap.getWidth(), bitmap.getHeight(), f);
                if (gpuRender != null) {
                    return gpuRender;
                }
            } catch (Throwable th) {
                failOnce("backdrop: gpu blur", th);
            }
            return cpuBlur(bitmap, f);
        }
        return bitmap;
    }

    static Bitmap gpuRender(Bitmap bitmap, int i, int i2, float f) {
        Throwable th;
        boolean z;
        boolean z2 = true;
        ImageReader newInstance = ImageReader.newInstance(i, i2, TYPE_BASE_APPLICATION, TYPE_BASE_APPLICATION, 768L);
        HardwareRenderer hardwareRenderer = renderer;
        RenderNode renderNode2 = renderNode;
        if (hardwareRenderer == null || renderNode2 == null) {
            hardwareRenderer = new HardwareRenderer();
            renderNode2 = new RenderNode("CCBackdrop");
            hardwareRenderer.setContentRoot(renderNode2);
            renderer = hardwareRenderer;
            renderNode = renderNode2;
        }
        try {
            hardwareRenderer.setSurface(newInstance.getSurface());
            renderNode2.setPosition(0, 0, i, i2);
            if (f > 0.0f) {
                float max = Math.max(0.0f, (f - 0.5f) / 0.57735f);
                renderNode2.setRenderEffect(RenderEffect.createBlurEffect(max, max, Shader.TileMode.CLAMP));
            } else {
                renderNode2.setRenderEffect(null);
            }
            renderNode2.beginRecording(i, i2).drawBitmap(bitmap, cover(bitmap.getWidth(), bitmap.getHeight(), i, i2), new Paint(2));
            renderNode2.endRecording();
            hardwareRenderer.createRenderRequest().setWaitForPresent(true).syncAndDraw();
            Image acquireNextImage = newInstance.acquireNextImage();
            if (acquireNextImage == null) {
                renderNode2.discardDisplayList();
                try {
                    hardwareRenderer.setSurface(null);
                } catch (Throwable th2) {
                    z2 = false;
                }
                if (!z2) {
                    try {
                        hardwareRenderer.destroy();
                    } catch (Throwable th3) {
                    }
                    renderer = null;
                    renderNode = null;
                }
                newInstance.close();
                return null;
            }
            try {
                try {
                    HardwareBuffer hardwareBuffer = acquireNextImage.getHardwareBuffer();
                    if (hardwareBuffer == null) {
                        renderNode2.discardDisplayList();
                        try {
                            hardwareRenderer.setSurface(null);
                        } catch (Throwable th4) {
                            z2 = false;
                        }
                        if (!z2) {
                            try {
                                hardwareRenderer.destroy();
                            } catch (Throwable th5) {
                            }
                            renderer = null;
                            renderNode = null;
                        }
                        newInstance.close();
                        return null;
                    }
                    Bitmap wrapHardwareBuffer = Bitmap.wrapHardwareBuffer(hardwareBuffer, ColorSpace.get(ColorSpace.Named.SRGB));
                    hardwareBuffer.close();
                    renderNode2.discardDisplayList();
                    try {
                        hardwareRenderer.setSurface(null);
                    } catch (Throwable th6) {
                        z2 = false;
                    }
                    if (!z2) {
                        try {
                            hardwareRenderer.destroy();
                        } catch (Throwable th7) {
                        }
                        renderer = null;
                        renderNode = null;
                    }
                    newInstance.close();
                    return wrapHardwareBuffer;
                } finally {
                    acquireNextImage.close();
                }
            } catch (Throwable th8) {
                th = th8;
                z = TYPE_BASE_APPLICATION;
                renderNode2.discardDisplayList();
                try {
                    hardwareRenderer.setSurface(null);
                } catch (Throwable th9) {
                    z = false;
                }
                if (!z) {
                    try {
                        hardwareRenderer.destroy();
                    } catch (Throwable th10) {
                    }
                    renderer = null;
                    renderNode = null;
                }
                newInstance.close();
                throw th;
            }
        } catch (Throwable th11) {
            th = th11;
            z = false;
        }
    }

    static Bitmap cpuBlur(Bitmap bitmap, float f) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width * height];
        int[] iArr2 = new int[width * height];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int[] boxes = boxes(f, 3);
        int length = boxes.length;
        for (int i = 0; i < length; i += TYPE_BASE_APPLICATION) {
            int i2 = boxes[i];
            box(iArr, iArr2, width, height, (i2 - 1) / 2, true);
            box(iArr2, iArr, width, height, (i2 - 1) / 2, false);
        }
        Bitmap createBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        createBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return createBitmap;
    }

    private static int[] boxes(float f, int i) {
        int floor = (int) Math.floor(Math.sqrt((((f * 12.0d) * f) / i) + 1.0d));
        if (floor % 2 == 0) {
            floor--;
        }
        int i2 = floor + 2;
        long round = Math.round((((((f * 12.0d) * f) - ((i * floor) * floor)) - ((i * 4.0d) * floor)) - (3.0d * i)) / (((-4.0d) * floor) - 4.0d));
        int[] iArr = new int[i];
        for (int i3 = 0; i3 < i; i3 += TYPE_BASE_APPLICATION) {
            iArr[i3] = ((long) i3) < round ? floor : i2;
        }
        return iArr;
    }

    private static void box(int[] iArr, int[] iArr2, int i, int i2, int i3, boolean z) {
        if (i3 <= 0) {
            System.arraycopy(iArr, 0, iArr2, 0, iArr.length);
            return;
        }
        int i4 = z ? i2 : i;
        if (z) {
            i2 = i;
        }
        int i5 = z ? TYPE_BASE_APPLICATION : i;
        float f = 1.0f / ((i3 + i3) + TYPE_BASE_APPLICATION);
        for (int i6 = 0; i6 < i4; i6 += TYPE_BASE_APPLICATION) {
            int i7 = z ? i6 * i : i6;
            int i8 = 0;
            int i9 = 0;
            int i10 = 0;
            int i11 = 0;
            for (int i12 = -i3; i12 <= i3; i12 += TYPE_BASE_APPLICATION) {
                int i13 = iArr[(Math.min(i2 - 1, Math.max(0, i12)) * i5) + i7];
                i8 += i13 >>> 24;
                i9 += (i13 >> 16) & 255;
                i10 += (i13 >> 8) & 255;
                i11 += i13 & 255;
            }
            for (int i14 = 0; i14 < i2; i14 += TYPE_BASE_APPLICATION) {
                iArr2[(i14 * i5) + i7] = (Math.round(i8 * f) << 24) | (Math.round(i9 * f) << 16) | (Math.round(i10 * f) << 8) | Math.round(i11 * f);
                int i15 = iArr[(Math.max(0, i14 - i3) * i5) + i7];
                int i16 = iArr[(Math.min(i2 - 1, i14 + i3 + TYPE_BASE_APPLICATION) * i5) + i7];
                i8 += (i16 >>> 24) - (i15 >>> 24);
                i9 += ((i16 >> 16) & 255) - ((i15 >> 16) & 255);
                i10 += ((i16 >> 8) & 255) - ((i15 >> 8) & 255);
                i11 += (i16 & 255) - (i15 & 255);
            }
        }
    }

    static Bitmap semBlur(Bitmap bitmap, float f) {
        try {
            Class<?> cls = Class.forName("com.samsung.android.graphics.SemGfxImageFilter");
            Object newInstance = cls.getConstructor(new Class[0]).newInstance(new Object[0]);
            cls.getMethod("setBlurRadius", Float.TYPE).invoke(newInstance, Float.valueOf(f));
            return (Bitmap) cls.getMethod("applyToBitmap", Bitmap.class).invoke(newInstance, bitmap);
        } catch (Throwable th) {
            failOnce("backdrop: SemGfxImageFilter", th);
            return null;
        }
    }

    private static Method method(Class<?> cls, String str, Class<?>... clsArr) {
        try {
            return cls.getMethod(str, clsArr);
        } catch (NoSuchMethodException e) {
            return null;
        }
    }

    private static Object field(Class<?> cls, Object obj, String str) {
        Object obj2 = null;
        while (cls != null) {
            try {
                Field declaredField = cls.getDeclaredField(str);
                declaredField.setAccessible(true);
                obj2 = declaredField.get(obj);
                break;
            } catch (NoSuchFieldException e) {
                cls = cls.getSuperclass();
            } catch (Throwable th) {
            }
        }
        return obj2;
    }
}
