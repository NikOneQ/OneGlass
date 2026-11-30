package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;
import java.lang.ref.WeakReference;

/* loaded from: classes.dex */
final /* synthetic */ class PopOver$$Lambda$1 implements SafeHook.Body {
    private static final PopOver$$Lambda$1 instance = new PopOver$$Lambda$1();

    private PopOver$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        PopOver.manager = new WeakReference<>(methodHookParam.thisObject);
    }
}
