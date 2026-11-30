package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import dev.flexy.controlcenter.Module;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
final class MediaModule extends NowPlayingModule {
    private boolean empty;
    private final RectF otherR;
    private boolean ours;
    private final RectF plat;
    private final MediaPlayer player;
    private int zone;

    MediaModule(Modules.Info info) {
        super(info);
        this.player = new MediaPlayer();
        this.plat = new RectF();
        this.otherR = new RectF();
        this.zone = 0;
        this.player.hostMoved = MediaModule$$Lambda$1.lambdaFactory$(this);
    }

    static /* synthetic */ void lambda$new$0(MediaModule mediaModule) {
        Module.Part part = mediaModule.part(MediaPlayer.IDS[6]);
        if (part != null) {
            part.r.set(mediaModule.player.hit[6]);
        }
    }

    private boolean mine() {
        return mode() != 0;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean drawsOwnGlass() {
        return mode() == 2 && !this.otherR.isEmpty();
    }

    @Override // dev.flexy.controlcenter.Module
    int glassCount() {
        return mode() == 2 ? 2 : 1;
    }

    @Override // dev.flexy.controlcenter.NowPlayingModule, dev.flexy.controlcenter.Module
    void layout(CCView cCView) {
        int mode = mode();
        if (mode == 0) {
            this.ours = false;
            super.layout(cCView);
            return;
        }
        if (!this.ours) {
            this.parts.clear();
            this.ours = true;
            this.laidW = -1.0f;
            this.laidH = -1.0f;
        }
        this.otherR.setEmpty();
        switch (mode) {
            case 1:
                this.player.layoutWide(cCView, this.bounds);
                break;
            case 2:
            default:
                if (this.landFull && cCView.landscape()) {
                    this.plat.set(this.bounds);
                    this.player.layoutLandscape(cCView, this.bounds);
                    break;
                } else {
                    float width = this.bounds.width() / 318.0f;
                    float f = 566.0f * width;
                    float f2 = (64.0f * width) + f;
                    if (this.bounds.height() >= f2) {
                        float pt = cCView.pt();
                        float max = Math.max(this.bounds.top, Math.min(this.bounds.bottom - f2, ((cCView.sy((cCView.screenHeight() / pt) / 2.0f) - (f / 2.0f)) - (cCView.gridRestTop() + (this.drow * (cCView.u() + cCView.gap())))) + this.bounds.top));
                        this.plat.set(this.bounds.left, max, this.bounds.right, f + max);
                        float centerX = this.bounds.centerX();
                        float f3 = this.plat.bottom + (24.0f * width);
                        this.otherR.set(centerX - (100.0f * width), f3, centerX + (100.0f * width), (width * 40.0f) + f3);
                    } else {
                        this.plat.set(this.bounds);
                    }
                    this.player.layoutLarge(cCView, this.plat, this.otherR);
                    break;
                }
            case 3:
                this.player.layoutBar(cCView, this.bounds);
                break;
        }
        for (int i = 0; i < 8; i++) {
            String str = MediaPlayer.IDS[i];
            if (this.player.has[i]) {
                RectF rectF = this.player.hit[i];
                rectPart(str, rectF.left, rectF.top, rectF.right, rectF.bottom).enabled = true;
            } else {
                Module.Part part = part(str);
                if (part != null) {
                    part.enabled = false;
                    part.r.setEmpty();
                }
            }
        }
    }

    @Override // dev.flexy.controlcenter.NowPlayingModule, dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        if (!mine()) {
            super.drawContent(canvas, cCView, f);
            return;
        }
        if (drawsOwnGlass()) {
            cCView.glass(canvas, look(cCView), this.plat, 29.9f * cCView.pt() * (this.plat.width() / (318.0f * cCView.pt())), true, f, null);
            cCView.glass(canvas, CCView.LOOK_MODULE, this.otherR, this.otherR.height() / 2.0f, false, f, null);
        }
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= 8) {
                break;
            }
            Module.Part part = part(MediaPlayer.IDS[i2]);
            this.player.press[i2] = (part == null || !part.enabled) ? 0.0f : part.press.value;
            i = i2 + 1;
        }
        this.player.draw(canvas, cCView, f, true);
        if (!this.otherR.isEmpty()) {
            this.player.drawOther(canvas, cCView, f);
        }
    }

    boolean artRect(CCView cCView, RectF rectF, float[] fArr) {
        if (mode() == 0) {
            if (this.art.isEmpty()) {
                return false;
            }
            rectF.set(this.art);
            fArr[0] = this.artR;
            return true;
        }
        if (mode() == 2) {
            return false;
        }
        rectF.set(this.player.art);
        fArr[0] = this.player.artRadius;
        return true;
    }

    float moreAnchor(CCView cCView, RectF rectF) {
        if (mode() == 0 || this.player.kind != 3 || !this.landFull) {
            return -1.0f;
        }
        float moreAnchor = this.player.moreAnchor(rectF);
        rectF.offset(0.0f, cCView.pageOffset(this.page));
        return moreAnchor;
    }

    @Override // dev.flexy.controlcenter.Module
    String hit(float f, float f2) {
        int i = 0;
        String hit = super.hit(f, f2);
        this.empty = hit == null && drawsOwnGlass() && !this.plat.contains(f, f2) && !this.otherR.contains(f, f2);
        if (hit == null && mine() && !this.empty) {
            i = this.player.sliderAt(f, f2);
        }
        this.zone = i;
        return hit;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean draggable() {
        return this.zone != 0;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean dragsAlong(float f, float f2) {
        if (Math.abs(f2) <= Math.abs(f)) {
            return true;
        }
        this.zone = 0;
        return false;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean longPressable(String str) {
        return mode() != 2 && this.zone == 0;
    }

    @Override // dev.flexy.controlcenter.Module
    void onDragStart(CCView cCView) {
        this.player.beginDrag(cCView, this.zone);
    }

    @Override // dev.flexy.controlcenter.Module
    void onDrag(CCView cCView, float f, float f2) {
        this.player.dragBy(cCView, f);
    }

    @Override // dev.flexy.controlcenter.Module
    void onDragEnd(CCView cCView, boolean z) {
        this.player.endDrag(cCView, true);
        this.zone = 0;
        this.empty = false;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0031, code lost:
    
        if (r5.equals("previous") != false) goto L14;
     */
    @Override // dev.flexy.controlcenter.NowPlayingModule, dev.flexy.controlcenter.Module
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    void onTap(CCView cCView, String str) {
        char c = 0;
        int i = this.zone;
        this.zone = 0;
        boolean z = this.empty;
        this.empty = false;
        if (str == null && z) {
            Launch.collapse();
            return;
        }
        if (i == 0) {
            if (mine() && str != null) {
                switch (str.hashCode()) {
                    case -1862370494:
                        if (str.equals("playpause")) {
                            c = 1;
                            break;
                        }
                        c = 65535;
                        break;
                    case -1273775369:
                        break;
                    case 3377907:
                        if (str.equals("next")) {
                            c = 2;
                            break;
                        }
                        c = 65535;
                        break;
                    default:
                        c = 65535;
                        break;
                }
                switch (c) {
                    case 0:
                        MediaPlayer.transport(cCView, 3);
                        break;
                    case 1:
                        MediaPlayer.transport(cCView, 4);
                        break;
                    case 2:
                        MediaPlayer.transport(cCView, 5);
                        break;
                }
                return;
            }
            super.onTap(cCView, str);
        }
    }

    @Override // dev.flexy.controlcenter.Module
    boolean step(float f, long j) {
        boolean step = super.step(f, j);
        if (mine()) {
            step |= this.player.step(f);
        }
        if (mode() == 2 || this.zone != 0) {
            this.press.progress.snap(0.0f);
            this.press.dx.snap(0.0f);
            this.press.dy.snap(0.0f);
        }
        MediaRoute.sync();
        return step;
    }
}
