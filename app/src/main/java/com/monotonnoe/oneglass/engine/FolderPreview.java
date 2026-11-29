package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.LruCache;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import com.monotonnoe.oneglass.engine.IconBlur;
import com.monotonnoe.oneglass.engine.SafeHook;
import java.lang.reflect.Field;
import java.lang.reflect.Member;
import java.lang.reflect.Method;

final class FolderPreview {
    private static final String BG_RENDERER = "com.honeyspace.ui.common.iconview.renderer.FolderBackgroundRenderer";
    private static final int CHILD_LOGS = 8;
    private static final String DRAWER = "com.honeyspace.ui.common.folder.FolderPreviewDrawerImpl";
    private static final String ICON_VIEW = "com.honeyspace.ui.common.iconview.IconViewImpl";
    private static final float PLATE_ALPHA = 0.16f;
    private static final long RESTART_DELAY_MS = 2000;
    private static final float RIM_ALPHA = 0.55f;
    private static final float RIM_BOTTOM = 0.3f;
    private static final float RIM_WIDTH = 0.025f;
    private static final long SETTLE_MS = 15000;
    private static final String SUPPLIER = "com.honeyspace.ui.common.iconview.FolderIconSupplier";
    private static volatile boolean bgLogged;
    private static volatile boolean broken;
    private static Method childBitmap;
    private static int childLogs;
    private static Method drawState;
    private static Field drawer;
    private static Object drawingFolder;
    private static volatile boolean logged;
    private static volatile String madeWith;
    private static Paint painter;
    private static Method position;
    private static Class<?> positionFor;
    private static volatile boolean seen;
    private static Method sizeRatio;
    private static Class<?> sizeRatioFor;
    private static volatile boolean squareLogged;
    private static final Object NONE = new Object();
    private static final LruCache<String, Object> MADE = new LruCache<>(64);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Runnable RESTART = FolderPreview$$Lambda$6.instance;
    private static final ThreadLocal<String> MADE_WHY = new ThreadLocal<>();

    static Object drawingFolder() {
        return drawingFolder;
    }

    private FolderPreview() {
    }

    static void installHooks(ClassLoader classLoader) {
        SafeHook.Body body;
        SafeHook.Body body2;
        SafeHook.Body body3;
        SafeHook.Body body4;
        SafeHook.Body body5;
        try {
            Class<?> cls = Class.forName(ICON_VIEW, false, classLoader);
            Class<?> cls2 = Class.forName(BG_RENDERER, false, classLoader);
            int size = XposedBridge.hookAllMethods(cls, "onDraw", new XC_MethodHook() { // from class: com.monotonnoe.oneglass.engine.FolderPreview.1
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Object obj = methodHookParam.thisObject;
                    if (obj == null || !obj.getClass().getSimpleName().startsWith("FolderIcon")) {
                        obj = null;
                    }
                    Object unused = FolderPreview.drawingFolder = obj;
                }

                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Object unused = FolderPreview.drawingFolder = null;
                }
            }).size();
            body5 = FolderPreview$$Lambda$1.instance;
            XLog.i("folder square hooks: onDraw " + size + ", renderer " + XposedBridge.hookAllMethods(cls2, "draw", SafeHook.before("folder square", body5)).size());
        } catch (Throwable th) {
            XLog.i("folder square: " + th + " (One UI's square stays)");
        }
        try {
            Class<?> cls3 = Class.forName(DRAWER, false, classLoader);
            body4 = FolderPreview$$Lambda$2.instance;
            XLog.i("folder background hooks: " + XposedBridge.hookAllMethods(cls3, "createBackgroundBitmap", SafeHook.after("folder background", body4)).size());
        } catch (Throwable th2) {
            XLog.i("folder background: no com.honeyspace.ui.common.folder.FolderPreviewDrawerImpl (One UI's square stays)");
        }
        try {
            Class<?> cls4 = Class.forName(SUPPLIER, false, classLoader);
            try {
                body3 = FolderPreview$$Lambda$3.instance;
                XLog.i("folder background hooks (createBg): " + XposedBridge.hookAllMethods(cls4, "createBg", SafeHook.after("folder background", body3)).size());
            } catch (Throwable th3) {
                XLog.e("folder background: createBg", th3);
            }
            boolean z = false;
            for (Method method : cls4.getDeclaredMethods()) {
                if ("drawSingleChildIcon".equals(method.getName())) {
                    z = true;
                }
            }
            for (Method method2 : cls4.getDeclaredMethods()) {
                Class<?>[] parameterTypes = method2.getParameterTypes();
                if ("createChildIconBitmap".equals(method2.getName()) && parameterTypes.length == 2 && parameterTypes[1] == Integer.TYPE) {
                    childBitmap = method2;
                } else if ("updateDrawState".equals(method2.getName()) && parameterTypes.length == 1) {
                    drawState = method2;
                }
            }
            try {
                drawer = cls4.getDeclaredField("previewDrawer");
                drawer.setAccessible(true);
            } catch (Throwable th4) {
                drawer = null;
            }
            if (!z || drawState == null || drawer == null) {
                if (childBitmap == null) {
                    XLog.i("folder preview: no createChildIconBitmap (its icons as One UI makes them)");
                    return;
                }
                body = FolderPreview$$Lambda$4.instance;
                int size2 = XposedBridge.hookAllMethods(cls4, "createChildIconBitmap", SafeHook.after("folder preview icon", body)).size();
                int i = 0;
                for (String str : new String[]{"drawChildIcon", "createIconBitmap", "updateIconWithBg"}) {
                    i += deoptimize(cls4, str);
                }
                XLog.i("folder preview hooks (createChildIconBitmap): " + size2 + ", callers deoptimized: " + i);
                return;
            }
            childBitmap.setAccessible(true);
            drawState.setAccessible(true);
            body2 = FolderPreview$$Lambda$5.instance;
            int size3 = XposedBridge.hookAllMethods(cls4, "drawSingleChildIcon", SafeHook.before("folder preview icon", body2)).size();
            String[] strArr = {"drawChildIcon", "createIconBitmap", "updateIconWithBg"};
            int length = strArr.length;
            int i2 = 0;
            int i3 = 0;
            while (i2 < length) {
                int deoptimize = deoptimize(cls4, strArr[i2]) + i3;
                i2++;
                i3 = deoptimize;
            }
            XLog.i("folder preview hooks: " + size3 + ", callers deoptimized: " + i3);
        } catch (Throwable th5) {
            XLog.i("folder preview: no com.honeyspace.ui.common.iconview.FolderIconSupplier (its icons as One UI makes them)");
        }
    }

    static /* synthetic */ void lam$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (FolderDiag.wants("bgRenderer")) {
            Object call = FolderDiag.call(methodHookParam.args.length > 1 ? methodHookParam.args[1] : null, "getFolder");
            FolderDiag.log("bgRenderer", "drawing folder " + FolderDiag.cls(drawingFolder) + ", bare " + bare() + ", background " + FolderDiag.drawable(FolderDiag.call(call, "getBackground")) + ", scale " + FolderDiag.call(call, "getScale") + " -> " + ((drawingFolder == null || !bare()) ? "drawn" : "left out"));
        }
        if (drawingFolder != null && bare()) {
            methodHookParam.setResult((Object) null);
            if (!squareLogged) {
                squareLogged = true;
                XLog.i("folder square: One UI's left out under " + drawingFolder.getClass().getName());
            }
        }
    }

    public static void childMade(XC_MethodHook.MethodHookParam methodHookParam) {
        madeWith = signature();
        if (Config.packPeel) {
            Object result = methodHookParam.getResult();
            if (result instanceof Bitmap) {
                Bitmap bitmap = (Bitmap) result;
                Bitmap make = make(bitmap);
                if (childLogs < CHILD_LOGS) {
                    childLogs++;
                    XLog.i("folder preview: icon " + childLogs + ": " + bitmap.getWidth() + "x" + bitmap.getHeight() + " " + bitmap.getConfig() + " -> " + (make != null ? "peeled" : "left as it is: " + MADE_WHY.get()));
                }
                if (make != null) {
                    methodHookParam.setResult(make);
                }
            }
        }
    }

    private static int deoptimize(Class<?> cls, String str) {
        try {
            Method method = XposedBridge.class.getMethod("deoptimizeMethod", Member.class);
            int i = 0;
            for (Method method2 : cls.getDeclaredMethods()) {
                if (str.equals(method2.getName())) {
                    try {
                        method.invoke(null, method2);
                        i++;
                    } catch (Throwable th) {
                        XLog.e("folder preview: deoptimize " + str, th);
                    }
                }
            }
            return i;
        } catch (Throwable th2) {
            return 0;
        }
    }

    public static void drawChild(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        madeWith = signature();
        FolderDiag.log("drawChild", "packPeel " + Config.packPeel + ", broken " + broken + ", args " + FolderDiag.args(methodHookParam.args));
        if (Config.packPeel && !broken && methodHookParam.args.length >= 4 && (methodHookParam.args[1] instanceof Canvas) && (methodHookParam.args[2] instanceof Integer) && (methodHookParam.args[3] instanceof Integer)) {
            Object obj = methodHookParam.args[0];
            Canvas canvas = (Canvas) methodHookParam.args[1];
            int intValue = ((Integer) methodHookParam.args[2]).intValue();
            int intValue2 = ((Integer) methodHookParam.args[3]).intValue();
            if (obj != null && intValue2 > 0) {
                Object invoke = childBitmap.invoke(methodHookParam.thisObject, obj, Integer.valueOf(intValue2));
                if (!(invoke instanceof Bitmap)) {
                    FolderDiag.log("child", "side " + intValue + " size " + intValue2 + ": child " + FolderDiag.cls(invoke) + ", left to One UI");
                    return;
                }
                Bitmap bitmap = (Bitmap) invoke;
                Bitmap make = make(bitmap);
                FolderDiag.log("child", "side " + intValue + " size " + intValue2 + ": child " + FolderDiag.bmp(bitmap) + " -> " + (make != null ? "peeled" : "not peeled: " + MADE_WHY.get()));
                if (!seen) {
                    seen = true;
                    XLog.i("folder preview: first icon " + bitmap.getWidth() + "x" + bitmap.getHeight() + " (" + bitmap.getConfig() + "), " + (make != null ? "peeled" : "left: " + MADE_WHY.get()));
                }
                if (make != null) {
                    float ratio = ratio(methodHookParam.thisObject);
                    Point position2 = position(obj);
                    if (ratio <= 0.0f || position2 == null) {
                        make.recycle();
                        return;
                    }
                    make.setDensity(canvas.getDensity());
                    float f = ratio * (intValue / (float) intValue2);
                    int save = canvas.save();
                    try {
                        canvas.scale(f, f);
                        canvas.drawBitmap(make, position2.x / f, position2.y / f, painter());
                        canvas.restoreToCount(save);
                        drawState.invoke(methodHookParam.thisObject, obj);
                        methodHookParam.setResult((Object) null);
                    } catch (Throwable th) {
                        canvas.restoreToCount(save);
                        throw th;
                    }
                }
            }
        }
    }

    private static float ratio(Object obj) {
        try {
            Object obj2 = drawer.get(obj);
            if (obj2 == null) {
                return 0.0f;
            }
            if (sizeRatio == null || sizeRatioFor != obj2.getClass()) {
                sizeRatio = obj2.getClass().getMethod("getSizeRatio", new Class[0]);
                sizeRatio.setAccessible(true);
                sizeRatioFor = obj2.getClass();
            }
            return ((Float) sizeRatio.invoke(obj2, new Object[0])).floatValue();
        } catch (Throwable th) {
            fail("getSizeRatio", th);
            return 0.0f;
        }
    }

    private static Point position(Object obj) {
        try {
            if (position == null || positionFor != obj.getClass()) {
                position = obj.getClass().getMethod("getPosition", new Class[0]);
                position.setAccessible(true);
                positionFor = obj.getClass();
            }
            Object invoke = position.invoke(obj, new Object[0]);
            if (invoke instanceof Point) {
                return (Point) invoke;
            }
            return null;
        } catch (Throwable th) {
            fail("getPosition", th);
            return null;
        }
    }

    private static Paint painter() {
        Paint paint;
        Paint paint2 = painter;
        if (paint2 == null) {
            try {
                Field declaredField = Class.forName("com.honeyspace.common.interfaces.folder.FolderPreviewDrawer$Companion", false, drawer.getDeclaringClass().getClassLoader()).getDeclaredField("PAINTER");
                declaredField.setAccessible(true);
                Object obj = declaredField.get(null);
                paint = obj instanceof Paint ? (Paint) obj : paint2;
            } catch (Throwable th) {
                paint = paint2;
            }
            if (paint == null) {
                paint = new Paint(3);
            }
            painter = paint;
            return paint;
        }
        return paint2;
    }

    private static void fail(String str, Throwable th) {
        if (!broken) {
            broken = true;
            XLog.e("folder preview: " + str + " (its icons as One UI makes them)", th);
        }
    }

    static String signature() {
        String str = bare() ? "bare|" : "square|";
        if (!Config.packPeel) {
            return str + "0";
        }
        int glyphTintColor = IconBlur.glyphTintColor();
        return (glyphTintColor != 0 ? IconBlur.glyphColors(16777215 & glyphTintColor) : null) == null ? str + "1" : str + "1/" + Integer.toHexString(glyphTintColor);
    }

    static boolean bare() {
        return Config.blur && Config.glassFolders && Settings.style == 0;
    }

    public static void bareBackground(XC_MethodHook.MethodHookParam methodHookParam) {
        madeWith = signature();
        FolderDiag.log("bareBackground", "bare " + bare() + ", result " + FolderDiag.bmp(methodHookParam.getResult()));
        if (bare()) {
            Object result = methodHookParam.getResult();
            if (result instanceof Bitmap) {
                Bitmap bitmap = (Bitmap) result;
                if (!bitmap.isRecycled() && bitmap.isMutable()) {
                    bitmap.eraseColor(0);
                    if (!bgLogged) {
                        bgLogged = true;
                        XLog.i("folder background: One UI's square cleared (" + bitmap.getWidth() + "x" + bitmap.getHeight() + ")");
                    }
                }
            }
        }
    }

    static boolean stale() {
        String str = madeWith;
        return (str == null || str.equals(signature())) ? false : true;
    }

    static void restartSoon() {
        MAIN.removeCallbacks(RESTART);
        MAIN.postDelayed(RESTART, RESTART_DELAY_MS);
    }

    static /* synthetic */ void lam$static$1() {
        if (stale()) {
            if (SystemClock.uptimeMillis() - Process.getStartUptimeMillis() < SETTLE_MS) {
                XLog.i("folder preview: stale, One UI Home only just started (not restarted)");
            } else {
                XLog.i("folder preview: made with " + madeWith + ", now " + signature() + ", restarting One UI Home");
                Process.killProcess(Process.myPid());
            }
        }
    }

    private static Bitmap make(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        MADE_WHY.set("size " + w + "x" + h);
        if (w < 24 || h < 24 || w > 1024 || h > 1024 || src.isRecycled()) return null;
        Bitmap copy = null;
        try {
            Bitmap argb = src;
            if (src.getConfig() != Bitmap.Config.ARGB_8888) {
                copy = src.copy(Bitmap.Config.ARGB_8888, false);
                if (copy == null) return null;
                argb = copy;
            }
            int[] px = new int[w * h];
            argb.getPixels(px, 0, w, 0, 0, w, h);
            String key = w + "x" + h + "|" + java.util.Arrays.hashCode(px) + "|" + signature();
            Object made = MADE.get(key);
            if (made == NONE) {
                MADE_WHY.set("not a glass pack's icon (seen before)");
                return null;
            }
            if (made instanceof Bitmap && !((Bitmap) made).isRecycled()) {
                return ((Bitmap) made).copy(Bitmap.Config.ARGB_8888, true);
            }
            Bitmap full = PackGlass.peel(argb);
            MADE_WHY.set(PackGlass.whyHere());
            if (full == null) {
                MADE.put(key, NONE);
                return null;
            }
            IconBlur.Peel peel = IconBlur.crop(full);
            Bitmap out = draw(px, w, h, peel);
            peel.bmp.recycle();
            MADE.put(key, out);
            if (!logged) {
                logged = true;
                XLog.i("folder preview: a pack icon peeled (" + w + "x" + h + ")");
            }
            return out.copy(Bitmap.Config.ARGB_8888, true);
        } catch (Throwable t) {
            XLog.e("folder preview icon", t);
            return null;
        } finally {
            if (copy != null) copy.recycle();
        }
    }

    private static Bitmap draw(int[] iArr, int i, int i2, IconBlur.Peel peel) {
        int[] iArr2 = new int[i * i2];
        for (int i3 = 0; i3 < iArr2.length; i3++) {
            iArr2[i3] = Math.min(255, (iArr[i3] >>> 24) * 12) << 24;
        }
        Bitmap createBitmap = Bitmap.createBitmap(iArr2, i, i2, Bitmap.Config.ARGB_8888);
        Bitmap createBitmap2 = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap2);
        Paint paint = new Paint(3);
        paint.setColorFilter(new PorterDuffColorFilter(-16777216, PorterDuff.Mode.SRC_IN));
        paint.setAlpha(Math.round(40.8f));
        canvas.drawBitmap(createBitmap, 0.0f, 0.0f, paint);
        float max = Math.max(1.0f, Math.min(i, i2) * RIM_WIDTH);
        int saveLayer = canvas.saveLayer(0.0f, 0.0f, i, i2, null);
        paint.setColorFilter(new PorterDuffColorFilter(-1, PorterDuff.Mode.SRC_IN));
        paint.setAlpha(255);
        canvas.drawBitmap(createBitmap, 0.0f, 0.0f, paint);
        Paint paint2 = new Paint(3);
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        Matrix matrix = new Matrix();
        matrix.setScale((i - (2.0f * max)) / i, (i2 - (2.0f * max)) / i2, i / 2.0f, i2 / 2.0f);
        canvas.drawBitmap(createBitmap, matrix, paint2);
        Paint paint3 = new Paint();
        paint3.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, Math.round(140.25f) << 24, Math.round(42.075f) << 24, Shader.TileMode.CLAMP));
        paint3.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        canvas.drawRect(0.0f, 0.0f, i, i2, paint3);
        canvas.restoreToCount(saveLayer);
        createBitmap.recycle();
        Bitmap bitmap = peel.bmp;
        Bitmap bitmap2 = null;
        int glyphTintColor = IconBlur.glyphTintColor();
        if (peel.white && glyphTintColor != 0) {
            Bitmap bitmap3 = IconBlur.bake(peel, glyphTintColor).bmp;
            if (bitmap3 != null) {
                bitmap2 = bitmap3;
                bitmap = bitmap3;
            } else {
                bitmap2 = bitmap3;
            }
        }
        canvas.drawBitmap(bitmap, peel.dx, peel.dy, new Paint(3));
        if (bitmap2 != null) {
            bitmap2.recycle();
        }
        return createBitmap2;
    }
}
