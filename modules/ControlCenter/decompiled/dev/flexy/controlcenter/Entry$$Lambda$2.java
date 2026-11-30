package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class Entry$$Lambda$2 implements SafeHook.Body {
    private static final Entry$$Lambda$2 instance = new Entry$$Lambda$2();

    private Entry$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        Entry.lambda$handleLoadPackage$1(methodHookParam);
    }
}
