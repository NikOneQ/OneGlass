package dev.flexy.controlcenter;

import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.os.Build;

/* loaded from: classes.dex */
final class GlassPaint {
    private static final String DECOR = "uniform float2 size;\nuniform float radius;\nlayout(color) uniform half4 surface;\nuniform float4 rim;\nuniform float3 inner;\nuniform float4 press;\nfloat sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0) + 0.0001);\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 c = coord - halfSize;\n    float sd = sdRoundedRect(c, halfSize, radius);\n    float inside = clamp(0.5 - sd, 0.0, 1.0);\n    if (inside <= 0.0) return half4(0.0);\n    half4 col = half4(surface.rgb * surface.a, surface.a);\n    if (inner.z > 0.0) {\n        float so = sdRoundedRect(c - float2(0.0, inner.y), halfSize, radius);\n        float a = inner.z * clamp((so + inner.x) / max(2.0 * inner.x, 0.001), 0.0, 1.0);\n        col = half4(col.rgb * half(1.0 - a), half(a) + col.a * half(1.0 - a));\n    }\n    if (press.w > 0.0) {\n        float g = 0.08 * press.w + 0.15 * press.w * smoothstep(press.z, press.z * 0.5, distance(coord, press.xy));\n        col = half4(min(col.rgb + half(g), half3(1.0)), min(col.a + half(g), 1.0));\n    }\n    if (rim.z > 0.0) {\n        float band = clamp(1.0 - (abs(sd + rim.x * 0.5) - rim.x * 0.5) / max(rim.y, 0.001), 0.0, 1.0);\n        float gradRadius = min(radius * 1.5, min(halfSize.x, halfSize.y));\n        float2 grad = gradSdRoundedRect(c, halfSize, gradRadius);\n        float l = abs(dot(grad, float2(cos(rim.w), sin(rim.w))));\n        float w = band * rim.z * (0.25 + 0.75 * l);\n        col = half4(min(col.rgb + half(w), half3(1.0)), min(col.a + half(w), 1.0));\n    }\n    return col * half(inside);\n}\n";
    private static final String LENS = "uniform shader content;\nuniform float2 size;\nuniform float radius;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float chromaticAberration;\nuniform float saturation;\nfloat sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0) + 0.0001);\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\nfloat circleMap(float x) { return 1.0 - sqrt(1.0 - x * x); }\nhalf4 vib(half4 c) {\n    float l = dot(float3(c.rgb), float3(0.213, 0.715, 0.072));\n    return half4(half3(clamp(mix(float3(l), float3(c.rgb), saturation), 0.0, float(c.a))), c.a);\n}\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centered = coord - halfSize;\n    float sd = sdRoundedRect(centered, halfSize, radius);\n    float inside = clamp(0.5 - sd, 0.0, 1.0);\n    if (inside <= 0.0) return half4(0.0);\n    if (refractionHeight <= 0.0 || -sd >= refractionHeight) {\n        return vib(content.eval(coord)) * half(inside);\n    }\n    float s = min(sd, 0.0);\n    float d = circleMap(1.0 - -s / refractionHeight) * refractionAmount;\n    float gradRadius = min(radius * 1.5, min(halfSize.x, halfSize.y));\n    float2 grad = normalize(gradSdRoundedRect(centered, halfSize, gradRadius) + 0.0001);\n    float2 refracted = coord + d * grad;\n    if (chromaticAberration <= 0.0) {\n        return vib(content.eval(refracted)) * half(inside);\n    }\n    float k = chromaticAberration * ((centered.x * centered.y) / (halfSize.x * halfSize.y));\n    float2 dc = d * grad * k;\n    half4 color = half4(0.0);\n    half4 red = content.eval(refracted + dc);\n    color.r += red.r / 3.5; color.a += red.a / 7.0;\n    half4 orange = content.eval(refracted + dc * (2.0 / 3.0));\n    color.r += orange.r / 3.5; color.g += orange.g / 7.0; color.a += orange.a / 7.0;\n    half4 yellow = content.eval(refracted + dc * (1.0 / 3.0));\n    color.r += yellow.r / 3.5; color.g += yellow.g / 3.5; color.a += yellow.a / 7.0;\n    half4 green = content.eval(refracted);\n    color.g += green.g / 3.5; color.a += green.a / 7.0;\n    half4 cyan = content.eval(refracted - dc * (1.0 / 3.0));\n    color.g += cyan.g / 3.5; color.b += cyan.b / 3.0; color.a += cyan.a / 7.0;\n    half4 blue = content.eval(refracted - dc * (2.0 / 3.0));\n    color.b += blue.b / 3.0; color.a += blue.a / 7.0;\n    half4 purple = content.eval(refracted - dc);\n    color.r += purple.r / 7.0; color.b += purple.b / 3.0; color.a += purple.a / 7.0;\n    return vib(color) * half(inside);\n}\n";
    private static final String SDF = "float sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0) + 0.0001);\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\n";
    private static boolean broken;
    float blur;
    private RuntimeShader decor;
    private final float density;
    boolean dispersion;
    float innerAlpha;
    float innerOffset;
    float innerRadius;
    private RuntimeShader lens;
    float lensAmount;
    float lensHeight;
    private RenderNode node;
    float pressAlpha;
    float pressX;
    float pressY;
    float rimAlpha;
    float shadowAlpha;
    float shadowOffset;
    float shadowRadius;
    int surface;
    float saturation = 1.0f;
    private final Paint decorPaint = new Paint(1);
    private final Paint fill = new Paint(1);
    private final Paint shadow = new Paint(1);
    private float shadowMaskRadius = -1.0f;
    private final RectF tmp = new RectF();

    interface Backdrop {
        void draw(Canvas canvas);
    }

    static {
        broken = Build.VERSION.SDK_INT < 33;
    }

    GlassPaint(float f) {
        this.density = f;
    }

    static boolean live() {
        return !broken;
    }

    void draw(Canvas canvas, RectF rectF, float f, Backdrop backdrop) {
        float width = rectF.width();
        float height = rectF.height();
        if (width >= 1.0f && height >= 1.0f) {
            float min = Math.min(f, Math.min(width, height) / 2.0f);
            drawShadow(canvas, rectF, min);
            if (!broken && canvas.isHardwareAccelerated()) {
                if (backdrop != null) {
                    try {
                        drawBackdrop(canvas, rectF, min, backdrop);
                    } catch (Throwable th) {
                        broken = true;
                        XLog.e("settings glass falls back to flat", th);
                    }
                }
                drawDecor(canvas, rectF, min);
                return;
            }
            drawFlat(canvas, rectF, min, backdrop);
        }
    }

    private void drawShadow(Canvas canvas, RectF rectF, float f) {
        if (this.shadowAlpha > 0.0f && this.shadowRadius > 0.0f) {
            if (this.shadowMaskRadius != this.shadowRadius) {
                this.shadowMaskRadius = this.shadowRadius;
                this.shadow.setMaskFilter(new BlurMaskFilter(this.shadowRadius, BlurMaskFilter.Blur.NORMAL));
            }
            this.shadow.setColor(Ui.alpha(-16777216, this.shadowAlpha));
            this.tmp.set(rectF);
            this.tmp.offset(0.0f, this.shadowOffset);
            canvas.drawRoundRect(this.tmp, f, f, this.shadow);
        }
    }

    private void drawBackdrop(Canvas canvas, RectF rectF, float f, Backdrop backdrop) {
        int ceil = (int) Math.ceil(rectF.width());
        int ceil2 = (int) Math.ceil(rectF.height());
        if (this.node == null) {
            this.node = new RenderNode("ControlCenterSettingsGlass");
        }
        this.node.setPosition(0, 0, ceil, ceil2);
        RecordingCanvas beginRecording = this.node.beginRecording(ceil, ceil2);
        try {
            beginRecording.translate(-rectF.left, -rectF.top);
            backdrop.draw(beginRecording);
            this.node.endRecording();
            if (this.lens == null) {
                this.lens = new RuntimeShader(LENS);
            }
            this.lens.setFloatUniform("size", ceil, ceil2);
            this.lens.setFloatUniform("radius", f);
            float min = Math.min(this.lensHeight, f);
            this.lens.setFloatUniform("refractionHeight", min);
            this.lens.setFloatUniform("refractionAmount", min > 0.0f ? -Math.min(this.lensAmount, Math.min(ceil, ceil2)) : 0.0f);
            this.lens.setFloatUniform("chromaticAberration", this.dispersion ? 1.0f : 0.0f);
            this.lens.setFloatUniform("saturation", this.saturation);
            RenderEffect createRuntimeShaderEffect = RenderEffect.createRuntimeShaderEffect(this.lens, "content");
            if (this.blur > 0.5f) {
                createRuntimeShaderEffect = RenderEffect.createChainEffect(createRuntimeShaderEffect, RenderEffect.createBlurEffect(this.blur, this.blur, Shader.TileMode.CLAMP));
            }
            this.node.setRenderEffect(createRuntimeShaderEffect);
            canvas.save();
            canvas.translate(rectF.left, rectF.top);
            ((RecordingCanvas) canvas).drawRenderNode(this.node);
            canvas.restore();
        } catch (Throwable th) {
            this.node.endRecording();
            throw th;
        }
    }

    private void drawDecor(Canvas canvas, RectF rectF, float f) {
        if (this.decor == null) {
            this.decor = new RuntimeShader(DECOR);
        }
        float width = rectF.width();
        float height = rectF.height();
        this.decor.setFloatUniform("size", width, height);
        this.decor.setFloatUniform("radius", f);
        this.decor.setColorUniform("surface", this.surface);
        this.decor.setFloatUniform("rim", this.density * 0.5f, 0.25f * this.density, this.rimAlpha * 0.5f, (float) Math.toRadians(45.0d));
        this.decor.setFloatUniform("inner", Math.max(0.001f, this.innerRadius), this.innerOffset, this.innerAlpha);
        this.decor.setFloatUniform("press", this.pressX - rectF.left, this.pressY - rectF.top, Math.min(width, height) * 1.5f, this.pressAlpha);
        this.decorPaint.setShader(this.decor);
        canvas.save();
        canvas.translate(rectF.left, rectF.top);
        canvas.drawRoundRect(0.0f, 0.0f, width, height, f, f, this.decorPaint);
        canvas.restore();
    }

    private void drawFlat(Canvas canvas, RectF rectF, float f, Backdrop backdrop) {
        this.fill.setShader(null);
        this.fill.setStyle(Paint.Style.FILL);
        int i = this.surface;
        if (((i >>> 24) & 255) < 64) {
            i = Ui.alpha(-1, backdrop != null ? 0.6f : 0.25f);
        }
        this.fill.setColor(i);
        canvas.drawRoundRect(rectF, f, f, this.fill);
        if (this.pressAlpha > 0.0f) {
            this.fill.setColor(Ui.alpha(-1, 0.2f * this.pressAlpha));
            canvas.drawRoundRect(rectF, f, f, this.fill);
        }
        if (this.rimAlpha > 0.0f) {
            this.fill.setStyle(Paint.Style.STROKE);
            this.fill.setStrokeWidth(Math.max(1.0f, this.density * 0.5f));
            this.fill.setColor(Ui.alpha(-1, this.rimAlpha * 0.5f));
            canvas.drawRoundRect(rectF, f, f, this.fill);
            this.fill.setStyle(Paint.Style.FILL);
        }
    }
}
