package dev.flexy.searchpill;

import android.animation.ValueAnimator;
import dev.flexy.searchpill.PillView;

final /* synthetic */ class PillView$$Lambda$3 implements ValueAnimator.AnimatorUpdateListener {
    private final PillView arg$1;
    private final PillView.Content arg$2;

    private PillView$$Lambda$3(PillView pillView, PillView.Content content) {
        this.arg$1 = pillView;
        this.arg$2 = content;
    }

    public static ValueAnimator.AnimatorUpdateListener lambdaFactory$(PillView pillView, PillView.Content content) {
        return new PillView$$Lambda$3(pillView, content);
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        PillView.lam$showDots$2(this.arg$1, this.arg$2, valueAnimator);
    }
}
