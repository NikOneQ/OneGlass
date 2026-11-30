package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Canvas;
import android.os.SystemClock;
import dev.flexy.controlcenter.Modules;
import java.lang.reflect.Method;

/* loaded from: classes.dex */
final class LaunchMirroringModule extends LauncherModule {
    static final float CHEVRON_GAP = 5.3f;
    static final float CHEVRON_UP = 4.3f;
    private static final long EVERY_MS = 2000;
    private static final Runnable OFF;
    private static final Runnable READ;
    private static boolean asking;
    private static boolean mirroring;
    private static Method wfdActive;
    private static boolean wfdMissing;
    private static Method wfdStatus;
    private static long askedAt = -2000;
    private static final Runnable ASK = LaunchMirroringModule$$Lambda$1.instance;
    private static final Runnable ON = LaunchMirroringModule$$Lambda$2.instance;

    static {
        Runnable runnable;
        Runnable runnable2;
        runnable = LaunchMirroringModule$$Lambda$3.instance;
        OFF = runnable;
        runnable2 = LaunchMirroringModule$$Lambda$4.instance;
        READ = runnable2;
    }

    static /* synthetic */ void lambda$static$3() {
        try {
            try {
                try {
                    Controls.handler().post(read() ? ON : OFF);
                } catch (Throwable th) {
                }
            } finally {
                try {
                    Controls.handler().post(OFF);
                } catch (Throwable th2) {
                }
            }
        } catch (Throwable th3) {
            LaunchActions.logOnce("launchers: mirroring state", th3);
        }
    }

    LaunchMirroringModule(Modules.Info info) {
        super(info, "mirroring");
    }

    @Override // dev.flexy.controlcenter.Module
    boolean active() {
        return mirroring;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean step(float f, long j) {
        boolean step = super.step(f, j);
        if (!asking && SystemClock.uptimeMillis() - askedAt >= EVERY_MS) {
            ask();
        }
        return step;
    }

    @Override // dev.flexy.controlcenter.LauncherModule, dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        super.onTap(cCView, str);
        try {
            Controls.handler().removeCallbacks(ASK);
            Controls.handler().postDelayed(ASK, 1500L);
            Controls.handler().postDelayed(ASK, 5000L);
        } catch (Throwable th) {
            XLog.e("launchers: mirroring re-read", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void ask() {
        if (!asking) {
            asking = true;
            askedAt = SystemClock.uptimeMillis();
            try {
                Controls.background().post(READ);
            } catch (Throwable th) {
                asking = false;
                LaunchActions.logOnce("launchers: mirroring read", th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void publish(boolean z) {
        asking = false;
        if (z != mirroring) {
            mirroring = z;
            ControlCenter.refreshAll();
        }
    }

    private static boolean read() {
        boolean z;
        if (Sys.tileState("custom(com.samsung.android.smartmirroring/.tile.SmartMirroringTile)") == 2) {
            return true;
        }
        if (wfdMissing) {
            return false;
        }
        try {
            Context context = Controls.context();
            Object systemService = context != null ? context.getSystemService("display") : null;
            if (systemService == null) {
                return false;
            }
            if (wfdStatus == null) {
                wfdStatus = systemService.getClass().getMethod("semGetWifiDisplayStatus", new Class[0]);
            }
            Object invoke = wfdStatus.invoke(systemService, new Object[0]);
            if (invoke == null) {
                return false;
            }
            if (wfdActive == null) {
                wfdActive = invoke.getClass().getMethod("getActiveDisplayState", new Class[0]);
            }
            Object invoke2 = wfdActive.invoke(invoke, new Object[0]);
            if (invoke2 instanceof Integer) {
                if (((Integer) invoke2).intValue() == 2) {
                    z = true;
                    return z;
                }
            }
            z = false;
            return z;
        } catch (Throwable th) {
            wfdMissing = true;
            LaunchActions.logOnce("launchers: Wi-Fi Display status", th);
            return false;
        }
    }

    @Override // dev.flexy.controlcenter.LauncherModule, dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float f2 = this.stateT;
        if (this.w >= 2 && this.h >= 2) {
            drawLarge(canvas, cCView, f, f2);
            return;
        }
        if (f2 <= 0.0f) {
            super.drawContent(canvas, cCView, f);
            return;
        }
        float pt = cCView.pt();
        int alpha = Style.alpha(Style.mix(-1, Style.onWhite(-16742145), f2), f);
        if (this.w >= 2) {
            float centerY = this.bounds.centerY();
            Glyphs.drawControl(canvas, this.glyph, (this.bounds.height() / 2.0f) + this.bounds.left, centerY, pt, alpha);
            drawTitle(canvas, cCView, this.bounds.left + (62.4f * pt), centerY, f, f2);
            return;
        }
        Glyphs.drawControl(canvas, this.glyph, this.bounds.centerX(), this.bounds.centerY(), pt, alpha);
    }

    private void drawTitle(Canvas canvas, CCView cCView, float f, float f2, float f3, float f4) {
        if (f4 < 1.0f) {
            LauncherModule.drawLabel(canvas, cCView, this, title(), f, f2, Style.alpha(-1, (1.0f - f4) * f3));
        }
        LauncherModule.drawLabel(canvas, cCView, this, title(), f, f2, Style.alpha(-16777216, f3 * f4));
    }

    private void drawLarge(Canvas canvas, CCView cCView, float f, float f2) {
        float pt = cCView.pt();
        float u = cCView.u() / 2.0f;
        Glyphs.drawControl(canvas, this.glyph, this.bounds.left + u, this.bounds.top + u, pt, Style.alpha(Style.mix(-1, Style.onWhite(-16742145), f2), f));
        float f3 = this.bounds.left + (18.2f * pt);
        int mix = Style.mix(2013265919, -7697778, f2);
        Glyphs.chevronUpDown(canvas, ToggleModule.drawTileText(canvas, cCView, this, title(), Text.onOff(active()), f3, f, Style.mix(-1, -16777216, f2), mix) + f3 + (8.8f * pt), this.bounds.bottom - (28.099998f * pt), pt, Style.alpha(mix, f));
    }
}
