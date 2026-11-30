package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.MotionEvent;
import dev.flexy.controlcenter.Fn;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
class ToggleCard extends Panel {
    private static final float BODY = 268.0f;
    private static final float SWITCH_Y = 226.0f;
    private int accent;
    private boolean colorFill;
    private final RectF disc;
    private final Glass.Spring discPress;
    private boolean downDisc;
    private boolean downRow;
    private boolean downSw;
    private String glyphOff;
    private String glyphOn;
    private float k;
    private final RectF row;
    private Runnable settings;
    private String settingsLabel;
    private Fn.Bool state;
    private float stateT;
    private Fn.Str stateText;
    private final LiquidToggle sw;
    private String title;
    private Runnable toggle;

    static /* synthetic */ boolean lambda$new$0() {
        return false;
    }

    ToggleCard() {
        super(1);
        this.title = "";
        this.glyphOff = "circle";
        this.glyphOn = "circle.fill";
        this.state = ToggleCard$$Lambda$1.instance;
        this.accent = -16742145;
        this.disc = new RectF();
        this.row = new RectF();
        this.sw = new LiquidToggle();
        this.discPress = new Glass.Spring(0.7f, Style.stiffness(0.25f), 0.002f);
        this.stateT = -1.0f;
        this.k = 1.0f;
        this.look = CCView.LOOK_MODULE;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public ToggleCard from(CCView cCView, Module module) {
        super.from(cCView, module);
        return this;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // dev.flexy.controlcenter.Panel
    public ToggleCard fromPart(CCView cCView, Module module, String str) {
        super.fromPart(cCView, module, str);
        return this;
    }

    ToggleCard title(String str) {
        this.title = str;
        return this;
    }

    ToggleCard glyphs(String str, String str2) {
        this.glyphOff = str;
        this.glyphOn = str2;
        return this;
    }

    ToggleCard state(Fn.Bool bool) {
        this.state = bool;
        return this;
    }

    ToggleCard stateText(Fn.Str str) {
        this.stateText = str;
        return this;
    }

    ToggleCard accent(int i, boolean z) {
        this.accent = i;
        this.colorFill = z;
        return this;
    }

    ToggleCard onToggle(Runnable runnable) {
        this.toggle = runnable;
        return this;
    }

    ToggleCard settings(String str, Runnable runnable) {
        this.settingsLabel = str;
        this.settings = runnable;
        return this;
    }

    ToggleCard show(CCView cCView) {
        cCView.open(this);
        return this;
    }

    private float heightPt() {
        if (this.settings != null) {
            return 318.0f;
        }
        return BODY;
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        if (cCView.landscape()) {
            this.k = fitOnScreen(cCView, 240.0f, heightPt());
        } else {
            this.k = 1.0f;
            centerOnScreen(cCView, 240.0f, heightPt());
        }
        float pt = cCView.pt() * this.k;
        this.toRadius = 30.0f * pt;
        float centerX = this.to.centerX();
        float f = this.to.top + (82.0f * pt);
        this.disc.set(centerX - (40.0f * pt), f - (40.0f * pt), centerX + (40.0f * pt), f + (40.0f * pt));
        this.row.set(this.to.left, (pt * BODY) + this.to.top, this.to.right, this.to.bottom);
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        boolean step = this.sw.step(f, isOn()) | super.step(cCView, f) | this.discPress.step(f);
        float f2 = this.state.get() ? 1.0f : 0.0f;
        if (this.stateT < 0.0f) {
            this.stateT = f2;
        }
        if (this.stateT == f2) {
            return step;
        }
        float f3 = f / 0.18f;
        this.stateT = this.stateT < f2 ? Math.min(f2, f3 + this.stateT) : Math.max(f2, this.stateT - f3);
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt() * this.k;
        float centerX = this.rect.centerX() - this.to.centerX();
        float f2 = this.rect.top - this.to.top;
        int save = canvas.save();
        canvas.translate(centerX, f2);
        float max = Math.max(0.0f, this.stateT);
        float f3 = 1.0f + (0.06f * this.discPress.value);
        cCView.fillCircle(canvas, this.disc.centerX(), this.disc.centerY(), 40.0f * pt * f3, Style.alpha(this.colorFill ? Style.mix(536870911, this.accent, max) : Style.mix(536870911, -117440513, max), f));
        ToggleModule.drawStates(canvas, this.glyphOff, this.glyphOn, this.disc.centerX(), this.disc.centerY(), 1.2222222f * pt * f3, this.colorFill ? -1 : Style.mix(-1, Style.onWhite(this.accent, this.glyphOn), max), f, max);
        float centerX2 = this.to.centerX();
        cCView.drawTextCentered(canvas, this.title, centerX2, this.to.top + (160.0f * pt), 17.0f * this.k, 600, Style.alpha(-1, f));
        cCView.drawTextCentered(canvas, this.stateText != null ? this.stateText.get() : Text.onOff(this.state.get()), centerX2, this.to.top + (184.0f * pt), 15.0f * this.k, 400, Style.alpha(-1711276033, f));
        this.sw.layoutCentered(centerX2, this.to.top + (SWITCH_Y * pt), pt);
        cCView.glassTranslate(centerX, f2);
        try {
            this.sw.draw(canvas, cCView, f);
            cCView.glassTranslateEnd();
            if (this.settings != null) {
                canvas.drawRect(this.row.left + (16.0f * pt), this.row.top - 0.5f, this.row.right - (16.0f * pt), this.row.top + 0.5f, cCView.flat(Style.alpha(654311423, f)));
                if (this.downRow) {
                    cCView.fillRoundRect(canvas, this.row, 16.0f * pt, Style.alpha(536870911, f), true);
                }
                cCView.drawTextCentered(canvas, this.settingsLabel, centerX2, this.row.centerY() + (6.0f * pt), 17.0f * this.k, 400, Style.alpha(-1, f));
            }
            canvas.restoreToCount(save);
        } catch (Throwable th) {
            cCView.glassTranslateEnd();
            throw th;
        }
    }

    private boolean isOn() {
        try {
            return this.state.get();
        } catch (Throwable th) {
            return false;
        }
    }

    private void runToggle() {
        if (this.toggle != null) {
            try {
                this.toggle.run();
            } catch (Throwable th) {
                XLog.e("card toggle", th);
            }
            ControlCenter.refreshAll();
        }
    }

    private boolean switchTouch(CCView cCView, int i, float f, float f2) {
        float centerX = f - (this.rect.centerX() - this.to.centerX());
        float f3 = f2 - (this.rect.top - this.to.top);
        if (i == 0) {
            this.downSw = this.toggle != null && this.sw.hit(centerX, f3);
            if (this.downSw) {
                this.sw.down(centerX);
                cCView.invalidate();
            }
            return this.downSw;
        }
        if (!this.downSw) {
            return false;
        }
        switch (i) {
            case 1:
                this.downSw = false;
                boolean isOn = isOn();
                int up = this.sw.up(isOn, this.sw.hit(centerX, f3));
                if (up >= 0) {
                    if ((up == 1) != isOn) {
                        runToggle();
                        break;
                    }
                }
                break;
            case 2:
                this.sw.move(centerX, 8.0f * cCView.pt());
                break;
            case 3:
                this.downSw = false;
                this.sw.cancel(isOn());
                break;
        }
        cCView.invalidate();
        return true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        if (!switchTouch(cCView, motionEvent.getActionMasked(), f, f2)) {
            switch (motionEvent.getActionMasked()) {
                case 0:
                    this.downDisc = this.disc.contains(f, f2);
                    this.downRow = this.settings != null && this.row.contains(f, f2);
                    if (this.downDisc) {
                        this.discPress.animateTo(1.0f, 0.2f, 0.8f);
                    }
                    cCView.invalidate();
                    return;
                case 1:
                    if (this.downDisc && this.disc.contains(f, f2) && this.toggle != null) {
                        this.sw.flip(isOn() ? false : true);
                        runToggle();
                        break;
                    } else if (this.downRow && this.row.contains(f, f2)) {
                        close(cCView);
                        try {
                            this.settings.run();
                            break;
                        } catch (Throwable th) {
                            XLog.e("card settings", th);
                            break;
                        }
                    }
                    break;
                case 2:
                default:
                    return;
                case 3:
                    break;
            }
            this.downDisc = false;
            this.downRow = false;
            this.discPress.animateTo(0.0f, 0.35f, 0.6f);
            cCView.invalidate();
        }
    }
}
