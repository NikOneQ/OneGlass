package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class MediaRoute$$Lambda$1 implements Controls.Listener {
    private static final MediaRoute$$Lambda$1 instance = new MediaRoute$$Lambda$1();

    private MediaRoute$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.Controls.Listener
    public void onControlsChanged() {
        MediaRoute.lambda$install$0();
    }
}
