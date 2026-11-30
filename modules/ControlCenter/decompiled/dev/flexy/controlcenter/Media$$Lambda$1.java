package dev.flexy.controlcenter;

import android.media.session.MediaSessionManager;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class Media$$Lambda$1 implements MediaSessionManager.OnActiveSessionsChangedListener {
    private static final Media$$Lambda$1 instance = new Media$$Lambda$1();

    private Media$$Lambda$1() {
    }

    @Override // android.media.session.MediaSessionManager.OnActiveSessionsChangedListener
    public void onActiveSessionsChanged(List list) {
        Media.lambda$install$0(list);
    }
}
