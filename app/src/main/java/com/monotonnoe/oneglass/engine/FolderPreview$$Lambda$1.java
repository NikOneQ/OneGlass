package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class FolderPreview$$Lambda$1 implements SafeHook.Body {
    static final FolderPreview$$Lambda$1 instance = new FolderPreview$$Lambda$1();

    private FolderPreview$$Lambda$1() {
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        FolderPreview.lam$installHooks$0(methodHookParam);
    }
}
