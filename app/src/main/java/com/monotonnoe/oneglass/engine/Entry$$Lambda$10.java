package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class Entry$$Lambda$10 implements SafeHook.Body {
    static final Entry$$Lambda$10 instance = new Entry$$Lambda$10();

    private Entry$$Lambda$10() {
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        IconBlur.folderDrawn(methodHookParam.thisObject);
    }
}
