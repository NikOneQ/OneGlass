package dev.flexy.controlcenter;

import android.animation.ValueAnimator;

/* loaded from: classes.dex */
final /* synthetic */ class PopNotif$$Lambda$4 implements ValueAnimator.AnimatorUpdateListener {
    private final float arg$1;
    private final float arg$2;
    private final float arg$3;
    private final float arg$4;

    private PopNotif$$Lambda$4(float f, float f2, float f3, float f4) {
        this.arg$1 = f;
        this.arg$2 = f2;
        this.arg$3 = f3;
        this.arg$4 = f4;
    }

    public static ValueAnimator.AnimatorUpdateListener lambdaFactory$(float f, float f2, float f3, float f4) {
        return new PopNotif$$Lambda$4(f, f2, f3, f4);
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        PopNotif.lambda$animate$3(this.arg$1, this.arg$2, this.arg$3, this.arg$4, valueAnimator);
    }
}
