package dev.flexy.controlcenter;

import dev.flexy.controlcenter.TileDirect;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$13 implements TileDirect.Task {
    private static final TileDirect$$Lambda$13 instance = new TileDirect$$Lambda$13();

    private TileDirect$$Lambda$13() {
    }

    @Override // dev.flexy.controlcenter.TileDirect.Task
    public void run() {
        TileDirect.sync();
    }
}
