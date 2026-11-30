package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnExpanded;

/* loaded from: classes.dex */
final /* synthetic */ class ConnExpanded$$Lambda$6 implements Runnable {
    private final ConnExpanded arg$1;
    private final ConnMenu arg$2;
    private final ConnExpanded.Item arg$3;

    private ConnExpanded$$Lambda$6(ConnExpanded connExpanded, ConnMenu connMenu, ConnExpanded.Item item) {
        this.arg$1 = connExpanded;
        this.arg$2 = connMenu;
        this.arg$3 = item;
    }

    public static Runnable lambdaFactory$(ConnExpanded connExpanded, ConnMenu connMenu, ConnExpanded.Item item) {
        return new ConnExpanded$$Lambda$6(connExpanded, connMenu, item);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.menuGone(this.arg$2, this.arg$3);
    }
}
