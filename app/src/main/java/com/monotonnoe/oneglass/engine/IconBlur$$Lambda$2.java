package com.monotonnoe.oneglass.engine;

final /* synthetic */ class IconBlur$$Lambda$2 implements Runnable {
    static final IconBlur$$Lambda$2 instance = new IconBlur$$Lambda$2();

    private IconBlur$$Lambda$2() {
    }

    @Override // java.lang.Runnable
    public void run() {
        IconBlur.onWallpaperMoved();
    }
}
