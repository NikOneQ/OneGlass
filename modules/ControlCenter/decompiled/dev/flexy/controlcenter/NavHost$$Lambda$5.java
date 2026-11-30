package dev.flexy.controlcenter;

import android.animation.ValueAnimator;

/* loaded from: classes.dex */
final /* synthetic */ class NavHost$$Lambda$5 implements ValueAnimator.AnimatorUpdateListener {
    private final NavHost arg$1;

    private NavHost$$Lambda$5(NavHost navHost) {
        this.arg$1 = navHost;
    }

    public static ValueAnimator.AnimatorUpdateListener lambdaFactory$(NavHost navHost) {
        return new NavHost$$Lambda$5(navHost);
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        NavHost.lambda$run$4(this.arg$1, valueAnimator);
    }
}
