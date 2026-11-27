package com.monotonnoe.oneglass.engine;

import java.util.concurrent.ThreadFactory;

final /* synthetic */ class IconBlur$$Lambda$9 implements ThreadFactory {
    static final IconBlur$$Lambda$9 instance = new IconBlur$$Lambda$9();

    private IconBlur$$Lambda$9() {
    }

    @Override // java.util.concurrent.ThreadFactory
    public Thread newThread(Runnable runnable) {
        return IconBlur.lam$static$3(runnable);
    }
}
