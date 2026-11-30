package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class Sys {
    static final String ACCESS_POINTS = "com.android.systemui.statusbar.connectivity.AccessPointControllerImpl";
    static final String BLUETOOTH = "com.android.systemui.statusbar.policy.BluetoothControllerImpl";
    static final String BLUETOOTH_SEC = "com.android.systemui.statusbar.policy.SBluetoothControllerImpl";
    static final String CAST = "com.android.systemui.statusbar.policy.CastControllerImpl";
    static final String FLASHLIGHT = "com.android.systemui.statusbar.policy.SecFlashlightControllerImpl";
    static final String FLASHLIGHT_AOSP = "com.android.systemui.statusbar.policy.FlashlightControllerImpl";
    static final String GLOBAL_ACTIONS = "com.android.systemui.globalactions.GlobalActionsComponent";
    static final String HOTSPOT = "com.android.systemui.statusbar.policy.HotspotControllerImpl";
    static final String KEYGUARD_STATE = "com.android.systemui.statusbar.policy.KeyguardStateControllerImpl";
    static final String SAMSUNG_GLOBAL_ACTIONS = "com.android.systemui.globalactions.presentation.view.SamsungGlobalActionsDialog";
    static final String TILE = "com.android.systemui.qs.tileimpl.QSTileImpl";
    static final String ZEN = "com.android.systemui.statusbar.policy.ZenModeControllerImpl";
    static final String ZEN_MODES = "com.android.settingslib.notification.modes.ZenModesBackend";
    private static volatile ClassLoader loader;
    private static final Map<String, WeakReference<Object>> OBJECTS = new HashMap();
    private static final Map<String, WeakReference<Object>> TILES_BY_SPEC = new HashMap();
    private static final Map<String, WeakReference<Object>> TILES_BY_CLASS = new HashMap();
    private static final Set<String> LOGGED = new HashSet();
    private static final HashMap<Class<?>, HashMap<String, Object>> FOUND = new HashMap<>();
    private static final Object NOT_FOUND = new Object();

    private Sys() {
    }

    static void installHooks(ClassLoader classLoader) {
        loader = classLoader;
        for (String str : new String[]{ACCESS_POINTS, FLASHLIGHT, FLASHLIGHT_AOSP, CAST, HOTSPOT, ZEN, ZEN_MODES, GLOBAL_ACTIONS, KEYGUARD_STATE}) {
            catchInstances(classLoader, str);
        }
        catchInstances(classLoader, BLUETOOTH_SEC);
        if (has(classLoader, BLUETOOTH)) {
            catchInstances(classLoader, BLUETOOTH);
        }
        try {
            Class<?> cls = Class.forName(TILE, false, classLoader);
            XposedBridge.hookAllConstructors(cls, SafeHook.after("tile ctor", Sys$$Lambda$1.instance));
            XposedBridge.hookAllMethods(cls, "setTileSpec", SafeHook.after("tile spec", Sys$$Lambda$2.instance));
            XLog.i("sys: tile hooks");
        } catch (Throwable th) {
            XLog.e("sys: tiles", th);
        }
    }

    static /* synthetic */ void lambda$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Object obj = methodHookParam.thisObject;
        synchronized (TILES_BY_CLASS) {
            TILES_BY_CLASS.put(obj.getClass().getSimpleName(), new WeakReference<>(obj));
        }
    }

    static /* synthetic */ void lambda$installHooks$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length > 0 && (methodHookParam.args[0] instanceof String)) {
            synchronized (TILES_BY_SPEC) {
                TILES_BY_SPEC.put((String) methodHookParam.args[0], new WeakReference<>(methodHookParam.thisObject));
            }
        }
    }

    private static void catchInstances(ClassLoader classLoader, String str) {
        try {
            XposedBridge.hookAllConstructors(Class.forName(str, false, classLoader), SafeHook.after(str, Sys$$Lambda$3.lambdaFactory$(str)));
        } catch (Throwable th) {
            XLog.e("sys: no " + str, th);
        }
    }

    static /* synthetic */ void lambda$catchInstances$2(String str, XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        synchronized (OBJECTS) {
            OBJECTS.put(str, new WeakReference<>(methodHookParam.thisObject));
        }
    }

    private static void logOnce(String str) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.debug(str);
            }
        }
    }

    static ClassLoader classLoader() {
        return loader;
    }

    static Object instance(String str) {
        Object obj;
        synchronized (OBJECTS) {
            WeakReference<Object> weakReference = OBJECTS.get(str);
            obj = weakReference != null ? weakReference.get() : null;
        }
        return obj;
    }

    static Object accessPoints() {
        return instance(ACCESS_POINTS);
    }

    static Object wifiPickerTracker() {
        return get(accessPoints(), "mWifiPickerTracker");
    }

    static Object bluetooth() {
        Object instance = instance(BLUETOOTH);
        return instance != null ? instance : instance(BLUETOOTH_SEC);
    }

    private static boolean has(ClassLoader classLoader, String str) {
        try {
            Class.forName(str, false, classLoader);
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    static Object localBluetoothManager() {
        return get(bluetooth(), "mLocalBluetoothManager");
    }

    static Object flashlight() {
        return instance(FLASHLIGHT);
    }

    static Object flashlightAosp() {
        return instance(FLASHLIGHT_AOSP);
    }

    static Object cast() {
        return instance(CAST);
    }

    static Object hotspot() {
        return instance(HOTSPOT);
    }

    static Object zen() {
        return instance(ZEN);
    }

    static Object zenModes() {
        Object instance = instance(ZEN_MODES);
        if (instance == null) {
            try {
                Field declaredField = Class.forName(ZEN_MODES, false, loader).getDeclaredField("sInstance");
                declaredField.setAccessible(true);
                return declaredField.get(null);
            } catch (Throwable th) {
                return null;
            }
        }
        return instance;
    }

    static Object globalActions() {
        return instance(GLOBAL_ACTIONS);
    }

    static Object keyguardState() {
        return instance(KEYGUARD_STATE);
    }

    static Object tile(String str) {
        Object obj;
        Object obj2;
        synchronized (TILES_BY_SPEC) {
            WeakReference<Object> weakReference = TILES_BY_SPEC.get(str);
            obj = weakReference != null ? weakReference.get() : null;
        }
        if (obj == null) {
            synchronized (TILES_BY_CLASS) {
                WeakReference<Object> weakReference2 = TILES_BY_CLASS.get(str);
                obj2 = weakReference2 != null ? weakReference2.get() : obj;
            }
        } else {
            obj2 = obj;
        }
        if (obj2 == null) {
            return null;
        }
        if (Boolean.TRUE.equals(call(obj2, "isDestroyed", new Object[0]))) {
            obj2 = null;
        }
        return obj2;
    }

    static List<String> tileSpecs() {
        ArrayList arrayList;
        synchronized (TILES_BY_SPEC) {
            arrayList = new ArrayList(TILES_BY_SPEC.keySet());
        }
        return arrayList;
    }

    static boolean clickTile(String str) {
        Object tile = tile(str);
        if (tile == null) {
            return false;
        }
        if (invoke(tile, "click", new Class[0], new Object[0])) {
            return true;
        }
        return invokeNull(tile, "click");
    }

    static boolean longClickTile(String str) {
        Object tile = tile(str);
        return tile != null && invokeNull(tile, "longClick");
    }

    static int tileState(String str) {
        Object obj = get(call(tile(str), "getState", new Object[0]), "state");
        if (obj instanceof Integer) {
            return ((Integer) obj).intValue();
        }
        return -1;
    }

    static String tileLabel(String str, boolean z) {
        Object obj = get(call(tile(str), "getState", new Object[0]), z ? "secondaryLabel" : "label");
        if (obj != null) {
            return obj.toString();
        }
        return null;
    }

    static Object get(Object obj, String str) {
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

    static Object call(Object obj, String str, Object... objArr) {
        Method find;
        if (obj == null || (find = find(obj.getClass(), str, objArr)) == null) {
            return null;
        }
        try {
            return find.invoke(obj, objArr);
        } catch (Throwable th) {
            XLog.e("call " + str, th);
            return null;
        }
    }

    static Object callStatic(String str, String str2, Object... objArr) {
        try {
            Method find = find(Class.forName(str, false, loader), str2, objArr);
            if (find != null) {
                return find.invoke(null, objArr);
            }
            return null;
        } catch (Throwable th) {
            XLog.e("call " + str + "." + str2, th);
            return null;
        }
    }

    private static boolean invoke(Object obj, String str, Class<?>[] clsArr, Object... objArr) {
        try {
            obj.getClass().getMethod(str, clsArr).invoke(obj, objArr);
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean invokeNull(Object obj, String str) {
        for (Class<?> cls = obj.getClass(); cls != null; cls = cls.getSuperclass()) {
            for (Method method : cls.getDeclaredMethods()) {
                if (method.getName().equals(str) && method.getParameterTypes().length == 1 && !method.getParameterTypes()[0].isPrimitive()) {
                    try {
                        method.setAccessible(true);
                        method.invoke(obj, null);
                        return true;
                    } catch (Throwable th) {
                        XLog.e(str, th);
                        return false;
                    }
                }
            }
        }
        return false;
    }

    private static Method find(Class<?> cls, String str, Object[] objArr) {
        HashMap<String, Object> hashMap;
        StringBuilder sb = new StringBuilder(str);
        int length = objArr.length;
        for (int i = 0; i < length; i++) {
            Object obj = objArr[i];
            sb.append(';').append(obj == null ? "null" : obj.getClass().getName());
        }
        String sb2 = sb.toString();
        synchronized (FOUND) {
            HashMap<String, Object> hashMap2 = FOUND.get(cls);
            Object obj2 = hashMap2 != null ? hashMap2.get(sb2) : null;
            if (obj2 != null) {
                return obj2 == NOT_FOUND ? null : (Method) obj2;
            }
            Method scan = scan(cls, str, objArr);
            synchronized (FOUND) {
                HashMap<String, Object> hashMap3 = FOUND.get(cls);
                if (hashMap3 == null) {
                    HashMap<String, Object> hashMap4 = new HashMap<>();
                    FOUND.put(cls, hashMap4);
                    hashMap = hashMap4;
                } else {
                    hashMap = hashMap3;
                }
                hashMap.put(sb2, scan != null ? scan : NOT_FOUND);
            }
            return scan;
        }
    }

    private static Method scan(Class<?> cls, String str, Object[] objArr) {
        while (cls != null) {
            for (Method method : cls.getDeclaredMethods()) {
                if (method.getName().equals(str)) {
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    if (parameterTypes.length == objArr.length) {
                        boolean z = true;
                        for (int i = 0; i < parameterTypes.length && z; i++) {
                            z = accepts(parameterTypes[i], objArr[i]);
                        }
                        if (z) {
                            try {
                                method.setAccessible(true);
                            } catch (Throwable th) {
                            }
                            return method;
                        }
                    } else {
                        continue;
                    }
                }
            }
            cls = cls.getSuperclass();
        }
        return null;
    }

    private static boolean accepts(Class<?> cls, Object obj) {
        boolean z = false;
        if (obj == null) {
            return !cls.isPrimitive();
        }
        if (cls.isInstance(obj)) {
            return true;
        }
        if (!cls.isPrimitive()) {
            return false;
        }
        Class<?> cls2 = obj.getClass();
        if ((cls == Integer.TYPE && cls2 == Integer.class) || ((cls == Boolean.TYPE && cls2 == Boolean.class) || ((cls == Long.TYPE && cls2 == Long.class) || ((cls == Float.TYPE && cls2 == Float.class) || ((cls == Double.TYPE && cls2 == Double.class) || ((cls == Short.TYPE && cls2 == Short.class) || ((cls == Byte.TYPE && cls2 == Byte.class) || (cls == Character.TYPE && cls2 == Character.class)))))))) {
            z = true;
        }
        return z;
    }
}
