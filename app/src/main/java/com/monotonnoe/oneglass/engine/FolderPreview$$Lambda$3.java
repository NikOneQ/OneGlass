package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class FolderPreview$$Lambda$3 implements SafeHook.Body {
    static final FolderPreview$$Lambda$3 instance = new FolderPreview$$Lambda$3();

    private FolderPreview$$Lambda$3() {
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        FolderPreview.bareBackground(methodHookParam);
    }
}
