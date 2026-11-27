package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class Entry$$Lambda$14 implements SafeHook.Body {
    private final Class arg$1;

    private Entry$$Lambda$14(Class cls) {
        this.arg$1 = cls;
    }

    public static SafeHook.Body lambdaFactory$(Class cls) {
        return new Entry$$Lambda$14(cls);
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Entry.lam$hookIconView$13(this.arg$1, methodHookParam);
    }
}
