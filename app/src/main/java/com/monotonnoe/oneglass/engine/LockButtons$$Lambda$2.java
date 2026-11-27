package com.monotonnoe.oneglass.engine;

import android.animation.ValueAnimator;

final /* synthetic */ class LockButtons$$Lambda$2 implements ValueAnimator.AnimatorUpdateListener {
    static final LockButtons$$Lambda$2 instance = new LockButtons$$Lambda$2();

    private LockButtons$$Lambda$2() {
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        LockButtons.lam$setTorch$1(valueAnimator);
    }
}
