package com.monotonnoe.oneglass.engine;

import android.graphics.Bitmap;
import java.util.List;

final /* synthetic */ class HomePreview$$Lambda$8 implements Runnable {
    private final HomePreview arg$1;
    private final Bitmap arg$2;
    private final List arg$3;
    private final List arg$4;

    private HomePreview$$Lambda$8(HomePreview homePreview, Bitmap bitmap, List list, List list2) {
        this.arg$1 = homePreview;
        this.arg$2 = bitmap;
        this.arg$3 = list;
        this.arg$4 = list2;
    }

    public static Runnable lambdaFactory$(HomePreview homePreview, Bitmap bitmap, List list, List list2) {
        return new HomePreview$$Lambda$8(homePreview, bitmap, list, list2);
    }

    @Override // java.lang.Runnable
    public void run() {
        HomePreview.lam$load$2(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
