package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class Entry$$Lambda$11 implements SafeHook.Body {
    static final Entry$$Lambda$11 instance = new Entry$$Lambda$11();

    private Entry$$Lambda$11() {
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        Entry.lam$hookFolderIcon$10(methodHookParam);
    }
}
