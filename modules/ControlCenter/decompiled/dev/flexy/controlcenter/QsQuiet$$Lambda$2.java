package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class QsQuiet$$Lambda$2 implements SafeHook.Body {
    private static final QsQuiet$$Lambda$2 instance = new QsQuiet$$Lambda$2();

    private QsQuiet$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        QsQuiet.onOverScroll(methodHookParam);
    }
}
