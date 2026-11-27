package com.monotonnoe.oneglass.engine;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewParent;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

final class DockLayout {
    private static final String TARGET_RECT_CLASS = "com.honeyspace.transition.anim.floating.utils.UtilsKt";
    private static final String TARGET_RECT_METHOD = "getTargetRect";
    private static View drawing;
    private static int drawingSaved;
    private static int nested;
    private static int targetRectLogged;
    private static boolean targetRectTried;
    private static final Map<View, float[]> PLACES = Collections.synchronizedMap(new WeakHashMap());
    private static final Map<View, float[]> HOME = Collections.synchronizedMap(new WeakHashMap());
    private static final Map<Class<?>, Boolean> IS_HOME = new HashMap();
    private static final Map<Class<?>, Boolean> PLACEABLE = new HashMap();
    private static final Set<Class<?>> DRAW_HOOKED = new HashSet();
    private static final Map<Class<?>, Boolean> IS_DOCK = new HashMap();

    static /* synthetic */ int access$1008() {
        int i = targetRectLogged;
        targetRectLogged = i + 1;
        return i;
    }

    static /* synthetic */ int access$608() {
        int i = nested;
        nested = i + 1;
        return i;
    }

    static /* synthetic */ int access$610() {
        int i = nested;
        nested = i - 1;
        return i;
    }

    private DockLayout() {
    }

    static float[] of(View view) {
        if (PLACES.isEmpty() && HOME.isEmpty()) {
            return null;
        }
        return placeFor(view);
    }

    public static float[] placeFor(View view) {
        float[] fArr = PLACES.isEmpty() ? null : PLACES.get(view);
        if (fArr == null || !inDock(view)) {
            float[] fArr2 = HOME.isEmpty() ? null : HOME.get(view);
            if (fArr2 == null || !onPage(view)) {
                return null;
            }
            return fArr2;
        }
        return fArr;
    }

    static void setHome(View view, float f, float f2, float f3, float f4) {
        boolean z = false;
        if (canPlace(view)) {
            float[] fArr = HOME.get(view);
            boolean z2 = fArr == null;
            if (fArr == null) {
                fArr = new float[6];
                HOME.put(view, fArr);
            }
            fArr[5] = f4;
            if (z2) {
                z = z2;
            } else if (Math.abs(fArr[2] - f) > 0.001f || Math.abs(fArr[3] - f2) > 0.25f || Math.abs(fArr[4] - f3) > 0.25f) {
                z = true;
            }
            if (z) {
                fArr[2] = f;
                fArr[3] = f2;
                fArr[4] = f3;
                view.invalidate();
            }
        }
    }

    static void dropHome(View view) {
        if (!HOME.isEmpty() && HOME.remove(view) != null) {
            view.invalidate();
        }
    }

    private static boolean onPage(View view) {
        int i = 0;
        for (ViewParent parent = view.getParent(); i < 4 && (parent instanceof View); parent = parent.getParent()) {
            if (isHome(parent.getClass())) {
                return true;
            }
            if (isDock(parent.getClass())) {
                return false;
            }
            i++;
        }
        return false;
    }

    private static boolean isHome(Class<?> cls) {
        boolean booleanValue;
        synchronized (IS_HOME) {
            Boolean bool = IS_HOME.get(cls);
            if (bool == null) {
                bool = Boolean.valueOf(cls.getName().endsWith(".WorkspaceCellLayout"));
                IS_HOME.put(cls, bool);
            }
            booleanValue = bool.booleanValue();
        }
        return booleanValue;
    }

    static float[] pendingPlace(View view) {
        if ((PLACES.isEmpty() && HOME.isEmpty()) || drawing == view) {
            return null;
        }
        return placeFor(view);
    }

    static boolean canPlace(View view) {
        Class<?> cls = view.getClass();
        Boolean bool = PLACEABLE.get(cls);
        if (bool == null) {
            bool = Boolean.valueOf(hook(cls));
            PLACEABLE.put(cls, bool);
            if (bool.booleanValue()) {
                hookTargetRect(view);
            }
        }
        return bool.booleanValue();
    }

    static void set(View view, float f, float f2, float f3, float f4, float f5, float f6) {
        if (canPlace(view)) {
            float[] fArr = PLACES.get(view);
            boolean z = fArr == null;
            if (fArr == null) {
                fArr = new float[6];
                PLACES.put(view, fArr);
            }
            fArr[5] = f6;
            if (!z) {
                z = Math.abs(fArr[0] - f) > 0.25f || Math.abs(fArr[1] - f2) > 0.25f || Math.abs(fArr[2] - f3) > 0.001f || Math.abs(fArr[3] - f4) > 0.25f || Math.abs(fArr[4] - f5) > 0.25f;
            }
            if (z) {
                fArr[0] = f;
                fArr[1] = f2;
                fArr[2] = f3;
                fArr[3] = f4;
                fArr[4] = f5;
                view.invalidate();
            }
        }
    }

    static void keep(View[] viewArr, int i) {
        ArrayList arrayList;
        if (PLACES.size() <= i) {
            boolean z = true;
            for (int i2 = 0; i2 < i && z; i2++) {
                z = PLACES.containsKey(viewArr[i2]);
            }
            if (z) {
                return;
            }
        }
        synchronized (PLACES) {
            arrayList = new ArrayList(PLACES.keySet());
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            View view = (View) it.next();
            boolean z2 = false;
            for (int i3 = 0; i3 < i && !z2; i3++) {
                z2 = viewArr[i3] == view;
            }
            if (!z2) {
                PLACES.remove(view);
                if (view != null) {
                    view.invalidate();
                }
            }
        }
    }

    static void clear() {
        ArrayList arrayList;
        if (!PLACES.isEmpty()) {
            synchronized (PLACES) {
                arrayList = new ArrayList(PLACES.keySet());
                PLACES.clear();
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                View view = (View) it.next();
                if (view != null) {
                    view.invalidate();
                }
            }
        }
    }

    private static boolean inDock(View view) {
        int i = 0;
        for (ViewParent parent = view.getParent(); i < 4 && (parent instanceof View); parent = parent.getParent()) {
            if (isDock(parent.getClass())) {
                return true;
            }
            i++;
        }
        return false;
    }

    private static boolean isDock(Class<?> cls) {
        boolean booleanValue;
        synchronized (IS_DOCK) {
            Boolean bool = IS_DOCK.get(cls);
            if (bool == null) {
                bool = Boolean.valueOf(cls.getName().endsWith(".HotseatCellLayout"));
                IS_DOCK.put(cls, bool);
            }
            booleanValue = bool.booleanValue();
        }
        return booleanValue;
    }

    private static boolean hook(Class<?> cls) {
        boolean any = false;
        try {
            for (Class<?> c = cls; c != null; c = c.getSuperclass()) {
                String name = c.getName();
                if (name.startsWith("android.") || name.startsWith("androidx.")) break;
                if (!declares(c, "onDraw", Canvas.class)) continue;
                if (DRAW_HOOKED.add(c)) {
                    any = true;
                    XposedBridge.hookAllMethods(c, "onDraw", new DrawHook());
                    XLog.i("dock: icons drawn at iOS's places in " + name + "#onDraw");
                }
                any = true;
            }
        } catch (Throwable t) {
            XLog.e("dock hooks", t);
            return any;
        }
        if (!any) {
            XLog.i("dock: " + cls.getName()
                    + " has no onDraw of its own, icons left as One UI lays them out");
            return false;
        }
        return true;
    }

    private static void hookTargetRect(View view) {
        if (!targetRectTried) {
            targetRectTried = true;
            try {
                final ClassLoader classLoader = view.getClass().getClassLoader();
                Class<?> cls = null;
                try {
                    cls = Class.forName(TARGET_RECT_CLASS, false, classLoader);
                } catch (Throwable th) {
                }
                if (cls == null || hookTargetRects(cls) <= 0) {
                    XLog.i("dock: no com.honeyspace.transition.anim.floating.utils.UtilsKt#getTargetRect in this One UI Home, looking for it");
                    final String str = view.getContext().getApplicationInfo().sourceDir;
                    Thread thread = new Thread(new Runnable() { // from class: com.monotonnoe.oneglass.engine.DockLayout.1
                        @Override // java.lang.Runnable
                        public void run() {
                            DockLayout.searchTargetRect(classLoader, str);
                        }
                    }, "bluricons-dock");
                    thread.setPriority(1);
                    thread.start();
                }
            } catch (Throwable th2) {
                XLog.e("dock target rect", th2);
            }
        }
    }

    private static int hookTargetRects(Class<?> cls) {
        int hooked = 0;
        try {
            HashSet<String> hashSet = new HashSet<>();
            for (Method method : cls.getDeclaredMethods()) {
                if (Modifier.isStatic(method.getModifiers()) && method.getReturnType() == Rect.class) {
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    boolean z = false;
                    int i2 = 0;
                    for (Class<?> cls2 : parameterTypes) {
                        if (cls2 == View.class) {
                            i2++;
                        }
                        if (cls2 == Drawable.class) {
                            z = true;
                        }
                    }
                    if (i2 != 0) {
                        boolean equals = method.getName().equals(TARGET_RECT_METHOD);
                        boolean z2 = parameterTypes.length == 3 && i2 == 2 && z;
                        if (equals || z2) {
                            hashSet.add(method.getName());
                        }
                    }
                }
            }
            for (String str : hashSet) {
                XposedBridge.hookAllMethods(cls, str, new TargetRectHook());
                XLog.i("dock: an app opens from and closes into the icon's place by " + cls.getName() + "#" + str);
                hooked++;
            }
        } catch (Throwable th) {
            XLog.e("dock target rect in " + cls.getName(), th);
        }
        return hooked;
    }

    static void searchTargetRect(ClassLoader cl, String apk) {
        int classes = 0;
        int hooked = 0;
        try {
            Class<?> dexFile = Class.forName("dalvik.system.DexFile");
            Object dex = dexFile.getConstructor(String.class).newInstance(apk);
            try {
                Enumeration<?> entries = (Enumeration<?>) dexFile.getMethod("entries").invoke(dex);
                ArrayList<String> names = new ArrayList<>();
                while (entries != null && entries.hasMoreElements()) {
                    String n = String.valueOf(entries.nextElement());
                    if (n.startsWith("com.honeyspace.") && n.contains(".transition.")
                            && n.endsWith("Kt") && n.indexOf('$') < 0) {
                        names.add(n);
                    }
                }
                for (String n : names) {
                    classes++;
                    try {
                        hooked += hookTargetRects(Class.forName(n, false, cl));
                    } catch (Throwable ignored) {
                    }
                }
            } finally {
                try {
                    dexFile.getMethod("close").invoke(dex);
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable t) {
            XLog.e("dock target rect search", t);
        }
        if (hooked == 0) {
            XLog.i("dock: no function for the icon's rect found (" + classes
                    + " classes): an app opens from and closes into One UI's own place for the icon");
        }
    }

    private static boolean declares(Class<?> cls, String str, Class<?>... clsArr) {
        try {
            cls.getDeclaredMethod(str, clsArr);
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    private static final class DrawHook extends XC_MethodHook {
        private DrawHook() {
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                if ((!DockLayout.PLACES.isEmpty() || !DockLayout.HOME.isEmpty() || DockLayout.drawing != null) && methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Canvas) && (methodHookParam.thisObject instanceof View)) {
                    View view = (View) methodHookParam.thisObject;
                    if (DockLayout.drawing != view) {
                        float[] placeFor = DockLayout.placeFor(view);
                        if (placeFor != null) {
                            Canvas canvas = (Canvas) methodHookParam.args[0];
                            int save = canvas.save();
                            canvas.translate(placeFor[0], placeFor[1]);
                            canvas.scale(placeFor[2], placeFor[2], placeFor[3], placeFor[4]);
                            View unused = DockLayout.drawing = view;
                            int unused2 = DockLayout.drawingSaved = save;
                            int unused3 = DockLayout.nested = 0;
                        }
                    } else {
                        DockLayout.access$608();
                    }
                }
            } catch (Throwable th) {
                XLog.e("dock draw", th);
            }
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                if (DockLayout.drawing != null && DockLayout.drawing == methodHookParam.thisObject) {
                    if (DockLayout.nested <= 0) {
                        View unused = DockLayout.drawing = null;
                        if (methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Canvas)) {
                            ((Canvas) methodHookParam.args[0]).restoreToCount(DockLayout.drawingSaved);
                        }
                    } else {
                        DockLayout.access$610();
                    }
                }
            } catch (Throwable th) {
                View unused2 = DockLayout.drawing = null;
                XLog.e("dock draw end", th);
            }
        }
    }

    private static final class TargetRectHook extends XC_MethodHook {
        private TargetRectHook() {
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            Rect rect;
            try {
                if ((!DockLayout.PLACES.isEmpty() || !DockLayout.HOME.isEmpty()) && methodHookParam.args != null && (methodHookParam.getResult() instanceof Rect)) {
                    Rect rect2 = (Rect) methodHookParam.getResult();
                    Rect rect3 = null;
                    synchronized (DockLayout.PLACES) {
                        Iterator it = DockLayout.PLACES.entrySet().iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                rect = rect3;
                                break;
                            }
                            Map.Entry entry = (Map.Entry) it.next();
                            View view = (View) entry.getKey();
                            if (view != null) {
                                rect = DockLayout.placed(view, (float[]) entry.getValue(), methodHookParam.args, rect2);
                                if (rect != null) {
                                    break;
                                } else {
                                    rect3 = rect;
                                }
                            }
                        }
                    }
                    if (rect == null) {
                        synchronized (DockLayout.HOME) {
                            Iterator it2 = DockLayout.HOME.entrySet().iterator();
                            Rect rect4 = rect;
                            while (true) {
                                if (!it2.hasNext()) {
                                    rect = rect4;
                                    break;
                                }
                                Map.Entry entry2 = (Map.Entry) it2.next();
                                View view2 = (View) entry2.getKey();
                                if (view2 != null) {
                                    rect = DockLayout.placed(view2, (float[]) entry2.getValue(), methodHookParam.args, rect2);
                                    if (rect != null) {
                                        break;
                                    } else {
                                        rect4 = rect;
                                    }
                                }
                            }
                        }
                    }
                    if (rect != null) {
                        if (DockLayout.targetRectLogged < 4) {
                            DockLayout.access$1008();
                            XLog.i("dock: icon's rect told " + rect2.toShortString() + " -> " + rect.toShortString());
                        }
                        methodHookParam.setResult(rect);
                    }
                }
            } catch (Throwable th) {
                XLog.e("dock target rect", th);
            }
        }
    }

    static Rect placed(View v, float[] place, Object[] views, Rect target) {
        if (target == null || target.isEmpty()) return null;
        View found = null;
        float dx = 0f;
        float dy = 0f;
        View x = v;
        for (int level = 0; level < 3 && x != null && found == null; ) {
            for (Object o : views) {
                if (o == x) {
                    found = x;
                    break;
                }
            }
            if (found != null) break;
            ViewParent p = x.getParent();
            if (!(p instanceof View) || isDock(p.getClass()) || isHome(p.getClass())) return null;
            dx += x.getLeft() - ((View) p).getScrollX();
            dy += x.getTop() - ((View) p).getScrollY();
            level++;
            x = (View) p;
        }
        if (found == null || placeFor(v) != place) return null;
        return placed(place, target, found.getWidth(), found.getHeight(), dx, dy);
    }

    static Rect placed(float[] fArr, Rect rect, int i, int i2, float f, float f2) {
        float f3;
        float f4;
        float f5 = fArr[2];
        float f6 = fArr[5];
        if (f6 > 0.0f && Math.abs(rect.width() - f6) <= 0.25f * f6 && Math.abs(rect.height() - f6) <= f6 * 0.25f) {
            f3 = rect.exactCenterX();
            f4 = rect.exactCenterY();
        } else {
            if (Math.abs(rect.width() - i) > 2 || Math.abs(rect.height() - i2) > 2) {
                return null;
            }
            f3 = fArr[3] + rect.left + f;
            f4 = rect.top + f2 + fArr[4];
        }
        Rect rect2 = new Rect(Math.round(((rect.left - f3) * f5) + f3 + fArr[0]), Math.round(((rect.top - f4) * f5) + f4 + fArr[1]), Math.round(f3 + ((rect.right - f3) * f5) + fArr[0]), Math.round(f4 + (f5 * (rect.bottom - f4)) + fArr[1]));
        return rect2.isEmpty() ? null : rect2;
    }
}
