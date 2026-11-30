package dev.flexy.controlcenter;

import android.content.res.Resources;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.Set;

/* loaded from: classes.dex */
final class SystemBlur {
    static final float BG9_AMOUNT = 0.65f;
    static final float BG9_DEF_AMOUNT = 0.1f;
    static final float BG9_DEF_MIN = 0.18f;
    static final float BG9_MAX = 0.55f;
    static final float BG9_MIN = 0.06f;
    private static final int BG9_STEPS = 256;
    private static final String BINDER = "com.android.systemui.blur.ui.viewbinder.SecPanelWindowBlurBinder";
    static final float BLUR_SIGMA_PT = 6.5f;
    private static final String BLUR_TYPE = "com.android.systemui.blur.di.SecPanelBlurBinding$BlurType";
    static final float CURVE_BIAS = 6.0f;
    static final float CURVE_FULL = 0.6f;
    static final float CURVE_MAX_X = 255.0f;
    static final float CURVE_MAX_Y = 140.0f;
    static final float CURVE_MIN_X = 0.0f;
    static final float CURVE_MIN_Y = 18.0f;
    static final float CURVE_SATURATION = 0.4f;
    static final float DIM = 0.5f;
    static final int SOLID = 1;
    static final float SOLID_DIM = 0.86f;
    static final int SYSTEM = 0;
    private static float applied;
    private static boolean background;
    private static boolean bg9Logged;
    private static Float[] bgA;
    private static Float[] bgMn;
    private static Float[] bgMx;
    private static boolean blocked;
    private static boolean broken;
    private static Object chainFor;
    private static Object curve;
    private static int epCaptures;
    private static int epEmits;
    private static float epShare;
    private static int epUpdates;
    private static Field fBackground;
    private static Field fBias;
    private static Field fBlock;
    private static Field fCurve;
    private static Field fDisplayMode;
    private static Field fFraction;
    private static Field fInteractor;
    private static Field fMaxX;
    private static Field fMaxY;
    private static Field fMinX;
    private static Field fMinY;
    private static Field fRadius;
    private static Field fRepository;
    private static Field fSaturation;
    private static Field fWindowRadius;
    private static boolean installed;
    private static Object interactor;
    private static ClassLoader loader;
    private static Method mBgMax;
    private static Method mIsNight;
    private static Method mPopOver;
    private static Method mReemit;
    private static Method mSetBgAdjust;
    private static Method mValue;
    private static int massive;
    private static boolean noRadius;
    private static boolean oneui9Tint;
    private static boolean pending;
    private static boolean popOver;
    private static float ptNow;
    private static boolean radiusCheck;
    private static int radiusFor;
    private static float radiusPt;
    private static float radiusPx;
    private static Object repository;
    private static float sBias;
    private static float sMaxX;
    private static float sMaxY;
    private static float sMinX;
    private static float sMinY;
    private static float sRadius;
    private static float sSaturation;
    private static float snapF;
    private static Object snapFor;
    private static boolean userLegacy;
    private static boolean wrote;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Object[] NO_ARGS = new Object[0];
    static final int LEGACY = 2;
    private static int mode = LEGACY;
    private static String why = "not installed yet";
    private static final Object[] BG_ARGS = new Object[3];
    private static int bgNight = -1;
    private static WeakReference<Object> binder = new WeakReference<>(null);
    private static float sentF = -1.0f;
    private static float sentS = -1.0f;
    private static final Runnable RADIUS = new Runnable() { // from class: dev.flexy.controlcenter.SystemBlur.1
        @Override // java.lang.Runnable
        public void run() {
            boolean unused = SystemBlur.radiusCheck = false;
            if (SystemBlur.installed && !SystemBlur.broken) {
                try {
                    Object obj = SystemBlur.repository;
                    Object obj2 = SystemBlur.curve;
                    if (obj != null && obj2 != null && SystemBlur.fWindowRadius != null && SystemBlur.fFraction.getFloat(obj2) >= 0.99f) {
                        boolean z = SystemBlur.fWindowRadius.getInt(obj) <= 0;
                        if (z != SystemBlur.noRadius) {
                            boolean unused2 = SystemBlur.noRadius = z;
                            SystemBlur.decide();
                        }
                    }
                } catch (Throwable th) {
                    SystemBlur.fail(th);
                }
            }
        }
    };
    private static final Runnable APPLY = new Runnable() { // from class: dev.flexy.controlcenter.SystemBlur.2
        @Override // java.lang.Runnable
        public void run() {
            boolean unused = SystemBlur.pending = false;
            if (SystemBlur.installed && !SystemBlur.broken) {
                try {
                    float share = SystemBlur.share();
                    if (!SystemBlur.same(share)) {
                        SystemBlur.emit(share);
                    }
                } catch (Throwable th) {
                    SystemBlur.fail(th);
                }
            }
        }
    };

    static void setPointScale(float f) {
        if (f > CURVE_MIN_X) {
            ptNow = f;
        }
    }

    private SystemBlur() {
    }

    /* JADX WARN: Removed duplicated region for block: B:54:0x0054 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:58:0x005d  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0070  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x02fe  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x02fa  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static void installHooks(ClassLoader classLoader) {
        Throwable th;
        int i;
        String str;
        Class<?> cls;
        Method declaredMethod;
        Method method;
        SafeHook.Body body;
        SafeHook.Body body2;
        int count;
        SafeHook.Body body3;
        String str2 = null;
        loader = classLoader;
        try {
            cls = Class.forName(BINDER, false, classLoader);
            declaredMethod = cls.getDeclaredMethod("setFraction", Float.TYPE, Class.forName(BLUR_TYPE, false, classLoader));
        } catch (Throwable th2) {
            th = th2;
            i = 0;
            str2 = String.valueOf(th);
            installed = (str2 == null || i < LEGACY) ? false : SOLID;
            why = installed ? "One UI's blur binder not made yet" : "hooks missing";
            StringBuilder append = new StringBuilder().append("system blur: ");
            if (installed) {
            }
            XLog.i(append.append(str).toString());
        }
        if (declaredMethod.getReturnType() != Void.TYPE) {
            throw new NoSuchMethodException("setFraction returns " + declaredMethod.getReturnType());
        }
        only(cls, "setFraction");
        mReemit = cls.getDeclaredMethod("updateConfigurationChanged", new Class[0]);
        mReemit.setAccessible(true);
        fInteractor = field(cls, "secPanelWindowBlurInteractor");
        Class<?> type = fInteractor.getType();
        Method declaredMethod2 = type.getDeclaredMethod("getSemBlurInfoBuilder", Integer.TYPE);
        if (!"android.view.SemBlurInfo$Builder".equals(declaredMethod2.getReturnType().getName())) {
            throw new NoSuchMethodException("getSemBlurInfoBuilder returns " + declaredMethod2.getReturnType().getName());
        }
        fRepository = field(type, "secPanelWindowBlurRepository");
        fBlock = field(type, "shouldBlockWindowBlur");
        fBackground = field(type, "backgroundVisible");
        fCurve = field(fRepository.getType(), "qsColorCurve");
        Class<?> type2 = fCurve.getType();
        fFraction = number(type2, "fraction");
        fSaturation = number(type2, "saturation");
        fBias = number(type2, "curve");
        fMinX = number(type2, "minX");
        fMaxX = number(type2, "maxX");
        fMinY = number(type2, "minY");
        fMaxY = number(type2, "maxY");
        fRadius = number(type2, "radius");
        try {
            Field field = field(fRepository.getType(), "windowBlurRadius");
            if (field.getType() != Integer.TYPE) {
                field = null;
            }
            fWindowRadius = field;
        } catch (Throwable th3) {
            fWindowRadius = null;
        }
        mValue = Class.forName("kotlinx.coroutines.flow.StateFlow", false, classLoader).getMethod("getValue", new Class[0]);
        if (!mValue.getDeclaringClass().isAssignableFrom(fBlock.getType()) || !mValue.getDeclaringClass().isAssignableFrom(fBackground.getType())) {
            throw new NoSuchFieldException("shouldBlockWindowBlur / backgroundVisible are not StateFlows");
        }
        try {
            fDisplayMode = field(cls, "secQsUiDisplayModeInteractor");
            try {
                mPopOver = fDisplayMode.getType().getMethod("isPopOverEnabled", new Class[0]);
            } catch (NoSuchMethodException e) {
                mPopOver = fDisplayMode.getType().getMethod("isTablet", new Class[0]);
                if (mPopOver.getReturnType() != Boolean.TYPE) {
                    throw e;
                }
                XLog.i("system blur: One UI 8.0 path, SecQsUiDisplayModeInteractor.isTablet() for the pop-over panel");
            }
        } catch (Throwable th4) {
            fDisplayMode = null;
            mPopOver = null;
        }
        try {
            method = type2.getMethod("getBgColorAdjustmentMax", new Class[0]);
        } catch (NoSuchMethodException e2) {
            method = null;
        }
        if (method != null && method.getReturnType() == Float.TYPE) {
            try {
                Method method2 = type2.getMethod("isNightMode", new Class[0]);
                if (method2.getReturnType() != Boolean.TYPE) {
                    throw new NoSuchMethodException("isNightMode returns " + method2.getReturnType());
                }
                Method method3 = declaredMethod2.getReturnType().getMethod("setBGColorAdjustment", Float.TYPE, Float.TYPE, Float.TYPE);
                method3.setAccessible(true);
                mBgMax = method;
                mIsNight = method2;
                mSetBgAdjust = method3;
                oneui9Tint = true;
            } catch (Throwable th5) {
                mBgMax = null;
                mIsNight = null;
                mSetBgAdjust = null;
                oneui9Tint = false;
                XLog.i("system blur: One UI 9 tint model but setBGColorAdjustment / isNightMode not resolvable (" + th5 + "); One UI 9 tint path off (native tint under the scrim), radius still substituted");
            }
        }
        body = SystemBlur$$Lambda$1.instance;
        i = 0 + count(XposedBridge.hookAllConstructors(cls, SafeHook.after("blur binder", body)));
        try {
            body2 = SystemBlur$$Lambda$2.instance;
            count = count(XposedBridge.hookAllMethods(cls, "setFraction", SafeHook.after("blur curve", body2))) + i;
        } catch (Throwable th6) {
            th = th6;
        }
        try {
            if (oneui9Tint) {
                body3 = SystemBlur$$Lambda$3.instance;
                int count2 = count(XposedBridge.hookAllMethods(type, "getSemBlurInfoBuilder", SafeHook.after("blur tint 9", body3)));
                if (count2 > 0) {
                    count += count2;
                    XLog.i("system blur: One UI 9 tint path on (getSemBlurInfoBuilder -> setBGColorAdjustment override; the six QSColorCurve tone fields are ignored for colour on 9, radius still substituted)");
                } else {
                    oneui9Tint = false;
                    XLog.i("system blur: One UI 9 tint model but getSemBlurInfoBuilder not hookable; One UI 9 tint path off (native tint under the scrim), radius still substituted");
                }
            }
            i = count;
        } catch (Throwable th7) {
            th = th7;
            i = count;
            str2 = String.valueOf(th);
            installed = (str2 == null || i < LEGACY) ? false : SOLID;
            why = installed ? "One UI's blur binder not made yet" : "hooks missing";
            StringBuilder append2 = new StringBuilder().append("system blur: ");
            if (installed) {
            }
            XLog.i(append2.append(str).toString());
        }
        installed = (str2 == null || i < LEGACY) ? false : SOLID;
        why = installed ? "One UI's blur binder not made yet" : "hooks missing";
        StringBuilder append22 = new StringBuilder().append("system blur: ");
        if (installed) {
            str = "installed (One UI's window blur is the backdrop, " + i + " hooks)";
        } else {
            str = "off (the screen capture instead), " + i + " hooks; " + str2;
        }
        XLog.i(append22.append(str).toString());
    }

    static /* synthetic */ void lambda$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        binder = new WeakReference<>(methodHookParam.thisObject);
        refresh();
    }

    static /* synthetic */ void lambda$installHooks$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        onFraction(methodHookParam.thisObject);
    }

    static /* synthetic */ void lambda$installHooks$2(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        onBuilder(methodHookParam.thisObject, methodHookParam.getResult());
    }

    private static Field field(Class<?> cls, String str) throws NoSuchFieldException {
        Field declaredField = cls.getDeclaredField(str);
        declaredField.setAccessible(true);
        return declaredField;
    }

    private static Field number(Class<?> cls, String str) throws NoSuchFieldException {
        Field field = field(cls, str);
        if (field.getType() != Float.TYPE || Modifier.isStatic(field.getModifiers()) || Modifier.isFinal(field.getModifiers())) {
            throw new NoSuchFieldException(cls.getName() + "." + str + " is not a float field");
        }
        return field;
    }

    private static void only(Class<?> cls, String str) throws NoSuchMethodException {
        Method[] declaredMethods = cls.getDeclaredMethods();
        int length = declaredMethods.length;
        int i = 0;
        for (int i2 = 0; i2 < length; i2 += SOLID) {
            if (declaredMethods[i2].getName().equals(str)) {
                i += SOLID;
            }
        }
        if (i != SOLID) {
            throw new NoSuchMethodException(cls.getName() + "." + str + " x" + i);
        }
    }

    private static int count(Set<?> set) {
        if (set == null) {
            return 0;
        }
        return set.size();
    }

    static int mode() {
        return mode;
    }

    static boolean live() {
        return mode != LEGACY;
    }

    static String name(int i) {
        return i == 0 ? "system blur" : i == SOLID ? "solid (One UI's blur is off)" : "screen capture";
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setUserLegacy(boolean z) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(SystemBlur$$Lambda$4.lambdaFactory$(z));
        } else if (z != userLegacy) {
            userLegacy = z;
            refresh();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void refresh() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(SystemBlur$$Lambda$5.instance);
            return;
        }
        try {
            Object obj = binder.get();
            if (installed && !broken && obj != null) {
                chain(obj);
                readFlows();
                popOver = mPopOver != null && Boolean.TRUE.equals(mPopOver.invoke(fDisplayMode.get(obj), NO_ARGS));
            }
        } catch (Throwable th) {
            fail(th);
        }
        decide();
    }

    private static void readFlows() throws Throwable {
        Object obj = interactor;
        if (obj != null) {
            blocked = Boolean.TRUE.equals(mValue.invoke(fBlock.get(obj), NO_ARGS));
            background = Boolean.TRUE.equals(mValue.invoke(fBackground.get(obj), NO_ARGS));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void decide() {
        String str;
        int i = LEGACY;
        if (userLegacy) {
            str = "chosen in the settings";
        } else if (!installed) {
            str = "hooks missing";
        } else if (broken) {
            str = "a hook failed";
        } else if (binder.get() == null) {
            str = "One UI's blur binder not made yet";
        } else if (!ControlCenter.hosted()) {
            str = "the fallback host";
        } else if (massive()) {
            str = "One UI's captured blur is in use (QUICK_PANEL_BLUR_MASSIVE)";
        } else if (popOver) {
            str = "One UI's pop-over panel (no window blur)";
        } else if (CCHost.lockScreenUp()) {
            str = "the lock screen (its wallpaper is in the shade window)";
        } else if (blocked || background || noRadius) {
            i = SOLID;
            if (blocked) {
                str = "One UI blocks its window blur";
            } else if (background) {
                str = "One UI's panel background shows";
            } else {
                str = "One UI's window blur radius is 0 with the shade open";
            }
        } else {
            str = "One UI's window blur";
            i = 0;
        }
        if (i == mode) {
            why = str;
            return;
        }
        int i2 = mode;
        mode = i;
        why = str;
        XLog.i("backdrop: " + name(i) + " (" + str + "), was " + name(i2));
        try {
            update(false);
            ControlCenter.backdropModeChanged(i2, i);
        } catch (Throwable th) {
            XLog.e("backdrop mode", th);
        }
    }

    private static boolean massive() {
        if (massive == 0) {
            massive = SOLID;
            try {
                Field declaredField = Class.forName("com.android.systemui.QpRune", false, loader).getDeclaredField("QUICK_PANEL_BLUR_MASSIVE");
                declaredField.setAccessible(true);
                if (declaredField.getBoolean(null)) {
                    massive = LEGACY;
                }
            } catch (Throwable th) {
            }
        }
        return massive == LEGACY;
    }

    private static void chain(Object obj) throws Throwable {
        if (obj != chainFor) {
            Object obj2 = fInteractor.get(obj);
            Object obj3 = obj2 != null ? fRepository.get(obj2) : null;
            Object obj4 = obj3 != null ? fCurve.get(obj3) : null;
            if (obj4 == null) {
                throw new IllegalStateException("no tone curve in " + obj);
            }
            interactor = obj2;
            repository = obj3;
            curve = obj4;
            chainFor = obj;
            snapFor = null;
            wrote = false;
            sentF = -1.0f;
            noRadius = false;
        }
    }

    private static void onFraction(Object obj) {
        if (installed && !broken && Looper.myLooper() == Looper.getMainLooper()) {
            try {
                if (binder.get() != obj) {
                    binder = new WeakReference<>(obj);
                }
                chain(obj);
                Object obj2 = curve;
                snapF = fFraction.getFloat(obj2);
                sSaturation = fSaturation.getFloat(obj2);
                sBias = fBias.getFloat(obj2);
                sMinX = fMinX.getFloat(obj2);
                sMaxX = fMaxX.getFloat(obj2);
                sMinY = fMinY.getFloat(obj2);
                sMaxY = fMaxY.getFloat(obj2);
                sRadius = fRadius.getFloat(obj2);
                snapFor = obj2;
                wrote = false;
                boolean z = blocked;
                boolean z2 = background;
                readFlows();
                if (blocked != z || background != z2 || binderNew()) {
                    decide();
                }
                write(obj2, share());
                if (wrote && snapF > CURVE_MIN_X && fWindowRadius != null && ((snapF != sentF || applied != sentS) && fWindowRadius.getInt(repository) == ((int) fRadius.getFloat(obj2)))) {
                    mReemit.invoke(obj, NO_ARGS);
                }
                sentF = snapF;
                sentS = applied;
                if (fWindowRadius == null || snapF < 0.99f || radiusCheck) {
                    return;
                }
                if (mode == 0 || noRadius) {
                    radiusCheck = true;
                    MAIN.post(RADIUS);
                }
            } catch (Throwable th) {
                fail(th);
            }
        }
    }

    private static boolean binderNew() {
        return (mode != LEGACY || userLegacy || massive() || popOver || !ControlCenter.hosted() || CCHost.lockScreenUp()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static float share() {
        if (mode != 0 || !CCHost.shown() || ControlCenter.splitState == 3) {
            return CURVE_MIN_X;
        }
        CCView current = ControlCenter.current();
        float pageShare = current != null ? current.pageShare() : 1.0f - ControlCenter.slide;
        if (pageShare <= CURVE_MIN_X) {
            return CURVE_MIN_X;
        }
        if (pageShare >= 1.0f) {
            return 1.0f;
        }
        return pageShare;
    }

    private static void write(Object obj, float f) throws Throwable {
        if (obj != snapFor) {
            return;
        }
        if (f <= CURVE_MIN_X) {
            if (wrote) {
                fSaturation.setFloat(obj, sSaturation);
                fBias.setFloat(obj, sBias);
                fMinX.setFloat(obj, sMinX);
                fMaxX.setFloat(obj, sMaxX);
                fMinY.setFloat(obj, sMinY);
                fMaxY.setFloat(obj, sMaxY);
                fRadius.setFloat(obj, sRadius);
                wrote = false;
            }
            applied = CURVE_MIN_X;
            return;
        }
        float ourRadius = ourRadius();
        fRadius.setFloat(obj, ourRadius > CURVE_MIN_X ? ((ControlCenter.slideFallback ? 1.0f : f) * ((ourRadius * snapF) - sRadius)) + sRadius : sRadius);
        float min = Math.min(1.0f, snapF / CURVE_FULL);
        fSaturation.setFloat(obj, sSaturation + (((CURVE_SATURATION * min) - sSaturation) * f));
        fBias.setFloat(obj, sBias + (((CURVE_BIAS * min) - sBias) * f));
        fMinX.setFloat(obj, sMinX + (((CURVE_MIN_X * min) - sMinX) * f));
        fMaxX.setFloat(obj, sMaxX + (((CURVE_MAX_X - (CURVE_MIN_X * min)) - sMaxX) * f));
        fMinY.setFloat(obj, sMinY + (((CURVE_MIN_Y * min) - sMinY) * f));
        fMaxY.setFloat(obj, (((CURVE_MAX_X - (min * 115.0f)) - sMaxY) * f) + sMaxY);
        wrote = true;
        applied = f;
    }

    /* JADX WARN: Code restructure failed: missing block: B:30:0x0064, code lost:
    
        if (r7 != r2) goto L32;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void onBuilder(Object obj, Object obj2) {
        int i = SOLID;
        int i2 = 0;
        if (installed && !broken && oneui9Tint && Looper.myLooper() == Looper.getMainLooper() && obj2 != null && obj != null && mSetBgAdjust != null && mIsNight != null && mBgMax != null) {
            float share = share();
            if (share > CURVE_MIN_X) {
                try {
                    Object obj3 = fRepository.get(obj);
                    Object obj4 = obj3 != null ? fCurve.get(obj3) : null;
                    if (obj4 != null) {
                        float f = fFraction.getFloat(obj4);
                        if (f > CURVE_MIN_X) {
                            boolean equals = Boolean.TRUE.equals(mIsNight.invoke(obj4, NO_ARGS));
                            if (bgA != null) {
                                int i3 = bgNight;
                                if (!equals) {
                                    i = 0;
                                }
                            }
                            buildBgCache(equals, obj4);
                            int round = Math.round(Math.min(1.0f, f / CURVE_FULL) * share * 256.0f);
                            if (round >= 0) {
                                i2 = round > BG9_STEPS ? BG9_STEPS : round;
                            }
                            BG_ARGS[0] = bgA[i2];
                            BG_ARGS[SOLID] = bgMn[i2];
                            BG_ARGS[LEGACY] = bgMx[i2];
                            mSetBgAdjust.invoke(obj2, BG_ARGS);
                            if (!bg9Logged) {
                                bg9Logged = true;
                                XLog.i("One UI 9 tint: bgColorAdjustment amount=" + bgA[i2] + " min=" + bgMn[i2] + " max=" + bgMx[i2] + " (night " + equals + ", fraction " + f + ", share " + share + "); six-field colour curve ignored on 9, radius still substituted");
                            }
                        }
                    }
                } catch (Throwable th) {
                    fail(th);
                }
            }
        }
    }

    private static void buildBgCache(boolean z, Object obj) throws Throwable {
        float floatValue = ((Float) mBgMax.invoke(obj, NO_ARGS)).floatValue();
        float min = Math.min(BG9_MAX, floatValue);
        if (bgA == null) {
            bgA = new Float[257];
            bgMn = new Float[257];
            bgMx = new Float[257];
        }
        for (int i = 0; i <= BG9_STEPS; i += SOLID) {
            float f = i / 256.0f;
            bgA[i] = Float.valueOf(BG9_DEF_AMOUNT + (0.54999995f * f));
            bgMn[i] = Float.valueOf(BG9_DEF_MIN + ((-0.120000005f) * f));
            bgMx[i] = Float.valueOf((f * (min - floatValue)) + floatValue);
        }
        bgNight = z ? SOLID : 0;
    }

    private static float ourRadius() {
        float f = CURVE_MIN_X;
        float f2 = ptNow;
        if (f2 > CURVE_MIN_X) {
            if (f2 != radiusPt) {
                radiusPt = f2;
                radiusFor = -1;
                radiusPx = Math.max(1.0f, ((BLUR_SIGMA_PT * f2) - DIM) / 0.57735f);
            }
            return radiusPx;
        }
        DisplayMetrics displayMetrics = Resources.getSystem().getDisplayMetrics();
        int min = Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels);
        if (min != radiusFor) {
            radiusFor = min;
            float f3 = min / 393.0f;
            if (min > 0) {
                f = Math.max(1.0f, ((BLUR_SIGMA_PT * f3) - DIM) / 0.57735f);
            }
            radiusPx = f;
        }
        return radiusPx;
    }

    static void update(boolean z) {
        if (installed && !broken) {
            try {
                float share = share();
                if (!same(share)) {
                    if (z) {
                        if (!pending) {
                            pending = true;
                            MAIN.post(APPLY);
                        }
                    } else {
                        emit(share);
                    }
                }
            } catch (Throwable th) {
                fail(th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean same(float f) {
        if (f == applied) {
            return true;
        }
        return f > CURVE_MIN_X && f < 1.0f && Math.abs(f - applied) < 0.004f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void emit(float f) throws Throwable {
        Object obj = binder.get();
        Object obj2 = curve;
        if (obj != null && obj2 != null && obj == chainFor && obj2 == snapFor) {
            write(obj2, f);
            if (snapF > CURVE_MIN_X) {
                mReemit.invoke(obj, NO_ARGS);
                sentF = snapF;
                sentS = applied;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void fail(Throwable th) {
        Runnable runnable;
        Runnable runnable2;
        if (!broken) {
            broken = true;
            XLog.e("system blur: off (the screen capture instead)", th);
            boolean z = wrote;
            try {
                Object obj = curve;
                if (wrote && obj != null && obj == snapFor) {
                    write(obj, CURVE_MIN_X);
                }
            } catch (Throwable th2) {
            }
            wrote = false;
            if (z && snapF > CURVE_MIN_X) {
                Handler handler = MAIN;
                runnable2 = SystemBlur$$Lambda$6.instance;
                handler.post(runnable2);
            }
            Handler handler2 = MAIN;
            runnable = SystemBlur$$Lambda$7.instance;
            handler2.post(runnable);
        }
    }

    static /* synthetic */ void lambda$fail$5() {
        try {
            Object obj = binder.get();
            if (obj == null || mReemit == null) {
                return;
            }
            mReemit.invoke(obj, NO_ARGS);
        } catch (Throwable th) {
        }
    }

    static void perfBegin() {
        epUpdates = 0;
        epEmits = 0;
        epCaptures = Backdrop.captures();
    }

    static String perfNote() {
        StringBuilder append = new StringBuilder("backdrop ").append(name(mode)).append(" (").append(why);
        if (mode == 0) {
            append.append("; our tone curve at ").append(Math.round(epShare * 100.0f)).append(" %, ").append(epUpdates).append(" of One UI's updates, ").append(epEmits).append(" emitted for the slide");
        }
        return append.append("), captures ").append(Backdrop.captures() - epCaptures).toString();
    }
}
