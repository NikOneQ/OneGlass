package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class Entry$$Lambda$8 implements SafeHook.Body {
    private static final Entry$$Lambda$8 instance = new Entry$$Lambda$8();

    private Entry$$Lambda$8() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        Entry.lambda$handleLoadPackage$7(methodHookParam);
    }
}
