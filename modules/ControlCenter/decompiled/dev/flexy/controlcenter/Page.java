package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Insets;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.os.Build;
import android.text.TextUtils;
import android.view.View;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import dev.flexy.controlcenter.GlassPaint;

/* loaded from: classes.dex */
final class Page extends FrameLayout {
    private static final String EDGE_MASK = "uniform shader content;\nuniform float2 size;\nlayout(color) uniform half4 tint;\nuniform float tintIntensity;\nhalf4 main(float2 coord) {\n    float a = smoothstep(size.y, size.y * 0.5, coord.y);\n    return mix(content.eval(coord) * half(a), tint * half(a), half(tintIntensity));\n}\n";
    private static boolean nodesBroken;
    final GlassButton back;
    private final FrameLayout bar;
    final LinearLayout content;
    private RenderNode contentNode;
    private boolean contentRecorded;
    private RuntimeShader edgeMask;
    private RenderNode edgeNode;
    private final Paint fade;
    final String id;
    private int insetTop;
    private final TextView largeTitle;
    private int lastFadeH;
    private Runnable onBack;
    final ScrollView scroll;
    private final TextView smallTitle;
    String title;
    final Ui ui;

    static {
        nodesBroken = Build.VERSION.SDK_INT < 31;
    }

    Page(Ui ui, String str, String str2, boolean z) {
        super(ui.context);
        this.fade = new Paint();
        this.lastFadeH = -1;
        this.ui = ui;
        this.id = str;
        this.title = str2;
        setBackgroundColor(ui.background);
        setClipChildren(false);
        this.scroll = new ScrollView(ui.context);
        this.scroll.setClipToPadding(false);
        this.scroll.setVerticalScrollBarEnabled(false);
        this.scroll.setOverScrollMode(1);
        this.content = new LinearLayout(ui.context);
        this.content.setOrientation(1);
        this.content.setClipChildren(false);
        this.content.setClipToPadding(false);
        this.scroll.addView(this.content, new FrameLayout.LayoutParams(-1, -2));
        addView(this.scroll, new FrameLayout.LayoutParams(-1, -1));
        this.largeTitle = new TextView(ui.context) { // from class: dev.flexy.controlcenter.Page.1
            @Override // android.widget.TextView, android.view.View
            protected void onMeasure(int i, int i2) {
                Page.this.fitTitle(this, i);
                super.onMeasure(i, i2);
            }
        };
        this.largeTitle.setText(str2);
        this.largeTitle.setTextSize(2, 34.0f);
        this.largeTitle.setTypeface(ui.bold);
        this.largeTitle.setTextColor(ui.label);
        this.largeTitle.setSingleLine(true);
        this.largeTitle.setEllipsize(TextUtils.TruncateAt.END);
        this.largeTitle.setPadding(ui.px(20.0f), ui.px(4.0f), ui.px(20.0f), ui.px(10.0f));
        this.largeTitle.setAccessibilityHeading(true);
        this.content.addView(this.largeTitle);
        this.bar = new FrameLayout(ui.context);
        this.bar.setClipChildren(false);
        this.smallTitle = new TextView(ui.context);
        this.smallTitle.setText(str2);
        this.smallTitle.setTextSize(2, 17.0f);
        this.smallTitle.setTypeface(ui.semibold);
        this.smallTitle.setTextColor(ui.label);
        this.smallTitle.setSingleLine(true);
        this.smallTitle.setEllipsize(TextUtils.TruncateAt.END);
        this.smallTitle.setGravity(17);
        this.smallTitle.setAlpha(0.0f);
        this.smallTitle.setImportantForAccessibility(2);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, ui.px(52.0f), 80);
        layoutParams.leftMargin = ui.px(64.0f);
        layoutParams.rightMargin = ui.px(64.0f);
        this.bar.addView(this.smallTitle, layoutParams);
        if (z) {
            this.back = null;
        } else {
            this.back = new GlassButton(ui, null, 1, true);
            this.back.setContentDescription(ui.context.getString(R.string.back));
            this.back.setOnClickListener(new View.OnClickListener() { // from class: dev.flexy.controlcenter.Page.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (Page.this.onBack != null) {
                        Page.this.onBack.run();
                    }
                }
            });
            this.back.setBackdrop(new GlassPaint.Backdrop() { // from class: dev.flexy.controlcenter.Page.3
                @Override // dev.flexy.controlcenter.GlassPaint.Backdrop
                public void draw(Canvas canvas) {
                    Page.this.drawBackdropFor(canvas, Page.this.back);
                }
            });
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 8388691);
            layoutParams2.leftMargin = ui.px(12.0f);
            layoutParams2.bottomMargin = ui.px(0.0f);
            this.bar.addView(this.back, layoutParams2);
        }
        addView(this.bar, new FrameLayout.LayoutParams(-1, ui.px(52.0f)));
        this.scroll.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: dev.flexy.controlcenter.Page.4
            @Override // android.view.View.OnScrollChangeListener
            public void onScrollChange(View view, int i, int i2, int i3, int i4) {
                Page.this.onScrolled();
            }
        });
        applyInsets(Insets.NONE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fitTitle(TextView textView, int i) {
        if (View.MeasureSpec.getMode(i) != 0) {
            float size = (View.MeasureSpec.getSize(i) - textView.getPaddingLeft()) - textView.getPaddingRight();
            CharSequence text = textView.getText();
            if (size > 0.0f && text != null) {
                Paint paint = new Paint(textView.getPaint());
                float sp = this.ui.sp(34.0f);
                float sp2 = this.ui.sp(26.0f);
                paint.setTextSize(sp);
                while (sp > sp2 && paint.measureText(text, 0, text.length()) > size) {
                    sp = Math.max(sp2, sp - this.ui.dp(1.0f));
                    paint.setTextSize(sp);
                }
                if (Math.abs(textView.getTextSize() - sp) > 0.5f) {
                    textView.setTextSize(0, sp);
                }
            }
        }
    }

    void setTitle(String str) {
        this.title = str;
        this.largeTitle.setText(str);
        this.smallTitle.setText(str);
        if (this.back != null) {
            this.back.setContentDescription(this.ui.context.getString(R.string.back));
        }
    }

    void setOnBack(Runnable runnable) {
        this.onBack = runnable;
    }

    void applyInsets(Insets insets) {
        this.insetTop = insets.top;
        int px = this.ui.px(0.0f);
        this.content.setPadding(insets.left + px, insets.top + this.ui.px(52.0f), px + insets.right, insets.bottom + this.ui.px(40.0f));
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.bar.getLayoutParams();
        layoutParams.height = insets.top + this.ui.px(52.0f);
        layoutParams.leftMargin = insets.left;
        layoutParams.rightMargin = insets.right;
        this.bar.setLayoutParams(layoutParams);
        onScrolled();
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        applyInsets(windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout() | WindowInsets.Type.ime()));
        return windowInsets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onScrolled() {
        this.smallTitle.setAlpha(Math.max(0.0f, Math.min(1.0f, (this.scroll.getScrollY() - (this.largeTitle.getHeight() * 0.45f)) / this.ui.dp(12.0f))));
        invalidate();
        if (this.back != null) {
            this.back.invalidate();
        }
    }

    private float edgeProgress() {
        return Math.max(0.0f, Math.min(1.0f, this.scroll.getScrollY() / this.ui.dp(10.0f)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawBackdropFor(Canvas canvas, View view) {
        canvas.save();
        canvas.translate(-(view.getLeft() + this.bar.getLeft()), -(view.getTop() + this.bar.getTop()));
        canvas.drawColor(this.ui.background);
        if (this.contentRecorded && this.contentNode != null) {
            ((RecordingCanvas) canvas).drawRenderNode(this.contentNode);
        }
        canvas.restore();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        this.contentRecorded = false;
        if (nodesBroken || !canvas.isHardwareAccelerated() || !(canvas instanceof RecordingCanvas)) {
            super.dispatchDraw(canvas);
            return;
        }
        long drawingTime = getDrawingTime();
        try {
            if (this.contentNode == null) {
                this.contentNode = new RenderNode("ControlCenterSettingsPage");
            }
            this.contentNode.setPosition(0, 0, getWidth(), getHeight());
            try {
                drawChild(this.contentNode.beginRecording(getWidth(), getHeight()), this.scroll, drawingTime);
                this.contentNode.endRecording();
                this.contentRecorded = true;
                ((RecordingCanvas) canvas).drawRenderNode(this.contentNode);
                drawEdge((RecordingCanvas) canvas);
                drawChild(canvas, this.bar, drawingTime);
            } catch (Throwable th) {
                this.contentNode.endRecording();
                throw th;
            }
        } catch (Throwable th2) {
            nodesBroken = true;
            XLog.e("settings page backdrop", th2);
            super.dispatchDraw(canvas);
        }
    }

    private void drawEdge(RecordingCanvas recordingCanvas) {
        float edgeProgress = edgeProgress();
        if (edgeProgress > 0.0f) {
            int px = this.ui.px(18.0f) + this.insetTop + this.ui.px(52.0f);
            int width = getWidth();
            if (Build.VERSION.SDK_INT >= 33) {
                try {
                    if (this.edgeNode == null) {
                        this.edgeNode = new RenderNode("ControlCenterSettingsEdge");
                    }
                    this.edgeNode.setPosition(0, 0, width, px);
                    RecordingCanvas beginRecording = this.edgeNode.beginRecording(width, px);
                    try {
                        beginRecording.drawColor(this.ui.background);
                        beginRecording.drawRenderNode(this.contentNode);
                        this.edgeNode.endRecording();
                        if (this.edgeMask == null) {
                            this.edgeMask = new RuntimeShader(EDGE_MASK);
                        }
                        this.edgeMask.setFloatUniform("size", width, px);
                        this.edgeMask.setColorUniform("tint", this.ui.background);
                        this.edgeMask.setFloatUniform("tintIntensity", 0.55f);
                        float dp = this.ui.dp(6.0f);
                        this.edgeNode.setRenderEffect(RenderEffect.createChainEffect(RenderEffect.createRuntimeShaderEffect(this.edgeMask, "content"), RenderEffect.createBlurEffect(dp, dp, Shader.TileMode.CLAMP)));
                        this.edgeNode.setAlpha(edgeProgress);
                        recordingCanvas.drawRenderNode(this.edgeNode);
                        return;
                    } catch (Throwable th) {
                        this.edgeNode.endRecording();
                        throw th;
                    }
                } catch (Throwable th2) {
                    XLog.e("settings scroll edge", th2);
                }
            }
            drawFade(recordingCanvas, width, px, edgeProgress);
        }
    }

    private void drawFade(Canvas canvas, int i, int i2, float f) {
        if (this.lastFadeH != i2) {
            this.lastFadeH = i2;
            int i3 = this.ui.background;
            this.fade.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i2, new int[]{Ui.alpha(i3, 0.96f), Ui.alpha(i3, 0.9f), Ui.alpha(i3, 0.0f)}, new float[]{0.0f, 0.6f, 1.0f}, Shader.TileMode.CLAMP));
        }
        this.fade.setAlpha(Math.round(255.0f * f));
        canvas.drawRect(0.0f, 0.0f, i, i2, this.fade);
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View view, long j) {
        if (view == this.bar && !this.contentRecorded) {
            float edgeProgress = edgeProgress();
            if (edgeProgress > 0.0f) {
                drawFade(canvas, getWidth(), this.insetTop + this.ui.px(70.0f), edgeProgress);
            }
        }
        return super.drawChild(canvas, view, j);
    }

    int scrollY() {
        return this.scroll.getScrollY();
    }

    void clearRows() {
        while (this.content.getChildCount() > 1) {
            this.content.removeViewAt(1);
        }
    }
}
