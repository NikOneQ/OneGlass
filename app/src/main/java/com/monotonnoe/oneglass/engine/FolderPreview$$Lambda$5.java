package com.monotonnoe.oneglass.engine;

import de.robv.android.xposed.XC_MethodHook;
import com.monotonnoe.oneglass.engine.SafeHook;

final /* synthetic */ class FolderPreview$$Lambda$5 implements SafeHook.Body {
    static final FolderPreview$$Lambda$5 instance = new FolderPreview$$Lambda$5();

    private FolderPreview$$Lambda$5() {
    }

    @Override // com.monotonnoe.oneglass.engine.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        FolderPreview.drawChild(methodHookParam);
    }
}
