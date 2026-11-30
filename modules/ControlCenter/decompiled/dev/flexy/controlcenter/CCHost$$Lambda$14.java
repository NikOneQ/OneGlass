package dev.flexy.controlcenter;

import android.view.ViewTreeObserver;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$14 implements ViewTreeObserver.OnPreDrawListener {
    private static final CCHost$$Lambda$14 instance = new CCHost$$Lambda$14();

    private CCHost$$Lambda$14() {
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public boolean onPreDraw() {
        return CCHost.lambda$static$4();
    }
}
