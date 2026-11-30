package dev.flexy.controlcenter;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* loaded from: classes.dex */
final class PopNotif {
    static final float BAND_PAD = 20.0f;
    private static final long ENTER_MS = 460;
    private static final long EXIT_MS = 230;
    private static final int G_DRAG = 1;
    private static final int G_IGNORE = 3;
    private static final int G_NONE = 0;
    private static final String HELPER = "com.android.systemui.shade.SecTabletHorizontalPanelPositionHelper";
    private static final float OFF_PAD = 48.0f;
    private static final Runnable PLACE;
    private static final long SETTLE_MS = 320;
    private static final int SHADE = 1;
    private static final String WINDOW = "com.android.systemui.shade.NotificationShadeWindowView";
    private static boolean active;
    private static boolean actualLooked;
    private static ValueAnimator anim;
    private static boolean baseKnown;
    private static boolean baseLogged;
    private static boolean calling;
    private static boolean cardKnown;
    private static boolean columnLogged;
    private static float downX;
    private static float downY;
    private static boolean exiting;
    private static Field fActual;
    private static Field fCenter;
    private static Field fCtl;
    private static Field fLeft;
    private static Field fStack;
    private static Field fState;
    private static boolean failed;
    private static int gesture;
    private static float grabX;
    private static Method mSet;
    private static boolean moving;
    private static boolean own;
    private static boolean placePosted;
    private static boolean ready;
    private static boolean resetting;
    private static VelocityTracker velocity;
    private static float x;
    private static final PathInterpolator DECEL = new PathInterpolator(0.16f, 1.0f, 0.3f, 1.0f);
    private static final PathInterpolator ACCEL = new PathInterpolator(0.4f, 0.0f, 1.0f, 1.0f);
    private static WeakReference<Object> helper = new WeakReference<>(null);
    private static float in = 1.0f;
    private static final float[] CARD = new float[4];
    private static final float[] READ = new float[4];
    private static final int G_OTHER = 2;
    private static final float[] BASE = new float[G_OTHER];
    private static final float[] COL = new float[4];
    private static final int[] SLOC = new int[G_OTHER];
    private static float slop = 24.0f;
    private static float density = 2.6f;
    private static final Object[] ARGS = new Object[G_OTHER];

    static {
        Runnable runnable;
        runnable = PopNotif$$Lambda$5.instance;
        PLACE = runnable;
    }

    private PopNotif() {
    }

    static void installHooks(ClassLoader classLoader) {
        SafeHook.Body body;
        SafeHook.Body body2;
        SafeHook.Body body3;
        try {
            Class<?> cls = Class.forName(HELPER, false, classLoader);
            try {
                fLeft = field(cls, "leftMost");
                fCenter = field(cls, "panelCenter");
                fState = field(cls, "isQsSTATE");
                mSet = cls.getDeclaredMethod("setHorizontalPanelTranslation", Float.TYPE, Boolean.TYPE);
                mSet.setAccessible(true);
                fCtl = field(cls, "notificationStackScrollLayoutController");
                if (fLeft != null && fCenter != null && fState != null) {
                    try {
                        Class<?> cls2 = Class.forName(WINDOW, false, classLoader);
                        try {
                            body = PopNotif$$Lambda$1.instance;
                            XposedBridge.hookAllConstructors(cls, SafeHook.after("pop-over position helper", body));
                            body2 = PopNotif$$Lambda$2.instance;
                            XposedBridge.hookAllMethods(cls, "setHorizontalPanelTranslation", SafeHook.before("pop-over notifications place", body2));
                            XposedBridge.hookAllMethods(cls, "resetHorizontalPanelPosition", new XC_MethodHook() { // from class: dev.flexy.controlcenter.PopNotif.1
                                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                                    boolean unused = PopNotif.resetting = true;
                                }

                                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                                    boolean unused = PopNotif.resetting = false;
                                    try {
                                        if (PopNotif.active && !PopNotif.moving && ControlCenter.expansion > 0.0f) {
                                            float unused2 = PopNotif.x = PopNotif.target();
                                            PopNotif.push();
                                        }
                                    } catch (Throwable th) {
                                        PopNotif.fail("after reset", th);
                                    }
                                }
                            });
                            body3 = PopNotif$$Lambda$3.instance;
                            XposedBridge.hookAllMethods(cls2, "dispatchTouchEvent", SafeHook.before("pop-over notifications touch", body3));
                            ready = true;
                            XLog.i("pop-over notifications: hooked");
                            return;
                        } catch (Throwable th) {
                            XLog.e("pop-over notifications: hooks", th);
                            return;
                        }
                    } catch (Throwable th2) {
                        XLog.i("pop-over notifications: no com.android.systemui.shade.NotificationShadeWindowView (left as One UI places them)");
                        return;
                    }
                }
                XLog.i("pop-over notifications: leftMost " + (fLeft != null ? true : G_NONE) + ", panelCenter " + (fCenter != null ? true : G_NONE) + ", isQsSTATE " + (fState == null ? G_NONE : true) + " (left as One UI places them)");
            } catch (Throwable th3) {
                XLog.e("pop-over notifications: members", th3);
            }
        } catch (Throwable th4) {
            XLog.i("pop-over notifications: no com.android.systemui.shade.SecTabletHorizontalPanelPositionHelper (left as One UI places them)");
        }
    }

    static /* synthetic */ void lambda$installHooks$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        helper = new WeakReference<>(methodHookParam.thisObject);
    }

    static /* synthetic */ void lambda$installHooks$1(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        steer(methodHookParam.thisObject, methodHookParam.args);
    }

    static /* synthetic */ void lambda$installHooks$2(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length > 0 && (methodHookParam.args[G_NONE] instanceof MotionEvent) && touch((View) methodHookParam.thisObject, (MotionEvent) methodHookParam.args[G_NONE])) {
            methodHookParam.setResult(Boolean.TRUE);
        }
    }

    static boolean possible() {
        return ready && !failed && PopOver.on() && ControlCenter.hosted() && !ControlCenter.legacy && ControlCenter.splitState != G_IGNORE && !CCHost.lockScreenUp() && SystemBlur.mode() == G_OTHER;
    }

    static boolean wanted() {
        return possible() && ControlCenter.splitState == 1 && ControlCenter.expansion > 0.0f && !CCHost.shown();
    }

    static void setActive(boolean z) {
        if (z != active) {
            active = z;
            if (!z) {
                stop();
            }
        }
    }

    static float in() {
        return in;
    }

    static void onSplitState(int i, int i2) {
        if (i2 != 1) {
            stop();
            return;
        }
        if (i == 1 || !possible() || i == G_IGNORE || ControlCenter.expansion < 0.99f || !active) {
            return;
        }
        enter();
    }

    private static void steer(Object obj, Object[] objArr) throws Throwable {
        if (helper.get() != obj) {
            helper = new WeakReference<>(obj);
        }
        if (!calling && !resetting && objArr.length >= 1 && ControlCenter.expansion > 0.0f && possible() && fState.getInt(obj) == 1) {
            objArr[G_NONE] = Float.valueOf(moving ? x : target(obj));
        }
    }

    private static float target(Object obj) throws Throwable {
        float leftEnd = leftEnd();
        if (Float.isNaN(leftEnd)) {
            float f = fLeft.getFloat(obj) - fCenter.getFloat(obj);
            if (Float.isNaN(f) || Float.isInfinite(f)) {
                return 0.0f;
            }
            return f;
        }
        return leftEnd;
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x006c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static float leftEnd() {
        float f;
        float f2 = Float.NaN;
        if (readBase()) {
            View view = CCHost.view();
            if (view instanceof CCView) {
                CCView cCView = (CCView) view;
                if (cCView.tablet() && cCView.pt() > 0.0f) {
                    Rect safeInsets = cCView.safeInsets();
                    f = Math.max((cCView.gridRightGap() - safeInsets.right) + safeInsets.left, (cCView.pt() * 8.0f) + safeInsets.left);
                    if (view.getWidth() > 0) {
                        f = Math.min(f, view.getWidth() / 3.0f);
                    }
                    if (!Float.isNaN(f) && !Float.isInfinite(f)) {
                        f2 = f - BASE[G_NONE];
                        if (!baseLogged) {
                            baseLogged = true;
                            String str = "";
                            Object obj = helper.get();
                            if (obj != null) {
                                try {
                                    str = ", One UI's leftMost " + fLeft.getFloat(obj) + ", panelCenter " + fCenter.getFloat(obj);
                                } catch (Throwable th) {
                                }
                            }
                            XLog.i("pop-over notifications: laid out " + Math.round(BASE[G_NONE]) + " - " + Math.round(BASE[1]) + ", left end " + Math.round(f) + " (translation " + Math.round(f2) + ")" + str);
                        }
                    }
                }
            }
            f = Float.NaN;
            if (!Float.isNaN(f)) {
                f2 = f - BASE[G_NONE];
                if (!baseLogged) {
                }
            }
        }
        return f2;
    }

    private static boolean readBase() {
        View stack = stack();
        if ((stack instanceof ViewGroup) && stack.isAttachedToWindow() && stack.getWidth() > 0) {
            ViewGroup viewGroup = (ViewGroup) stack;
            float f = Float.MAX_VALUE;
            float f2 = -3.4028235E38f;
            int childCount = viewGroup.getChildCount();
            for (int i = G_NONE; i < childCount; i++) {
                View childAt = viewGroup.getChildAt(i);
                if (childAt != null && childAt.getVisibility() == 0 && childAt.getWidth() > 0) {
                    f = Math.min(f, childAt.getLeft());
                    f2 = Math.max(f2, childAt.getRight());
                }
            }
            if (f2 > f) {
                stack.getLocationOnScreen(SLOC);
                float translationX = SLOC[G_NONE] - stack.getTranslationX();
                BASE[G_NONE] = f + translationX;
                BASE[1] = translationX + f2;
                baseKnown = true;
            }
        }
        return baseKnown;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static float target() {
        Object obj = helper.get();
        if (obj == null) {
            return 0.0f;
        }
        try {
            return target(obj);
        } catch (Throwable th) {
            fail("leftMost", th);
            return 0.0f;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static void push() {
        Object obj = helper.get();
        if (obj != null && mSet != null && !failed) {
            calling = true;
            try {
                ARGS[G_NONE] = Float.valueOf(x);
                ARGS[1] = Boolean.TRUE;
                mSet.invoke(obj, ARGS);
            } catch (Throwable th) {
                fail("setHorizontalPanelTranslation", th);
            } finally {
                ARGS[G_NONE] = null;
                calling = false;
            }
        }
        View view = CCHost.view();
        if (view != null) {
            view.invalidate();
        }
    }

    private static float offLeft() {
        if (readBase()) {
            return (-BASE[1]) - OFF_PAD;
        }
        if (readCard()) {
            return (-(CARD[G_NONE] + CARD[G_OTHER])) - OFF_PAD;
        }
        return target() - (CCHost.view() != null ? r0.getWidth() : 2000);
    }

    private static void enter() {
        animate(offLeft(), target(), 0.0f, 1.0f, ENTER_MS, DECEL, false);
    }

    private static void animate(float f, final float f2, float f3, final float f4, long j, PathInterpolator pathInterpolator, final boolean z) {
        stop();
        moving = true;
        exiting = z;
        x = f;
        in = f3;
        push();
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        ofFloat.setDuration(j);
        ofFloat.setInterpolator(pathInterpolator);
        ofFloat.addUpdateListener(PopNotif$$Lambda$4.lambdaFactory$(f, f2, f3, f4));
        ofFloat.addListener(new AnimatorListenerAdapter() { // from class: dev.flexy.controlcenter.PopNotif.2
            private boolean cancelled;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.cancelled = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (PopNotif.anim == animator) {
                    ValueAnimator unused = PopNotif.anim = null;
                    if (!this.cancelled) {
                        float unused2 = PopNotif.x = f2;
                        float unused3 = PopNotif.in = f4;
                        if (z) {
                            PopNotif.backToControlCenter();
                        } else {
                            boolean unused4 = PopNotif.moving = false;
                            PopNotif.push();
                        }
                    }
                }
            }
        });
        anim = ofFloat;
        ofFloat.start();
    }

    static /* synthetic */ void lambda$animate$3(float f, float f2, float f3, float f4, ValueAnimator valueAnimator) {
        if (anim == valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            x = ((f2 - f) * floatValue) + f;
            in = (floatValue * (f4 - f3)) + f3;
            push();
        }
    }

    private static void stop() {
        ValueAnimator valueAnimator = anim;
        anim = null;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        moving = false;
        exiting = false;
        in = 1.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void backToControlCenter() {
        boolean z;
        try {
            z = PanelSwitch.jumpTo(G_NONE);
        } catch (Throwable th) {
            XLog.e("pop-over notifications: back", th);
            z = G_NONE;
        }
        if (!z) {
            animate(x, target(), in, 1.0f, SETTLE_MS, DECEL, false);
            return;
        }
        stop();
        View view = CCHost.view();
        if (view instanceof CCView) {
            ((CCView) view).enterFromSide();
        }
    }

    static float columnRight() {
        float target = moving ? x : target();
        if (baseKnown || readBase()) {
            if (active && !moving) {
                placeLater(target);
            }
            return target + BASE[1];
        }
        if (readCard()) {
            return target + CARD[G_NONE] + CARD[G_OTHER];
        }
        return -1.0f;
    }

    static /* synthetic */ void lambda$static$4() {
        placePosted = false;
        place();
    }

    private static void placeLater(float f) {
        View stack;
        View view;
        if (!placePosted && !failed && (stack = stack()) != null && Math.abs(stack.getTranslationX() - f) >= 1.0f && (view = CCHost.view()) != null) {
            placePosted = true;
            view.post(PLACE);
        }
    }

    private static void place() {
        if (active && !moving && !failed && !calling && !resetting && ControlCenter.expansion > 0.0f && possible()) {
            Object obj = helper.get();
            View stack = stack();
            if (obj != null && stack != null) {
                try {
                    if (fState.getInt(obj) == 1) {
                        float target = target();
                        if (Math.abs(stack.getTranslationX() - target) >= 1.0f) {
                            x = target;
                            push();
                        }
                    }
                } catch (Throwable th) {
                }
            }
        }
    }

    private static boolean readCard() {
        if (PopOver.card(READ) && READ[G_OTHER] > 0.0f) {
            System.arraycopy(READ, G_NONE, CARD, G_NONE, 4);
            cardKnown = true;
        }
        return cardKnown;
    }

    private static boolean touch(View view, MotionEvent motionEvent) {
        int i = G_IGNORE;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            endGesture();
            if (!active) {
                return false;
            }
            float rawX = motionEvent.getRawX();
            float rawY = motionEvent.getRawY();
            try {
                slop = ViewConfiguration.get(view.getContext()).getScaledTouchSlop();
                density = view.getResources().getDisplayMetrics().density;
            } catch (Throwable th) {
            }
            if (!outside(rawX, rawY)) {
                return false;
            }
            own = true;
            if (!exiting) {
                i = G_NONE;
            }
            gesture = i;
            downX = rawX;
            downY = rawY;
            velocity = VelocityTracker.obtain();
            velocity.addMovement(motionEvent);
            return true;
        }
        if (!own) {
            return false;
        }
        if (velocity != null) {
            velocity.addMovement(motionEvent);
        }
        if (!active && gesture != G_IGNORE) {
            if (gesture == 1) {
                stop();
            }
            gesture = G_IGNORE;
        }
        if (gesture == G_IGNORE) {
            if (actionMasked == 1 || actionMasked == G_IGNORE) {
                endGesture();
            }
            return true;
        }
        float rawX2 = motionEvent.getRawX();
        float f = rawX2 - downX;
        float rawY2 = motionEvent.getRawY() - downY;
        switch (actionMasked) {
            case 1:
                if (gesture == 1) {
                    release(false);
                } else if (gesture == 0 || (rawY2 < (-4.0f) * slop && (-rawY2) > Math.abs(f))) {
                    Launch.collapse();
                }
                endGesture();
                break;
            case G_OTHER /* 2 */:
                if (gesture == 0) {
                    if (Math.abs(f) > slop && Math.abs(f) > Math.abs(rawY2) * 1.2f) {
                        gesture = 1;
                        grabX = (Math.signum(f) * slop) + downX;
                        float target = moving ? x : target();
                        stop();
                        moving = true;
                        grabX -= target - target();
                        x = target;
                    } else if (Math.abs(f) > slop || Math.abs(rawY2) > slop) {
                        gesture = G_OTHER;
                    }
                }
                if (gesture == 1) {
                    drag(rawX2);
                }
                break;
            case G_IGNORE /* 3 */:
                if (gesture == 1) {
                    release(true);
                }
                endGesture();
                break;
        }
        return false;
    }

    private static boolean outside(float f, float f2) {
        float f3 = density * 12.0f;
        float f4 = density * 56.0f;
        boolean readCard = readCard();
        if (column(COL)) {
            float max = Math.max(COL[1], f4);
            if (readCard) {
                max = Math.max(max, CARD[1]);
            }
            if (f2 < max) {
                return false;
            }
            return f < COL[G_NONE] - f3 || f > COL[G_OTHER] + f3;
        }
        if (!readCard) {
            return false;
        }
        float target = (moving ? x : target()) + CARD[G_NONE];
        float f5 = CARD[G_OTHER] + target;
        if (f2 >= Math.max(CARD[1], f4)) {
            return f < target - f3 || f > f5 + f3;
        }
        return false;
    }

    private static View stack() {
        Object obj = helper.get();
        if (obj == null || fCtl == null) {
            return null;
        }
        try {
            Object obj2 = fCtl.get(obj);
            if (obj2 == null) {
                return null;
            }
            if (fStack == null) {
                for (Class<?> cls = obj2.getClass(); cls != null && cls != Object.class; cls = cls.getSuperclass()) {
                    try {
                        Field declaredField = cls.getDeclaredField("mView");
                        declaredField.setAccessible(true);
                        fStack = declaredField;
                        break;
                    } catch (NoSuchFieldException e) {
                    }
                }
                if (fStack == null) {
                    return null;
                }
            }
            Object obj3 = fStack.get(obj2);
            return obj3 instanceof View ? (View) obj3 : null;
        } catch (Throwable th) {
            return null;
        }
    }

    private static boolean column(float[] fArr) {
        float f;
        View stack = stack();
        if (!(stack instanceof ViewGroup) || !stack.isAttachedToWindow() || stack.getWidth() <= 0) {
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) stack;
        float f2 = Float.MAX_VALUE;
        float f3 = Float.MAX_VALUE;
        float f4 = -3.4028235E38f;
        float f5 = -3.4028235E38f;
        int height = stack.getHeight();
        int childCount = viewGroup.getChildCount();
        int i = G_NONE;
        while (i < childCount) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt != null && childAt.getVisibility() == 0 && childAt.getWidth() > 0) {
                if (childAt.getAlpha() <= 0.0f) {
                    f = f5;
                } else {
                    int drawnHeight = drawnHeight(childAt);
                    if (drawnHeight <= 0) {
                        f = f5;
                    } else {
                        float left = childAt.getLeft() + childAt.getTranslationX();
                        float top = childAt.getTop() + childAt.getTranslationY();
                        float f6 = drawnHeight + top;
                        if (f6 > 0.0f) {
                            if (height <= 0 || top < height) {
                                f2 = Math.min(f2, left);
                                f4 = Math.max(f4, childAt.getWidth() + left);
                                f3 = Math.min(f3, Math.max(0.0f, top));
                                if (height > 0) {
                                    f6 = Math.min(f6, height);
                                }
                                f = Math.max(f5, f6);
                            } else {
                                f = f5;
                            }
                        }
                    }
                }
                i++;
                f5 = f;
            }
            f = f5;
            i++;
            f5 = f;
        }
        if (f4 <= f2 || f5 <= f3) {
            return false;
        }
        stack.getLocationOnScreen(SLOC);
        fArr[G_NONE] = SLOC[G_NONE] + f2;
        fArr[1] = SLOC[1] + f3;
        fArr[G_OTHER] = SLOC[G_NONE] + f4;
        fArr[G_IGNORE] = SLOC[1] + f5;
        if (!columnLogged) {
            columnLogged = true;
            XLog.i("pop-over notifications: column " + Math.round(fArr[G_NONE]) + "," + Math.round(fArr[1]) + " - " + Math.round(fArr[G_OTHER]) + "," + Math.round(fArr[G_IGNORE]) + (readCard() ? ", card " + Math.round(CARD[G_NONE]) + "," + Math.round(CARD[1]) + " " + Math.round(CARD[G_OTHER]) + "x" + Math.round(CARD[G_IGNORE]) : ", no card"));
        }
        return true;
    }

    private static int drawnHeight(View view) {
        if (!actualLooked) {
            actualLooked = true;
            for (Class<?> cls = view.getClass(); cls != null && cls != Object.class; cls = cls.getSuperclass()) {
                try {
                    Field declaredField = cls.getDeclaredField("mActualHeight");
                    if (declaredField.getType() != Integer.TYPE) {
                        break;
                    }
                    declaredField.setAccessible(true);
                    fActual = declaredField;
                    break;
                } catch (NoSuchFieldException e) {
                } catch (Throwable th) {
                }
            }
            if (fActual == null) {
                actualLooked = false;
            }
        }
        Field field = fActual;
        if (field != null && field.getDeclaringClass().isInstance(view)) {
            try {
                return field.getInt(view);
            } catch (Throwable th2) {
            }
        }
        return view.getHeight();
    }

    private static void drag(float f) {
        float f2;
        float f3 = f - grabX;
        if (f3 > 0.0f) {
            f2 = Glass.rubberBand(f3, (CCHost.view() != null ? r0.getWidth() : 2000) * 0.05f);
        } else {
            f2 = f3;
        }
        x = f2 + target();
        in = 1.0f;
        push();
    }

    private static void release(boolean z) {
        float f;
        float f2;
        if (velocity != null) {
            velocity.computeCurrentVelocity(1000);
            f = velocity.getXVelocity();
        } else {
            f = G_NONE;
        }
        float target = target();
        float f3 = x - target;
        if (baseKnown) {
            f2 = BASE[1] - BASE[G_NONE];
        } else {
            f2 = cardKnown ? CARD[G_OTHER] : 900.0f;
        }
        if ((z || f3 >= (-3.0f) * slop || ((-f3) <= f2 / 3.0f && f >= (-650.0f) * density) || f >= 200.0f * density || !PanelSwitch.canJump()) ? G_NONE : true) {
            animate(x, offLeft(), 1.0f, 0.0f, EXIT_MS, ACCEL, true);
        } else {
            animate(x, target, in, 1.0f, SETTLE_MS, DECEL, false);
        }
    }

    private static void endGesture() {
        own = false;
        gesture = G_NONE;
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void fail(String str, Throwable th) {
        if (!failed) {
            failed = true;
            XLog.e("pop-over notifications: " + str + " (left as One UI places them)", th);
            stop();
        }
    }

    private static Field field(Class<?> cls, String str) {
        try {
            Field declaredField = cls.getDeclaredField(str);
            declaredField.setAccessible(true);
            return declaredField;
        } catch (Throwable th) {
            return null;
        }
    }
}
