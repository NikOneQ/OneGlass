package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class Fn {

    interface Bool {
        boolean get();
    }

    interface Factory {
        Module create(Modules.Info info);
    }

    interface ModuleAction {
        void run(CCView cCView, Module module, String str);
    }

    interface Str {
        String get();
    }

    private Fn() {
    }
}
