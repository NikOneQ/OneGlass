package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Fn;

/* loaded from: classes.dex */
final /* synthetic */ class DSBrightnessPanel$$Lambda$8 implements Fn.Bool {
    private static final DSBrightnessPanel$$Lambda$8 instance = new DSBrightnessPanel$$Lambda$8();

    private DSBrightnessPanel$$Lambda$8() {
    }

    @Override // dev.flexy.controlcenter.Fn.Bool
    public boolean get() {
        return DSState.autoBrightness;
    }
}
