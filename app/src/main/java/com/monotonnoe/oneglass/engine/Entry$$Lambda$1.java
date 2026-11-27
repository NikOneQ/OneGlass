package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class Entry$$Lambda$1 implements SafeHook.Body {
    static final Entry$$Lambda$1 instance = new Entry$$Lambda$1();

    private Entry$$Lambda$1() {
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Entry.lam$handleLoadPackage$0(methodHookParam);
    }
}
