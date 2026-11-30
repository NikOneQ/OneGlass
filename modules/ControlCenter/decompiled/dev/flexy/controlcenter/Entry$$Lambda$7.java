package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class Entry$$Lambda$7 implements SafeHook.Body {
    private static final Entry$$Lambda$7 instance = new Entry$$Lambda$7();

    private Entry$$Lambda$7() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        Entry.lambda$handleLoadPackage$6(methodHookParam);
    }
}
