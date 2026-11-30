package dev.flexy.controlcenter;

import android.view.View;
import android.view.WindowInsets;

/* loaded from: classes.dex */
final /* synthetic */ class NavHost$$Lambda$1 implements View.OnApplyWindowInsetsListener {
    private final NavHost arg$1;

    private NavHost$$Lambda$1(NavHost navHost) {
        this.arg$1 = navHost;
    }

    public static View.OnApplyWindowInsetsListener lambdaFactory$(NavHost navHost) {
        return new NavHost$$Lambda$1(navHost);
    }

    @Override // android.view.View.OnApplyWindowInsetsListener
    public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
        return NavHost.lambda$new$0(this.arg$1, view, windowInsets);
    }
}
