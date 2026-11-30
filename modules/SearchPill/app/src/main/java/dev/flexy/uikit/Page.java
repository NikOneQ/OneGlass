package dev.flexy.uikit;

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
import android.util.Log;
import android.view.View;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import dev.flexy.uikit.GlassPaint;

public final class Page extends FrameLayout {
    private static final String EDGE_MASK = "uniform shader content;\nuniform float2 size;\nlayout(color) uniform half4 tint;\nuniform float tintIntensity;\nhalf4 main(float2 coord) {\n    float a = smoothstep(size.y, size.y * 0.5, coord.y);\n    return mix(content.eval(coord) * half(a), tint * half(a), half(tintIntensity));\n}\n";
    private static boolean nodesBroken;
    public final GlassButton back;
    private final FrameLayout bar;
    public final LinearLayout content;
    private RenderNode contentNode;
    private boolean contentRecorded;
    private RuntimeShader edgeMask;
    private RenderNode edgeNode;
    private final Paint fade;
    public final String id;
    private int insetTop;
    private final TextView largeTitle;
    private int lastFadeH;
    private Runnable onBack;
    private final boolean root;
    public final ScrollView scroll;
    private final TextView smallTitle;
    public final String title;
    public final Ui ui;

    static {
        nodesBroken = Build.VERSION.SDK_INT < 31;
    }

    public Page(Ui ui, String str, String str2, boolean z) {
        super(ui.context);
        this.fade = new Paint();
        this.lastFadeH = -1;
        this.ui = ui;
        this.id = str;
        this.title = str2;
        this.root = z;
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
        this.largeTitle = new TextView(ui.context);
        this.largeTitle.setText(str2);
        this.largeTitle.setTextSize(2, 34.0f);
        this.largeTitle.setTypeface(ui.bold);
        this.largeTitle.setTextColor(ui.label);
        this.largeTitle.setSingleLine(true);
        this.largeTitle.setEllipsize(TextUtils.TruncateAt.END);
        this.largeTitle.setPadding(ui.px(20.0f), ui.px(4.0f), ui.px(20.0f), ui.px(10.0f));
        this.largeTitle.setAccessibilityHeading(true);
        if (!z) {
            this.largeTitle.setVisibility(8);
        }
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
        this.smallTitle.setAlpha(z ? 0.0f : 1.0f);
        if (z) {
            this.smallTitle.setImportantForAccessibility(2);
        } else {
            this.smallTitle.setAccessibilityHeading(true);
        }
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, ui.px(52.0f), 80);
        layoutParams.leftMargin = ui.px(64.0f);
        layoutParams.rightMargin = ui.px(64.0f);
        this.bar.addView(this.smallTitle, layoutParams);
        if (z) {
            this.back = null;
        } else {
            this.back = new GlassButton(ui, null, 1, true);
            this.back.setContentDescription(ui.backLabel);
            this.back.setOnClickListener(new View.OnClickListener() { // from class: dev.flexy.uikit.Page.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (Page.this.onBack != null) {
                        Page.this.onBack.run();
                    }
                }
            });
            this.back.setBackdrop(new GlassPaint.Backdrop() { // from class: dev.flexy.uikit.Page.2
                @Override // dev.flexy.uikit.GlassPaint.Backdrop
                public void draw(Canvas canvas) {
                    Page.this.drawBackdropFor(canvas, Page.this.back);
                }
            });
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 8388691);
            layoutParams2.setMarginStart(ui.px(12.0f));
            layoutParams2.bottomMargin = ui.px(0.0f);
            this.bar.addView(this.back, layoutParams2);
        }
        addView(this.bar, new FrameLayout.LayoutParams(-1, ui.px(52.0f)));
        this.scroll.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: dev.flexy.uikit.Page.3
            @Override // android.view.View.OnScrollChangeListener
            public void onScrollChange(View view, int i, int i2, int i3, int i4) {
                Page.this.onScrolled();
            }
        });
        applyInsets(Insets.NONE);
    }

    void setOnBack(Runnable r) {
        onBack = r;
    }

    void applyInsets(Insets in) {
        insetTop = in.top;
        int side = ui.px(0);
        content.setPadding(in.left + side, in.top + ui.px(52), in.right + side,
                in.bottom + ui.px(40));
        LayoutParams lp = (LayoutParams) bar.getLayoutParams();
        lp.height = in.top + ui.px(52);
        lp.leftMargin = in.left;
        lp.rightMargin = in.right;
        bar.setLayoutParams(lp);
        onScrolled();
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets insets) {
        applyInsets(insets.getInsets(WindowInsets.Type.systemBars()
                | WindowInsets.Type.displayCutout()));
        return insets;
    }

    public void onScrolled() {
        if (this.root) {
            this.smallTitle.setAlpha(Math.max(0.0f, Math.min(1.0f, (this.scroll.getScrollY() - (this.largeTitle.getHeight() * 0.45f)) / this.ui.dp(12.0f))));
        }
        invalidate();
        if (this.back != null) {
            this.back.invalidate();
        }
    }

    private float edgeProgress() {
        return Math.max(0f, Math.min(1f, scroll.getScrollY() / ui.dp(10)));
    }

    public void drawBackdropFor(Canvas c, View v) {
        c.save();
        c.translate(-(v.getLeft() + bar.getLeft()), -(v.getTop() + bar.getTop()));
        c.drawColor(ui.background);
        if (contentRecorded && contentNode != null) {
            ((RecordingCanvas) c).drawRenderNode(contentNode);
        }
        c.restore();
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
                this.contentNode = new RenderNode("UiKitPage");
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
            Log.w("UiKit", "settings page backdrop", th2);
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
                        this.edgeNode = new RenderNode("UiKitEdge");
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
                    Log.w("UiKit", "settings scroll edge", th2);
                }
            }
            drawFade(recordingCanvas, width, px, edgeProgress);
        }
    }

    private void drawFade(Canvas canvas, int w, int h, float p) {
        if (lastFadeH != h) {
            lastFadeH = h;
            int bg = ui.background;
            fade.setShader(new LinearGradient(0, 0, 0, h,
                    new int[]{Ui.alpha(bg, 0.96f), Ui.alpha(bg, 0.9f), Ui.alpha(bg, 0f)},
                    new float[]{0f, 0.6f, 1f}, Shader.TileMode.CLAMP));
        }
        fade.setAlpha(Math.round(255 * p));
        canvas.drawRect(0, 0, w, h, fade);
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View child, long drawingTime) {
        if (child == bar && !contentRecorded) {
            // The flat path: the fade under the bar, then the bar.
            float p = edgeProgress();
            if (p > 0f) drawFade(canvas, getWidth(), insetTop + ui.px(70), p);
        }
        return super.drawChild(canvas, child, drawingTime);
    }

    public int scrollY() {
        return scroll.getScrollY();
    }

    public void clearRows() {
        while (content.getChildCount() > 1) content.removeViewAt(1);
    }
}
