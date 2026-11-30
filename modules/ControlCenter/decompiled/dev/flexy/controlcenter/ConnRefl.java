package dev.flexy.controlcenter;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class ConnRefl {
    private static final Set<String> LOGGED = new HashSet();
    private static final Map<String, Method> METHODS = new HashMap();
    private static final Method NONE;

    static {
        Method method = null;
        try {
            method = ConnRefl.class.getDeclaredMethod("none", new Class[0]);
        } catch (Throwable th) {
        }
        NONE = method;
    }

    private ConnRefl() {
    }

    private static void none() {
    }

    static void once(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                if (th == null) {
                    XLog.i(str);
                } else {
                    XLog.e(str, th);
                }
            }
        }
    }

    static Method method(Class<?> cls, String str, int i) {
        Method method;
        if (cls != null) {
            String str2 = cls.getName() + '#' + str + '#' + i;
            synchronized (METHODS) {
                Method method2 = METHODS.get(str2);
                if (method2 != null) {
                    r1 = method2 != NONE ? method2 : null;
                } else {
                    while (cls != null && r1 == null) {
                        try {
                            Method[] declaredMethods = cls.getDeclaredMethods();
                            int length = declaredMethods.length;
                            int i2 = 0;
                            while (true) {
                                if (i2 >= length) {
                                    method = r1;
                                    break;
                                }
                                method = declaredMethods[i2];
                                if (!method.getName().equals(str) || method.getParameterTypes().length != i || method.isBridge()) {
                                    i2++;
                                }
                            }
                        } catch (Throwable th) {
                            method = r1;
                        }
                        cls = cls.getSuperclass();
                        r1 = method;
                    }
                    if (r1 != null) {
                        try {
                            r1.setAccessible(true);
                        } catch (Throwable th2) {
                        }
                    }
                    synchronized (METHODS) {
                        METHODS.put(str2, r1 != null ? r1 : NONE);
                    }
                }
            }
        }
        return r1;
    }

    static boolean has(Object obj, String str, int i) {
        return (obj == null || method(obj.getClass(), str, i) == null) ? false : true;
    }

    static Object call(Object obj, String str, Object... objArr) {
        if (obj == null) {
            return null;
        }
        Method method = method(obj.getClass(), str, objArr.length);
        if (method == null) {
            once("conn: no " + obj.getClass().getName() + "." + str, null);
            return null;
        }
        try {
            return method.invoke(obj, objArr);
        } catch (Throwable th) {
            once("conn: " + obj.getClass().getSimpleName() + "." + str, th);
            return null;
        }
    }

    static boolean run(Object obj, String str, Object... objArr) {
        Method method;
        if (obj == null || (method = method(obj.getClass(), str, objArr.length)) == null) {
            return false;
        }
        try {
            method.invoke(obj, objArr);
            return true;
        } catch (Throwable th) {
            once("conn: " + obj.getClass().getSimpleName() + "." + str, th);
            return false;
        }
    }

    static int callInt(Object obj, String str, int i) {
        Object call = call(obj, str, new Object[0]);
        return call instanceof Integer ? ((Integer) call).intValue() : i;
    }

    static boolean callBool(Object obj, String str, boolean z) {
        Object call = call(obj, str, new Object[0]);
        return call instanceof Boolean ? ((Boolean) call).booleanValue() : z;
    }

    static String callString(Object obj, String str) {
        Object call = call(obj, str, new Object[0]);
        if (call != null) {
            return call.toString();
        }
        return null;
    }

    static int intField(Object obj, String str, int i) {
        Object obj2 = Sys.get(obj, str);
        return obj2 instanceof Integer ? ((Integer) obj2).intValue() : i;
    }

    static Object staticField(String str, String str2) {
        try {
            Field declaredField = Class.forName(str, false, Sys.classLoader()).getDeclaredField(str2);
            declaredField.setAccessible(true);
            return declaredField.get(null);
        } catch (Throwable th) {
            once("conn: no " + str + "." + str2, th);
            return null;
        }
    }
}
