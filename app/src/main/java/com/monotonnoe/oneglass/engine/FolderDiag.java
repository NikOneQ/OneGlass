package com.monotonnoe.oneglass.engine;

import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.view.View;
import android.view.ViewParent;
import android.widget.TextView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

final class FolderDiag {
    private static final String BG_RENDERER = "com.honeyspace.ui.common.iconview.renderer.FolderBackgroundRenderer";
    private static final String DRAWER = "com.honeyspace.ui.common.folder.FolderPreviewDrawerImpl";
    private static final String FOLDER_VIEW = "com.honeyspace.ui.common.iconview.FolderIconViewImpl";
    private static final String ICON_VIEW = "com.honeyspace.ui.common.iconview.IconViewImpl";
    private static final int MAX = 12;
    static final boolean ON = false;
    private static final String RENDER_MANAGER = "com.honeyspace.ui.common.iconview.renderer.DefaultIconRenderManager";
    private static final String SUPPLIER = "com.honeyspace.ui.common.iconview.FolderIconSupplier";
    private static boolean versionLogged;
    private static final Map<String, Integer> COUNTS = new HashMap();
    private static final Map<Object, Boolean> VIEWS_SEEN = new WeakHashMap();

    private FolderDiag() {
    }

    static void log(String str, String str2) {
    }

    static boolean wants(String str) {
        return ON;
    }

    static String cls(Object obj) {
        return obj == null ? "null" : obj.getClass().getName();
    }

    static String bmp(Object obj) {
        if (!(obj instanceof Bitmap)) {
            return cls(obj);
        }
        Bitmap bitmap = (Bitmap) obj;
        if (bitmap.isRecycled()) {
            return "Bitmap(recycled)";
        }
        return "Bitmap " + bitmap.getWidth() + "x" + bitmap.getHeight() + " " + bitmap.getConfig() + (bitmap.isMutable() ? " mutable" : "") + " d" + bitmap.getDensity() + " centre " + Integer.toHexString(safePixel(bitmap, bitmap.getWidth() / 2, bitmap.getHeight() / 2)) + " corner " + Integer.toHexString(safePixel(bitmap, Math.max(0, bitmap.getWidth() / 10), Math.max(0, bitmap.getHeight() / 10)));
    }

    private static int safePixel(Bitmap bitmap, int i, int i2) {
        try {
            if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                return -1;
            }
            return bitmap.getPixel(i, i2);
        } catch (Throwable th) {
            return -1;
        }
    }

    static String drawable(Object obj) {
        if (!(obj instanceof Drawable)) {
            return bmp(obj);
        }
        Drawable drawable = (Drawable) obj;
        String str = drawable.getClass().getName() + " bounds " + drawable.getBounds().toShortString() + " intrinsic " + drawable.getIntrinsicWidth() + "x" + drawable.getIntrinsicHeight() + " alpha " + drawable.getAlpha();
        return drawable instanceof BitmapDrawable ? str + " [" + bmp(((BitmapDrawable) drawable).getBitmap()) + "]" : str;
    }

    static String args(Object[] objArr) {
        if (objArr == null) {
            return "()";
        }
        StringBuilder sb = new StringBuilder("(");
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < objArr.length) {
                if (i2 > 0) {
                    sb.append(", ");
                }
                Object obj = objArr[i2];
                if (obj instanceof Bitmap) {
                    sb.append(bmp(obj));
                } else if (obj instanceof Drawable) {
                    sb.append(drawable(obj));
                } else if (obj instanceof List) {
                    sb.append("List size ").append(((List) obj).size());
                } else if ((obj instanceof Number) || (obj instanceof Boolean) || (obj instanceof String)) {
                    sb.append(obj);
                } else {
                    sb.append(cls(obj));
                }
                i = i2 + 1;
            } else {
                return sb.append(')').toString();
            }
        }
    }

    private static String sig(Method method) {
        StringBuilder append = new StringBuilder(method.getName()).append('(');
        Class<?>[] parameterTypes = method.getParameterTypes();
        for (int i = 0; i < parameterTypes.length; i++) {
            if (i > 0) {
                append.append(',');
            }
            append.append(parameterTypes[i].getSimpleName());
        }
        append.append(')').append(method.getReturnType().getSimpleName());
        if (Modifier.isPrivate(method.getModifiers())) {
            append.append(" private");
        }
        return append.toString();
    }

    static void install(ClassLoader classLoader) {
    }

    /* renamed from: com.monotonnoe.oneglass.engine.FolderDiag$1, reason: invalid class name */
    class AnonymousClass1 extends XC_MethodHook {
        AnonymousClass1() {
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                Object obj = methodHookParam.thisObject;
                if (obj != null && obj.getClass().getSimpleName().startsWith("Folder") && methodHookParam.args.length > 0 && (methodHookParam.args[0] instanceof Canvas)) {
                    FolderDiag.onFolderDraw((View) obj, (Canvas) methodHookParam.args[0]);
                }
            } catch (Throwable th) {
                XLog.e("folder diag view", th);
            }
        }
    }

    /* renamed from: com.monotonnoe.oneglass.engine.FolderDiag$2, reason: invalid class name */
    class AnonymousClass2 extends XC_MethodHook {
        AnonymousClass2() {
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                if (methodHookParam.args.length > 1 && FolderPreview.drawingFolder() != null && FolderDiag.wants("renderers")) {
                    FolderDiag.log("renderers", FolderDiag.fields(methodHookParam.args[1]) + "; renderer: " + FolderDiag.fields(FolderDiag.call(methodHookParam.args[1], "getRenderer")) + "; folder: " + FolderDiag.fields(FolderDiag.call(methodHookParam.args[1], "getFolder")));
                }
            } catch (Throwable th) {
                XLog.e("folder diag renderers", th);
            }
        }
    }

    private static void describe(ClassLoader classLoader, String str, String... strArr) {
        try {
            Class<?> cls = Class.forName(str, ON, classLoader);
            StringBuilder append = new StringBuilder("folder diag install: ").append(str).append(" extends ").append(cls.getSuperclass() != null ? cls.getSuperclass().getName() : "-").append(':');
            for (String str2 : strArr) {
                boolean z = false;
                for (Method method : cls.getDeclaredMethods()) {
                    if (method.getName().equals(str2)) {
                        z = true;
                        append.append(' ').append(sig(method)).append(';');
                    }
                }
                if (!z) {
                    append.append(' ').append(str2).append(" (not declared);");
                }
            }
            XLog.i(append.toString());
        } catch (Throwable th) {
            XLog.i("folder diag install: no class " + str);
        }
    }

    private static void hook(ClassLoader classLoader, String str, String str2, final String str3, final boolean z) {
        try {
            XLog.i("folder diag install: hook " + str + "#" + str2 + ": " + XposedBridge.hookAllMethods(Class.forName(str, ON, classLoader), str2, new XC_MethodHook() { // from class: com.monotonnoe.oneglass.engine.FolderDiag.3
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    if (!z) {
                        try {
                            if (FolderDiag.wants(str3)) {
                                FolderDiag.log(str3, "this " + FolderDiag.cls(methodHookParam.thisObject) + " args " + FolderDiag.args(methodHookParam.args));
                            }
                        } catch (Throwable th) {
                            XLog.e("folder diag " + str3, th);
                        }
                    }
                }

                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    if (z) {
                        try {
                            if (FolderDiag.wants(str3)) {
                                FolderDiag.log(str3, "args " + FolderDiag.args(methodHookParam.args) + " -> " + FolderDiag.drawable(methodHookParam.getResult()));
                            }
                        } catch (Throwable th) {
                            XLog.e("folder diag " + str3, th);
                        }
                    }
                }
            }).size());
        } catch (Throwable th) {
            XLog.i("folder diag install: hook " + str + "#" + str2 + ": " + th);
        }
    }

    private static void hookFolderOnly(ClassLoader classLoader, String str, String str2, final String str3) {
        try {
            XLog.i("folder diag install: hook " + str + "#" + str2 + ": " + XposedBridge.hookAllMethods(Class.forName(str, ON, classLoader), str2, new XC_MethodHook() { // from class: com.monotonnoe.oneglass.engine.FolderDiag.4
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    try {
                        Object obj = methodHookParam.thisObject;
                        if (obj != null && obj.getClass().getSimpleName().startsWith("Folder") && FolderDiag.wants(str3)) {
                            FolderDiag.log(str3, FolderDiag.cls(obj) + " " + FolderDiag.label(obj) + " args " + FolderDiag.args(methodHookParam.args));
                        }
                    } catch (Throwable th) {
                        XLog.e("folder diag " + str3, th);
                    }
                }
            }).size());
        } catch (Throwable th) {
            XLog.i("folder diag install: hook " + str + "#" + str2 + ": " + th);
        }
    }

    public static String label(Object obj) {
        if (!(obj instanceof TextView)) {
            return "";
        }
        CharSequence text = ((TextView) obj).getText();
        StringBuilder append = new StringBuilder().append("\"");
        if (text == null) {
            text = "";
        }
        return append.append((Object) text).append("\"").toString();
    }

    public static void onFolderDraw(View view, Canvas canvas) {
        int i = 0;
        if (!versionLogged) {
            versionLogged = true;
            try {
                PackageInfo packageInfo = view.getContext().getPackageManager().getPackageInfo(view.getContext().getPackageName(), 0);
                XLog.i("folder diag launcher: " + view.getContext().getPackageName() + " " + packageInfo.versionName + " (" + packageInfo.getLongVersionCode() + "), Android " + Build.VERSION.RELEASE + " " + Build.DISPLAY);
            } catch (Throwable th) {
                XLog.i("folder diag launcher: " + th);
            }
        }
        synchronized (VIEWS_SEEN) {
            if (!VIEWS_SEEN.containsKey(view)) {
                if (VIEWS_SEEN.size() < MAX) {
                    VIEWS_SEEN.put(view, Boolean.TRUE);
                    StringBuilder sb = new StringBuilder();
                    sb.append(cls(view)).append(' ').append(label(view)).append(' ').append(view.getWidth()).append('x').append(view.getHeight()).append(" alpha ").append(view.getAlpha()).append(" scale ").append(view.getScaleX()).append(" hw canvas ").append(canvas.isHardwareAccelerated());
                    if (view instanceof TextView) {
                        Drawable[] compoundDrawables = ((TextView) view).getCompoundDrawables();
                        sb.append("; top drawable ").append(compoundDrawables.length > 1 ? drawable(compoundDrawables[1]) : "-");
                    }
                    sb.append("; view background ").append(drawable(view.getBackground()));
                    sb.append("; getIcon ").append(drawable(call(view, "getIcon")));
                    Object call = call(view, "getFolderBackground");
                    sb.append("; folderBackground ").append(cls(call)).append(" drawable ").append(drawable(call(call, "getDrawable"))).append(" scale ").append(call(call, "getScale"));
                    Object call2 = call(view, "getIconSupplier");
                    sb.append("; supplier ").append(cls(call2));
                    if (call2 != null) {
                        sb.append(" drawOnlyIcon ").append(call(call2, "getDrawOnlyIcon")).append(" icon ").append(drawable(call(call2, "getIcon"))).append(" iconWithBg ").append(drawable(call(call2, "getIconWithBg")));
                    }
                    sb.append("; render manager ").append(cls(field(view, "iconRenderManager")));
                    sb.append("; parents");
                    ViewParent parent = view.getParent();
                    while (i < 5 && parent != null) {
                        sb.append(i == 0 ? " " : " < ").append(parent.getClass().getName());
                        parent = parent.getParent();
                        i++;
                    }
                    sb.append("; module: blur ").append(Config.blur).append(" glassFolders ").append(Config.glassFolders).append(" style ").append(Settings.style).append(" packPeel ").append(Config.packPeel).append(" bare ").append(FolderPreview.bare()).append(" cellGlass covers ").append(CellGlass.covers(view));
                    log("view", sb.toString());
                }
            }
        }
    }

    static Object call(Object obj, String str) {
        Object obj2 = null;
        if (obj == null) {
            return null;
        }
        for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
            try {
                Method declaredMethod = cls.getDeclaredMethod(str, new Class[0]);
                declaredMethod.setAccessible(true);
                return declaredMethod.invoke(obj, new Object[0]);
            } catch (NoSuchMethodException e) {
            } catch (Throwable th) {
                return "<" + th.getClass().getSimpleName() + ">";
            }
        }
        return obj2;
    }

    static Object field(Object obj, String str) {
        Object obj2 = null;
        if (obj != null) {
            for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
                try {
                    Field declaredField = cls.getDeclaredField(str);
                    declaredField.setAccessible(true);
                    obj2 = declaredField.get(obj);
                    break;
                } catch (NoSuchFieldException e) {
                } catch (Throwable th) {
                }
            }
        }
        return obj2;
    }

    static String fields(Object obj) {
        if (obj == null) {
            return "null";
        }
        StringBuilder append = new StringBuilder(obj.getClass().getSimpleName()).append('{');
        for (Field field : obj.getClass().getDeclaredFields()) {
            if (!Modifier.isStatic(field.getModifiers())) {
                try {
                    field.setAccessible(true);
                    Object obj2 = field.get(obj);
                    append.append(field.getName()).append('=');
                    if ((obj2 instanceof Drawable) || (obj2 instanceof Bitmap)) {
                        append.append(drawable(obj2));
                    } else if ((obj2 instanceof Number) || (obj2 instanceof Boolean)) {
                        append.append(obj2);
                    } else {
                        append.append(cls(obj2));
                    }
                    append.append(", ");
                } catch (Throwable th) {
                    append.append(field.getName()).append("=?, ");
                }
            }
        }
        return append.append('}').toString();
    }
}
