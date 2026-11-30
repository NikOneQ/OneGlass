package dev.flexy.controlcenter;

import dev.flexy.controlcenter.TileDirect;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$14 implements TileDirect.Task {
    private static final TileDirect$$Lambda$14 instance = new TileDirect$$Lambda$14();

    private TileDirect$$Lambda$14() {
    }

    @Override // dev.flexy.controlcenter.TileDirect.Task
    public void run() {
        TileDirect.dataSaver();
    }
}
