package dev.flexy.controlcenter;

import android.content.Context;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class PanelSwitch {
    private static Class<?> adapterClass;
    private static Field composeAdapter;
    private static Field divider;
    private static Method handleTouch;
    private static Method isReversed;
    private static Method jumpTo;
    private static boolean loggedFail;
    private static boolean loggedJump;
    private static boolean loggedSlide;
    private static Method onIntercept;
    private static Field rectB;
    private static Class<?> rectClass;
    private static Field rectL;
    private static Field rectR;
    private static Field rectT;
    private static Class<?> resolvedFor;
    private static Field slidableAreas;
    private static Field slideHandler;
    private static Class<?> slideHandlerClass;
    private static Class<?> slideHandlerOwner;
    private static WeakReference<Object> helper = new WeakReference<>(null);
    static final int SHADE_STATE = 1;
    private static final Object[] ARG = new Object[SHADE_STATE];
    static final int QS_STATE = 0;
    private static final Object[] NO_ARGS = new Object[QS_STATE];
    private static final Set<String> FAILED = new HashSet();

    private PanelSwitch() {
    }

    static void setHelper(Object obj) {
        if (obj == null || helper.get() == obj) {
            return;
        }
        helper = new WeakReference<>(obj);
    }

    private static Object helper() {
        Object obj = helper.get();
        if (obj != null && obj.getClass() != resolvedFor) {
            resolve(obj.getClass());
        }
        return obj;
    }

    private static void resolve(Class<?> cls) {
        resolvedFor = cls;
        onIntercept = method(cls, "onIntercept", Boolean.TYPE, MotionEvent.class);
        handleTouch = method(cls, "handleTouch", Boolean.TYPE, MotionEvent.class);
        jumpTo = method(cls, "slide$1", Void.TYPE, Integer.TYPE);
        isReversed = method(cls, "isReversed", Boolean.TYPE, new Class[QS_STATE]);
        composeAdapter = field(cls, "composeAdapter");
        if (!((onIntercept == null || handleTouch == null || jumpTo == null || isReversed == null) ? QS_STATE : SHADE_STATE)) {
            XLog.i("panel switch: onIntercept " + (onIntercept != null ? SHADE_STATE : QS_STATE) + ", handleTouch " + (handleTouch != null ? SHADE_STATE : QS_STATE) + ", slide$1 " + (jumpTo != null ? SHADE_STATE : QS_STATE) + ", isReversed " + (isReversed == null ? QS_STATE : true) + " in " + cls.getName());
        }
    }

    static boolean canSlide() {
        return (helper() == null || onIntercept == null || handleTouch == null) ? false : true;
    }

    static boolean canJump() {
        return (helper() == null || jumpTo == null) ? false : true;
    }

    static float sign() {
        Object helper2 = helper();
        if (helper2 == null || isReversed == null) {
            return 1.0f;
        }
        try {
            return Boolean.TRUE.equals(isReversed.invoke(helper2, new Object[QS_STATE])) ? -1.0f : 1.0f;
        } catch (Throwable th) {
            failed("isReversed", th);
            return 1.0f;
        }
    }

    static boolean reversed() {
        Object helper2 = helper();
        if (helper2 == null || isReversed == null) {
            return false;
        }
        try {
            return Boolean.TRUE.equals(isReversed.invoke(helper2, NO_ARGS));
        } catch (Throwable th) {
            failed("isReversed", th);
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0063 A[Catch: Throwable -> 0x0091, TryCatch #0 {Throwable -> 0x0091, blocks: (B:3:0x0003, B:6:0x000d, B:8:0x0013, B:10:0x001b, B:11:0x002b, B:13:0x002f, B:15:0x0037, B:17:0x003f, B:18:0x004f, B:20:0x0053, B:21:0x0059, B:23:0x0063, B:25:0x0069, B:26:0x0071, B:29:0x0079), top: B:2:0x0003 }] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0083  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0086 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:39:0x008f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static int qsSide(float f, Context context) {
        int i;
        try {
            boolean z = sign() < 0.0f ? SHADE_STATE : QS_STATE;
            Object helper2 = helper();
            if (helper2 != null) {
                if (helper2.getClass() != slideHandlerOwner) {
                    slideHandlerOwner = helper2.getClass();
                    slideHandler = field(slideHandlerOwner, "panelSlideEventHandler");
                }
                Object obj = slideHandler != null ? slideHandler.get(helper2) : null;
                if (obj != null) {
                    if (obj.getClass() != slideHandlerClass) {
                        slideHandlerClass = obj.getClass();
                        divider = field(slideHandlerClass, "displayWidthOfDivider");
                    }
                    if (divider != null) {
                        i = divider.getInt(obj);
                        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
                        if (i <= 0) {
                            i = Math.round((z ? 0.3f : 0.7f) * (context.getApplicationContext() != null ? r3.getResources().getDisplayMetrics() : displayMetrics).widthPixels);
                        }
                        if ((f >= ((float) i) ? SHADE_STATE : false) == z) {
                            return SHADE_STATE;
                        }
                        return -1;
                    }
                }
            }
            i = -1;
            DisplayMetrics displayMetrics2 = context.getResources().getDisplayMetrics();
            if (i <= 0) {
            }
            if ((f >= ((float) i) ? SHADE_STATE : false) == z) {
            }
        } catch (Throwable th) {
            failed("qsSide", th);
            return QS_STATE;
        }
    }

    static void safePoint(float f, int i, int i2, float[] fArr) {
        Object obj;
        Map map;
        Map map2 = null;
        fArr[QS_STATE] = i / 2.0f;
        fArr[SHADE_STATE] = f;
        Object helper2 = helper();
        if (helper2 != null && composeAdapter != null) {
            try {
                obj = composeAdapter.get(helper2);
            } catch (Throwable th) {
                failed("slidable areas", th);
            }
            if (obj != null) {
                if (obj.getClass() != adapterClass) {
                    adapterClass = obj.getClass();
                    slidableAreas = field(adapterClass, "slidableAreas");
                }
                Object obj2 = slidableAreas != null ? slidableAreas.get(obj) : null;
                if (obj2 instanceof Map) {
                    map = (Map) obj2;
                    map2 = map;
                    if (map2 == null && !map2.isEmpty()) {
                        float[] fArr2 = {f, i2 * 0.5f, i2 * 0.3f, i2 * 0.7f, i2 * 0.15f, i2 * 0.85f};
                        int length = fArr2.length;
                        for (int i3 = QS_STATE; i3 < length; i3 += SHADE_STATE) {
                            float f2 = fArr2[i3];
                            if (!inAny(map2, fArr[QS_STATE], f2)) {
                                fArr[SHADE_STATE] = f2;
                                return;
                            }
                        }
                        return;
                    }
                }
            }
            map = null;
            map2 = map;
            if (map2 == null) {
            }
        }
    }

    private static boolean inAny(Map<?, ?> map, float f, float f2) {
        try {
            for (Object obj : map.values()) {
                if (obj != null) {
                    if (obj.getClass() != rectClass) {
                        rectClass = obj.getClass();
                        rectL = field(rectClass, "left");
                        rectT = field(rectClass, "top");
                        rectR = field(rectClass, "right");
                        rectB = field(rectClass, "bottom");
                    }
                    if (rectL == null || rectT == null || rectR == null || rectB == null) {
                        return false;
                    }
                    if (f >= rectL.getFloat(obj) && f < rectR.getFloat(obj) && f2 >= rectT.getFloat(obj) && f2 < rectB.getFloat(obj)) {
                        return true;
                    }
                }
            }
            return false;
        } catch (Throwable th) {
            failed("slidable area", th);
            return false;
        }
    }

    static boolean begin(long j, long j2, float f, float f2) {
        Object helper2 = helper();
        if (helper2 == null || onIntercept == null) {
            return false;
        }
        MotionEvent obtain = MotionEvent.obtain(j, j2, QS_STATE, f, f2, QS_STATE);
        try {
            ARG[QS_STATE] = obtain;
            onIntercept.invoke(helper2, ARG);
            return true;
        } catch (Throwable th) {
            failed("onIntercept down", th);
            return false;
        } finally {
            ARG[QS_STATE] = null;
            obtain.recycle();
        }
    }

    static boolean intercept(MotionEvent motionEvent, float f, float f2) {
        Object helper2 = helper();
        if (helper2 == null || onIntercept == null) {
            return false;
        }
        motionEvent.offsetLocation(f, f2);
        try {
            ARG[QS_STATE] = motionEvent;
            return Boolean.TRUE.equals(onIntercept.invoke(helper2, ARG));
        } catch (Throwable th) {
            failed("onIntercept", th);
            return false;
        } finally {
            ARG[QS_STATE] = null;
            motionEvent.offsetLocation(-f, -f2);
        }
    }

    static void touch(MotionEvent motionEvent, float f, float f2) {
        Object helper2 = helper();
        if (helper2 != null && handleTouch != null) {
            motionEvent.offsetLocation(f, f2);
            try {
                ARG[QS_STATE] = motionEvent;
                handleTouch.invoke(helper2, ARG);
            } catch (Throwable th) {
                failed("handleTouch", th);
            } finally {
                ARG[QS_STATE] = null;
                motionEvent.offsetLocation(-f, -f2);
            }
        }
    }

    static void cancel(boolean z, float f, float f2) {
        Object helper2 = helper();
        Method method = z ? handleTouch : onIntercept;
        if (helper2 != null && method != null) {
            long uptimeMillis = SystemClock.uptimeMillis();
            MotionEvent obtain = MotionEvent.obtain(uptimeMillis, uptimeMillis, 3, f, f2, QS_STATE);
            try {
                ARG[QS_STATE] = obtain;
                method.invoke(helper2, ARG);
            } catch (Throwable th) {
                failed("cancel", th);
            } finally {
                ARG[QS_STATE] = null;
                obtain.recycle();
            }
        }
    }

    static boolean jump() {
        Object helper2 = helper();
        if (helper2 == null || jumpTo == null) {
            if (loggedFail) {
                return false;
            }
            loggedFail = true;
            XLog.i("panel switch: no SecPanelSplitHelper.slide$1 (helper " + (helper2 == null ? QS_STATE : true) + "), the swipe springs back");
            return false;
        }
        try {
            ARG[QS_STATE] = Integer.valueOf(SHADE_STATE);
            jumpTo.invoke(helper2, ARG);
            return true;
        } catch (Throwable th) {
            failed("slide$1", th);
            return false;
        } finally {
            ARG[QS_STATE] = null;
        }
    }

    static boolean jumpTo(int i) {
        boolean z;
        Object helper2 = helper();
        if (helper2 != null) {
            try {
                if (jumpTo != null) {
                    try {
                        ARG[QS_STATE] = Integer.valueOf(i);
                        jumpTo.invoke(helper2, ARG);
                        z = true;
                    } catch (Throwable th) {
                        failed("slide$1(" + i + ")", th);
                        ARG[QS_STATE] = null;
                        z = QS_STATE;
                    }
                    return z;
                }
            } finally {
                ARG[QS_STATE] = null;
            }
        }
        return false;
    }

    private static void failed(String str, Throwable th) {
        if (FAILED.add(str)) {
            XLog.e("panel switch: " + str, th);
        }
    }

    private static Method method(Class<?> cls, String str, Class<?> cls2, Class<?>... clsArr) {
        while (cls != null) {
            try {
                Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
                if (declaredMethod.getReturnType() != cls2) {
                    return null;
                }
                declaredMethod.setAccessible(true);
                return declaredMethod;
            } catch (NoSuchMethodException e) {
                cls = cls.getSuperclass();
            } catch (Throwable th) {
                return null;
            }
        }
        return null;
    }

    private static Field field(Class<?> cls, String str) {
        while (cls != null) {
            try {
                Field declaredField = cls.getDeclaredField(str);
                declaredField.setAccessible(true);
                return declaredField;
            } catch (NoSuchFieldException e) {
                cls = cls.getSuperclass();
            } catch (Throwable th) {
                return null;
            }
        }
        return null;
    }
}
