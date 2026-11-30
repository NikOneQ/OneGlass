package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.view.View;
import java.util.ArrayList;
import java.util.Arrays;

/* loaded from: classes.dex */
final class Glass {
    static final String AGSL = "uniform shader backdrop;\nuniform shader backdropFrom;\nuniform float bdMix;\nuniform float4 bdMap;\nuniform float4 box;\nuniform float3 corner;\nuniform float4 lens;\nuniform float4 colorCtl;\nuniform float zoom;\nlayout(color) uniform half4 tint;\nlayout(color) uniform half4 surface;\nuniform float4 rim;\nuniform float4 light;\nuniform float4 edge;\nuniform float4 shade;\nuniform float2 innerShade;\nuniform float4 press;\nuniform float3 misc;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nuniform float4 under;\nlayout(color) uniform half4 underColor;\nuniform float4 underXf;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdAll(float2 c) {\n    float a = sdRound(c - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    if (mrg.x <= 0.0) return a;\n    float b = sdRound(c - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n    float h = sminH(a, b, mrg.x);\n    return mix(b, a, h) - mrg.x * h * (1.0 - h);\n}\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nfloat3 bd(float2 p) {\n    float2 q = p * bdMap.xy + bdMap.zw;\n    float3 c = float3(backdrop.eval(q).rgb);\n    if (bdMix < 1.0) c = mix(float3(backdropFrom.eval(q).rgb), c, bdMix);\n    float4 uc = float4(underColor);\n    if (uc.a > 0.0) {\n        float2 o = underXf.zw + (p - underXf.zw) / underXf.xy;\n        float2 uh = (under.zw - under.xy) * 0.5;\n        float ur = min(uh.x, uh.y);\n        float2 uq = abs(o - (under.xy + under.zw) * 0.5) - (uh - float2(ur));\n        float usd = length(max(uq, 0.0)) + min(max(uq.x, uq.y), 0.0) - ur;\n        float ucov = clamp(0.5 - usd * min(underXf.x, underXf.y), 0.0, 1.0);\n        c = mix(c, uc.rgb / max(colorCtl.w, 0.001), uc.a * ucov);\n    }\n    return c;\n}\nfloat lumW(float3 c) {\n    return dot(c, float3(0.3, 0.59, 0.11));\n}\nfloat3 clipColor(float3 c) {\n    float l = lumW(c);\n    float n = min(c.r, min(c.g, c.b));\n    float x = max(c.r, max(c.g, c.b));\n    float3 r = c;\n    if (n < 0.0) r = l + (r - l) * l / max(l - n, 0.00001);\n    if (x > 1.0) r = l + (r - l) * (1.0 - l) / max(x - l, 0.00001);\n    return r;\n}\nfloat3 hueBlend(float3 dst, float3 src) {\n    float sMax = max(dst.r, max(dst.g, dst.b));\n    float sMin = min(dst.r, min(dst.g, dst.b));\n    float mx = max(src.r, max(src.g, src.b));\n    float mn = min(src.r, min(src.g, src.b));\n    float3 c = mx > mn ? (src - mn) * (sMax - sMin) / (mx - mn) : float3(0.0);\n    return clipColor(c + (lumW(dst) - lumW(c)));\n}\nhalf4 main(float2 coord) {\n    float2 cA = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 p = coord - cA;\n    float sd;\n    float2 n;\n    if (mrg.x > 0.0) {\n        float2 cB = (box2.xy + box2.zw) * 0.5;\n        float2 hsB = (box2.zw - box2.xy) * 0.5;\n        float a = sdRound(p, hs, corner);\n        float b = sdRound(coord - cB, hsB, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n        float2 gA = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n        float2 gB = gradBox(coord - cB, hsB, min(corner2.x * 1.5, min(hsB.x, hsB.y)));\n        float2 g = mix(gB, gA, h);\n        float gl = length(g);\n        n = gl > 0.0001 ? g / gl : gA;\n        hs = mix(hsB, hs, h);\n        p = coord - mix(cB, cA, h);\n    } else {\n        sd = sdRound(p, hs, corner);\n        n = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n    }\n    float facing = dot(n, light.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (edge.y > 0.0) {\n        float hw = edge.z * 0.5;\n        ringA = edge.y * clamp(1.0 - abs(sd - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - edge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (shade.z > 0.0) {\n        float sig = 0.57735 * shade.x + 0.5;\n        shadowA = shade.z * phi(-sdAll(coord - float2(0.0, shade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA * misc.x);\n    float t = max(-sd, 0.0);\n    float2 sp = coord - p + p / zoom;\n    float3 col;\n    if (t < lens.x && lens.y > 0.0) {\n        float2 dn = n;\n        if (lens.z > 0.0) dn = normalize(n + lens.z * normalize(p + float2(0.0001, 0.0001)));\n        float x = 1.0 - t / lens.x;\n        float d = (1.0 - sqrt(max(1.0 - x * x, 0.0))) * lens.y;\n        float2 rc = sp - d * dn;\n        if (lens.w > 0.0) {\n            float2 dc = -d * dn * (lens.w * (p.x * p.y) / max(hs.x * hs.y, 0.0001));\n            float3 red = bd(rc + dc);\n            float3 orange = bd(rc + dc * (2.0 / 3.0));\n            float3 yellow = bd(rc + dc * (1.0 / 3.0));\n            float3 green = bd(rc);\n            float3 cyan = bd(rc - dc * (1.0 / 3.0));\n            float3 blue = bd(rc - dc * (2.0 / 3.0));\n            float3 purple = bd(rc - dc);\n            col = float3(\n                red.r / 3.5 + orange.r / 3.5 + yellow.r / 3.5 + purple.r / 7.0,\n                orange.g / 7.0 + yellow.g / 3.5 + green.g / 3.5 + cyan.g / 3.5,\n                cyan.b / 3.0 + blue.b / 3.0 + purple.b / 3.0);\n        } else {\n            col = bd(rc);\n        }\n    } else {\n        col = bd(sp);\n    }\n    col *= colorCtl.w;\n    float l = dot(col, float3(0.213, 0.715, 0.072));\n    col = clamp(colorCtl.y * mix(float3(l), col, colorCtl.z) + (0.5 - 0.5 * colorCtl.y + colorCtl.x),\n            0.0, 1.0);\n    float4 tn = float4(tint);\n    if (tn.a > 0.0) {\n        col = mix(col, hueBlend(col, tn.rgb), tn.a);\n        col = mix(col, tn.rgb, 0.75 * tn.a);\n    }\n    float4 sf = float4(surface);\n    col = mix(col, sf.rgb, sf.a);\n    if (shade.w > 0.0) {\n        float sigI = 0.57735 * innerShade.x + 0.5;\n        col *= 1.0 - shade.w * phi(sdAll(coord - float2(0.0, innerShade.y)) / sigI);\n    }\n    float lit = light.z + (1.0 - light.z) * pow(ld, rim.w);\n    float sigR = 0.57735 * rim.y + 0.5;\n    float band = clamp(phi((rim.x - t) / sigR) - phi((-rim.x - t) / sigR), 0.0, 1.0);\n    if (misc.y < 0.5) {\n        col += rim.z * lit * band;\n        col += light.w * lit * (facing >= 0.0 ? 1.0 : misc.z) * exp(-t / max(edge.x, 0.001));\n    } else {\n        col = mix(col, float3(facing > 0.0 ? 1.0 : 0.0), rim.z * pow(ld, rim.w) * band);\n    }\n    if (press.z > 0.0) {\n        float2 f = clamp(press.xy, box.xy, box.zw);\n        float dist = distance(coord, f);\n        col += press.z * (0.08 + 0.15 * (1.0 - smoothstep(press.w * 0.5, press.w, dist)));\n    }\n    col = clamp(col, 0.0, 1.0);\n    float a = cov + outA * (1.0 - cov);\n    return half4(float4(col * cov, a) * misc.x);\n}\n";
    static final String AGSL_ADD = "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nlayout(color) uniform half4 ground;\nlayout(color) uniform half4 tint;\nlayout(color) uniform half4 surface;\nuniform float4 rim;\nuniform float4 light;\nuniform float4 edge;\nuniform float4 shade;\nuniform float2 innerShade;\nuniform float4 press;\nuniform float4 misc;\nuniform shader edgeTex;\nuniform float4 edgeMap;\nuniform float4 refr;\nfloat sdAll(float2 c) {\n    float a = sdRound(c - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    if (mrg.x <= 0.0) return a;\n    float b = sdRound(c - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n    float h = sminH(a, b, mrg.x);\n    return mix(b, a, h) - mrg.x * h * (1.0 - h);\n}\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nhalf4 main(float2 coord) {\n    float2 cA = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 p = coord - cA;\n    float sd;\n    float2 n;\n    if (mrg.x > 0.0) {\n        float2 cB = (box2.xy + box2.zw) * 0.5;\n        float2 hsB = (box2.zw - box2.xy) * 0.5;\n        float a = sdRound(p, hs, corner);\n        float b = sdRound(coord - cB, hsB, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n        float2 gA = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n        float2 gB = gradBox(coord - cB, hsB, min(corner2.x * 1.5, min(hsB.x, hsB.y)));\n        float2 g = mix(gB, gA, h);\n        float gl = length(g);\n        n = gl > 0.0001 ? g / gl : gA;\n    } else {\n        sd = sdRound(p, hs, corner);\n        n = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n    }\n    float facing = dot(n, light.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (edge.y > 0.0) {\n        float hw = edge.z * 0.5;\n        ringA = edge.y * clamp(1.0 - abs(sd - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - edge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (shade.z > 0.0) {\n        float sig = 0.57735 * shade.x + 0.5;\n        shadowA = shade.z * phi(-sdAll(coord - float2(0.0, shade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA);\n    float t = max(-sd, 0.0);\n    float4 gr = float4(ground);\n    float3 col = gr.rgb * gr.a;\n    float al = gr.a;\n    float4 tn = float4(tint);\n    if (tn.a > 0.0) {\n        float ta = 0.8 * tn.a;\n        col = col * (1.0 - ta) + tn.rgb * ta;\n        al = al * (1.0 - ta) + ta;\n    }\n    float4 sf = float4(surface);\n    col = col * (1.0 - sf.a) + sf.rgb * sf.a;\n    al = al * (1.0 - sf.a) + sf.a;\n    if (shade.w > 0.0) {\n        float sigI = 0.57735 * innerShade.x + 0.5;\n        float sh = shade.w * phi(sdAll(coord - float2(0.0, innerShade.y)) / sigI);\n        col = col * (1.0 - sh);\n        al = al * (1.0 - sh) + sh;\n    }\n    if (misc.w > 0.0 && t < misc.z) {\n        float x = 1.0 - t / misc.z;\n        x = x * x;\n        float lo = 0.7 * misc.w * x * (1.0 - ld);\n        float hi = misc.w * x * ld;\n        col = col * (1.0 - lo);\n        al = al * (1.0 - lo) + lo;\n        col = col * (1.0 - hi) + float3(hi);\n        al = al * (1.0 - hi) + hi;\n    }\n    if (refr.z > 0.0 && mrg.x <= 0.0 && t > 0.0 && t < refr.x) {\n        float rx = 1.0 - t / refr.x;\n        float d = (1.0 - sqrt(max(1.0 - rx * rx, 0.0))) * refr.y;\n        float2 rc = coord - d * n;\n        float3 bent = float3(edgeTex.eval(rc * edgeMap.xy + edgeMap.zw).rgb);\n        float wgt = clamp(refr.z * rx * rx, 0.0, 1.0) * (1.0 - al);\n        col = col + wgt * bent;\n        al = al + wgt;\n    }\n    float lit = light.z + (1.0 - light.z) * pow(ld, rim.w);\n    float sigR = 0.57735 * rim.y + 0.5;\n    float band = clamp(phi((rim.x - t) / sigR) - phi((-rim.x - t) / sigR), 0.0, 1.0);\n    float glow = 0.0;\n    if (misc.x < 0.5) {\n        glow = rim.z * lit * band\n                + light.w * lit * (facing >= 0.0 ? 1.0 : misc.y) * exp(-t / max(edge.x, 0.001));\n    } else {\n        float ra = clamp(rim.z * pow(ld, rim.w) * band, 0.0, 1.0);\n        col = col * (1.0 - ra) + float3(facing > 0.0 ? ra : 0.0);\n        al = al * (1.0 - ra) + ra;\n    }\n    if (press.z > 0.0) {\n        float2 f = clamp(press.xy, box.xy, box.zw);\n        float dist = distance(coord, f);\n        glow += press.z * (0.08 + 0.15 * (1.0 - smoothstep(press.w * 0.5, press.w, dist)));\n    }\n    glow = clamp(glow, 0.0, 1.0);\n    col = col * (1.0 - glow) + float3(glow);\n    al = al * (1.0 - glow) + glow;\n    return half4(float4(col * cov, al * cov + outA * (1.0 - cov)));\n}\n";
    static final String AGSL_ERASE = "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nuniform float eraseAmt;\nhalf4 main(float2 coord) {\n    float a = sdRound(coord - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    float sd = a;\n    float e = eraseAmt;\n    if (mrg.x > 0.0) {\n        float b = sdRound(coord - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n    }\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    return half4(0.0, 0.0, 0.0, clamp(e, 0.0, 1.0) * cov);\n}\n";
    static final String AGSL_GROUP = "uniform shader backdrop;\nuniform shader backdropFrom;\nuniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\nuniform float4 gSurf[5];\nuniform float4 gTint[5];\nuniform float4 gFx[5];\nuniform float4 gPress[5];\nuniform float4 gMap;\nuniform float4 gLens;\nuniform float4 gColor;\nuniform float4 gRim;\nuniform float4 gLight;\nuniform float4 gEdge;\nuniform float4 gShade;\nuniform float4 gMisc;\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nfloat3 bd(float2 p) {\n    float2 q = p * gMap.xy + gMap.zw;\n    float3 c = float3(backdrop.eval(q).rgb);\n    if (gColor.z < 1.0) c = mix(float3(backdropFrom.eval(q).rgb), c, gColor.z);\n    return c;\n}\nfloat lumW(float3 c) {\n    return dot(c, float3(0.3, 0.59, 0.11));\n}\nfloat3 clipColor(float3 c) {\n    float l = lumW(c);\n    float n = min(c.r, min(c.g, c.b));\n    float x = max(c.r, max(c.g, c.b));\n    float3 r = c;\n    if (n < 0.0) r = l + (r - l) * l / max(l - n, 0.00001);\n    if (x > 1.0) r = l + (r - l) * (1.0 - l) / max(x - l, 0.00001);\n    return r;\n}\nfloat3 hueBlend(float3 dst, float3 src) {\n    float sMax = max(dst.r, max(dst.g, dst.b));\n    float sMin = min(dst.r, min(dst.g, dst.b));\n    float mx = max(src.r, max(src.g, src.b));\n    float mn = min(src.r, min(src.g, src.b));\n    float3 c = mx > mn ? (src - mn) * (sMax - sMin) / (mx - mn) : float3(0.0);\n    return clipColor(c + (lumW(dst) - lumW(c)));\n}\nhalf4 main(float2 coord) {\n    float tau = max(gCtl.y, 0.5);\n    float d = 0.0;\n    float2 g = float2(0.0);\n    float2 cen = float2(0.0);\n    float2 hsz = float2(1.0);\n    float mn = 0.0;\n    float sw = 0.0;\n    float4 surf = float4(0.0);\n    float4 tint = float4(0.0);\n    float4 fx = float4(0.0);\n    float pg = 0.0;\n    float dTop = 1000.0;\n    float4 tSurf = float4(0.0);\n    float4 tTint = float4(0.0);\n    float4 tFx = float4(0.0);\n    float tPg = 0.0;\n    float own = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float2 cb = (b.xy + b.zw) * 0.5;\n            float2 hb = (b.zw - b.xy) * 0.5;\n            float2 q = coord - cb;\n            float di = sdRound(q, hb, s.xyz);\n            float2 gi = gradBox(q, hb, min(s.x * 1.5, min(hb.x, hb.y)));\n            float4 pr = gPress[i];\n            float pgi = 0.0;\n            if (pr.z > 0.0) {\n                float dist = distance(coord, clamp(pr.xy, b.xy, b.zw));\n                pgi = pr.z * (0.08 + 0.15 * (1.0 - smoothstep(pr.w * 0.5, pr.w, dist)));\n            }\n            float4 vi = gSurf[i];\n            float4 ti = gTint[i];\n            float4 fi = gFx[i];\n            if (i == 0) {\n                d = di;\n                g = gi;\n                cen = cb;\n                hsz = hb;\n                mn = di;\n                sw = 1.0;\n                surf = vi;\n                tint = ti;\n                fx = fi;\n                pg = pgi;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n                g = mix(gi, g, h);\n                cen = mix(cb, cen, h);\n                hsz = mix(hb, hsz, h);\n                if (di < mn) {\n                    float f = exp((di - mn) / tau);\n                    sw *= f;\n                    surf *= f;\n                    tint *= f;\n                    fx *= f;\n                    pg *= f;\n                    mn = di;\n                }\n                float wi = exp((mn - di) / tau);\n                sw += wi;\n                surf += vi * wi;\n                tint += ti * wi;\n                fx += fi * wi;\n                pg += pgi * wi;\n            }\n            if (abs(float(i) - gCtl.z) < 0.5) {\n                dTop = di;\n                tSurf = vi;\n                tTint = ti;\n                tFx = fi;\n                tPg = pgi;\n            } else {\n                own = max(own, clamp(1.5 - di, 0.0, 1.0));\n            }\n        }\n    }\n    float inv = 1.0 / max(sw, 0.0001);\n    surf *= inv;\n    tint *= inv;\n    fx *= inv;\n    pg *= inv;\n    bool cover = gCtl.w > 0.5;\n    float ct = gCtl.z > -0.5 ? 1.0 - smoothstep(-tau, tau, dTop) : 0.0;\n    float cov = clamp(0.5 - d, 0.0, 1.0);\n    float msk = 1.0;\n    if (cover) {\n        msk = ct * own;\n        if (msk * cov <= 0.0) return half4(0.0);\n    }\n    float lk = cover ? 1.0 : ct;\n    surf = mix(surf, tSurf, lk);\n    tint = mix(tint, tTint, lk);\n    fx = mix(fx, tFx, lk);\n    pg = mix(pg, tPg, lk);\n    float gl = length(g);\n    float2 n = gl > 0.0001 ? g / gl : float2(0.0);\n    float facing = dot(n, gLight.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (gEdge.y > 0.0) {\n        float hw = gEdge.z * 0.5;\n        ringA = gEdge.y * clamp(1.0 - abs(d - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - gEdge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (gShade.z > 0.0 && !cover) {\n        float sig = 0.57735 * gShade.x + 0.5;\n        shadowA = gShade.z * phi(-sdGroup(coord - float2(0.0, gShade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float op = fx.z;\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA * op);\n    float t = max(-d, 0.0);\n    float2 p = coord - cen;\n    float2 sp = cen + p / max(gLight.w, 0.01);\n    float3 col;\n    if (t < gLens.x && gLens.y > 0.0) {\n        float2 dn = n;\n        if (gLens.z > 0.0) dn = normalize(n + gLens.z * normalize(p + float2(0.0001, 0.0001)));\n        float x = 1.0 - t / gLens.x;\n        float dd = (1.0 - sqrt(max(1.0 - x * x, 0.0))) * gLens.y;\n        float2 rc = sp - dd * dn;\n        if (gLens.w > 0.0) {\n            float2 dc = -dd * dn * (gLens.w * (p.x * p.y) / max(hsz.x * hsz.y, 0.0001));\n            float3 red = bd(rc + dc);\n            float3 orange = bd(rc + dc * (2.0 / 3.0));\n            float3 yellow = bd(rc + dc * (1.0 / 3.0));\n            float3 green = bd(rc);\n            float3 cyan = bd(rc - dc * (1.0 / 3.0));\n            float3 blue = bd(rc - dc * (2.0 / 3.0));\n            float3 purple = bd(rc - dc);\n            col = float3(\n                red.r / 3.5 + orange.r / 3.5 + yellow.r / 3.5 + purple.r / 7.0,\n                orange.g / 7.0 + yellow.g / 3.5 + green.g / 3.5 + cyan.g / 3.5,\n                cyan.b / 3.0 + blue.b / 3.0 + purple.b / 3.0);\n        } else {\n            col = bd(rc);\n        }\n    } else {\n        col = bd(sp);\n    }\n    col *= gColor.w;\n    float l = dot(col, float3(0.213, 0.715, 0.072));\n    col = clamp(gColor.y * mix(float3(l), col, fx.y) + (0.5 - 0.5 * gColor.y + gColor.x),\n            0.0, 1.0);\n    if (tint.a > 0.001) {\n        float3 tc = tint.rgb / tint.a;\n        col = mix(col, hueBlend(col, tc), tint.a);\n        col = mix(col, tc, 0.75 * tint.a);\n    }\n    col = col * (1.0 - surf.a) + surf.rgb;\n    if (gShade.w > 0.0) {\n        float sigI = 0.57735 * gMisc.x + 0.5;\n        col *= 1.0 - gShade.w * phi(sdGroup(coord - float2(0.0, gMisc.y)) / sigI);\n    }\n    float lit = gLight.z + (1.0 - gLight.z) * pow(ld, gRim.w);\n    float sigR = 0.57735 * gRim.y + 0.5;\n    float band = clamp(phi((gRim.x - t) / sigR) - phi((-gRim.x - t) / sigR), 0.0, 1.0);\n    if (gMisc.z < 0.5) {\n        col += gRim.z * lit * band;\n        col += fx.x * lit * (facing >= 0.0 ? 1.0 : gMisc.w) * exp(-t / max(gEdge.x, 0.001));\n    } else {\n        col = mix(col, float3(facing > 0.0 ? 1.0 : 0.0), gRim.z * pow(ld, gRim.w) * band);\n    }\n    col = clamp(col + pg, 0.0, 1.0);\n    if (cover) return half4(float4(col, 1.0) * (cov * msk));\n    float a = cov + outA * (1.0 - cov);\n    return half4(float4(col * cov, a) * op);\n}\n";
    static final String AGSL_GROUP_ADD = "uniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\nuniform float4 gVeil[5];\nuniform float4 gTint[5];\nuniform float4 gGround[5];\nuniform float4 gFx[5];\nuniform float4 gPress[5];\nuniform float4 gRim;\nuniform float4 gLight;\nuniform float4 gEdge;\nuniform float4 gShade;\nuniform float4 gMisc;\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nhalf4 main(float2 coord) {\n    float tau = max(gCtl.y, 0.5);\n    float d = 0.0;\n    float2 g = float2(0.0);\n    float mn = 0.0;\n    float sw = 0.0;\n    float4 veil = float4(0.0);\n    float4 tint = float4(0.0);\n    float4 ground = float4(0.0);\n    float4 fx = float4(0.0);\n    float pg = 0.0;\n    float dTop = 1000.0;\n    float4 tVeil = float4(0.0);\n    float4 tTint = float4(0.0);\n    float4 tGround = float4(0.0);\n    float4 tFx = float4(0.0);\n    float tPg = 0.0;\n    float own = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float2 hb = (b.zw - b.xy) * 0.5;\n            float2 q = coord - (b.xy + b.zw) * 0.5;\n            float di = sdRound(q, hb, s.xyz);\n            float2 gi = gradBox(q, hb, min(s.x * 1.5, min(hb.x, hb.y)));\n            float4 pr = gPress[i];\n            float pgi = 0.0;\n            if (pr.z > 0.0) {\n                float dist = distance(coord, clamp(pr.xy, b.xy, b.zw));\n                pgi = pr.z * (0.08 + 0.15 * (1.0 - smoothstep(pr.w * 0.5, pr.w, dist)));\n            }\n            float4 vi = gVeil[i];\n            float4 ti = gTint[i];\n            float4 oi = gGround[i];\n            float4 fi = gFx[i];\n            if (i == 0) {\n                d = di;\n                g = gi;\n                mn = di;\n                sw = 1.0;\n                veil = vi;\n                tint = ti;\n                ground = oi;\n                fx = fi;\n                pg = pgi;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n                g = mix(gi, g, h);\n                if (di < mn) {\n                    float f = exp((di - mn) / tau);\n                    sw *= f;\n                    veil *= f;\n                    tint *= f;\n                    ground *= f;\n                    fx *= f;\n                    pg *= f;\n                    mn = di;\n                }\n                float wi = exp((mn - di) / tau);\n                sw += wi;\n                veil += vi * wi;\n                tint += ti * wi;\n                ground += oi * wi;\n                fx += fi * wi;\n                pg += pgi * wi;\n            }\n            if (abs(float(i) - gCtl.z) < 0.5) {\n                dTop = di;\n                tVeil = vi;\n                tTint = ti;\n                tGround = oi;\n                tFx = fi;\n                tPg = pgi;\n            } else {\n                own = max(own, clamp(1.5 - di, 0.0, 1.0));\n            }\n        }\n    }\n    float inv = 1.0 / max(sw, 0.0001);\n    veil *= inv;\n    tint *= inv;\n    ground *= inv;\n    fx *= inv;\n    pg *= inv;\n    bool cover = gCtl.w > 0.5;\n    float ct = gCtl.z > -0.5 ? 1.0 - smoothstep(-tau, tau, dTop) : 0.0;\n    float cov = clamp(0.5 - d, 0.0, 1.0);\n    float msk = 1.0;\n    if (cover) {\n        msk = ct * own;\n        if (msk * cov <= 0.0) return half4(0.0);\n    }\n    float lk = cover ? 1.0 : ct;\n    veil = mix(veil, tVeil, lk);\n    tint = mix(tint, tTint, lk);\n    ground = mix(ground, tGround, lk);\n    fx = mix(fx, tFx, lk);\n    pg = mix(pg, tPg, lk);\n    float gl = length(g);\n    float2 n = gl > 0.0001 ? g / gl : float2(0.0);\n    float facing = dot(n, gLight.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (gEdge.y > 0.0) {\n        float hw = gEdge.z * 0.5;\n        ringA = gEdge.y * clamp(1.0 - abs(d - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - gEdge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (gShade.z > 0.0 && !cover) {\n        float sig = 0.57735 * gShade.x + 0.5;\n        shadowA = gShade.z * phi(-sdGroup(coord - float2(0.0, gShade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float op = fx.w;\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA * op);\n    float t = max(-d, 0.0);\n    float3 col = ground.rgb;\n    float al = ground.a;\n    float ta = 0.8 * tint.a;\n    col = col * (1.0 - ta) + tint.rgb * 0.8;\n    al = al * (1.0 - ta) + ta;\n    col = col * (1.0 - veil.a) + veil.rgb;\n    al = al * (1.0 - veil.a) + veil.a;\n    if (gShade.w > 0.0) {\n        float sigI = 0.57735 * gMisc.z + 0.5;\n        float sh = gShade.w * phi(sdGroup(coord - float2(0.0, gMisc.w)) / sigI);\n        col = col * (1.0 - sh);\n        al = al * (1.0 - sh) + sh;\n    }\n    if (fx.y > 0.0 && t < fx.z) {\n        float x = 1.0 - t / fx.z;\n        x = x * x;\n        float lo = 0.7 * fx.y * x * (1.0 - ld);\n        float hi = fx.y * x * ld;\n        col = col * (1.0 - lo);\n        al = al * (1.0 - lo) + lo;\n        col = col * (1.0 - hi) + float3(hi);\n        al = al * (1.0 - hi) + hi;\n    }\n    float lit = gLight.z + (1.0 - gLight.z) * pow(ld, gRim.w);\n    float sigR = 0.57735 * gRim.y + 0.5;\n    float band = clamp(phi((gRim.x - t) / sigR) - phi((-gRim.x - t) / sigR), 0.0, 1.0);\n    float glow = 0.0;\n    if (gMisc.x < 0.5) {\n        glow = gRim.z * lit * band\n                + fx.x * lit * (facing >= 0.0 ? 1.0 : gMisc.y) * exp(-t / max(gEdge.x, 0.001));\n    } else {\n        float ra = clamp(gRim.z * pow(ld, gRim.w) * band, 0.0, 1.0);\n        col = col * (1.0 - ra) + float3(facing > 0.0 ? ra : 0.0);\n        al = al * (1.0 - ra) + ra;\n    }\n    glow = clamp(glow + pg, 0.0, 1.0);\n    col = col * (1.0 - glow) + float3(glow);\n    al = al * (1.0 - glow) + glow;\n    if (cover) return half4(float4(col, al) * (cov * msk));\n    float kk = cov * op;\n    return half4(float4(col * kk, al * kk + outA * (1.0 - cov) * op));\n}\n";
    static final String AGSL_GROUP_ERASE = "uniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\nuniform float4 gErase[5];\nhalf4 main(float2 coord) {\n    float tau = max(gCtl.y, 0.5);\n    float d = 0.0;\n    float mn = 0.0;\n    float sw = 0.0;\n    float e = 0.0;\n    float dTop = 1000.0;\n    float eTop = 0.0;\n    float own = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(coord - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            float ei = gErase[i].x;\n            if (i == 0) {\n                d = di;\n                mn = di;\n                sw = 1.0;\n                e = ei;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n                if (di < mn) {\n                    float f = exp((di - mn) / tau);\n                    sw *= f;\n                    e *= f;\n                    mn = di;\n                }\n                float wi = exp((mn - di) / tau);\n                sw += wi;\n                e += ei * wi;\n            }\n            if (abs(float(i) - gCtl.z) < 0.5) {\n                dTop = di;\n                eTop = ei;\n            } else {\n                own = max(own, clamp(1.5 - di, 0.0, 1.0));\n            }\n        }\n    }\n    float cov = clamp(0.5 - d, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0);\n    float ct = gCtl.z > -0.5 ? 1.0 - smoothstep(-tau, tau, dTop) : 0.0;\n    if (gCtl.w > 0.5) return half4(0.0, 0.0, 0.0, cov * ct * own);\n    float ea = mix(e / max(sw, 0.0001), eTop, ct);\n    return half4(0.0, 0.0, 0.0, clamp(ea, 0.0, 1.0) * cov);\n}\n";
    private static final int A_BOX = 0;
    private static final int A_BOX2 = 2;
    private static final int A_CORNER = 1;
    private static final int A_CORNER2 = 3;
    private static final int A_EDGE = 7;
    private static final int A_EDGEMAP = 12;
    private static final int A_INNER = 9;
    private static final int A_LIGHT = 6;
    private static final int A_MERGE = 4;
    private static final int A_MISC = 11;
    private static final int A_PRESS = 10;
    private static final int A_REFR = 13;
    private static final int A_RIM = 5;
    private static final int A_SHADE = 8;
    static final int COVER_ALL = 2;
    static final int COVER_NONE = 0;
    static final int COVER_PANEL = 1;
    static final float EDGE_AMOUNT_PT = 7.0f;
    static final float EDGE_BAND_PT = 2.75f;
    private static final int E_AMOUNT = 5;
    private static final int E_BOX = 0;
    private static final int E_BOX2 = 2;
    private static final int E_CORNER = 1;
    private static final int E_CORNER2 = 3;
    private static final int E_MERGE = 4;
    private static final int GA_EDGE = 10;
    private static final int GA_FX = 6;
    private static final int GA_GROUND = 5;
    private static final int GA_LIGHT = 9;
    private static final int GA_MISC = 12;
    private static final int GA_PRESS = 7;
    private static final int GA_RIM = 8;
    private static final int GA_SHADE = 11;
    private static final int GA_TINT = 4;
    private static final int GA_VEIL = 3;
    private static final int GC_COLOR = 9;
    private static final int GC_EDGE = 12;
    private static final int GC_FX = 5;
    private static final int GC_LENS = 8;
    private static final int GC_LIGHT = 11;
    private static final int GC_MAP = 7;
    private static final int GC_MISC = 14;
    private static final int GC_PRESS = 6;
    private static final int GC_RIM = 10;
    private static final int GC_SHADE = 13;
    private static final int GC_SURF = 3;
    private static final int GC_TINT = 4;
    private static final int GE_AMT = 3;
    private static final String GFN = "float2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\n";
    static final int GROUP_MAX = 5;
    private static final int GROUP_WARM = 4;
    private static final String GSHAPE = "uniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\n";
    private static final int G_BOX = 0;
    private static final int G_CTL = 2;
    private static final int G_SHAPE = 1;
    private static final String HUE = "float lumW(float3 c) {\n    return dot(c, float3(0.3, 0.59, 0.11));\n}\nfloat3 clipColor(float3 c) {\n    float l = lumW(c);\n    float n = min(c.r, min(c.g, c.b));\n    float x = max(c.r, max(c.g, c.b));\n    float3 r = c;\n    if (n < 0.0) r = l + (r - l) * l / max(l - n, 0.00001);\n    if (x > 1.0) r = l + (r - l) * (1.0 - l) / max(x - l, 0.00001);\n    return r;\n}\nfloat3 hueBlend(float3 dst, float3 src) {\n    float sMax = max(dst.r, max(dst.g, dst.b));\n    float sMin = min(dst.r, min(dst.g, dst.b));\n    float mx = max(src.r, max(src.g, src.b));\n    float mn = min(src.r, min(src.g, src.b));\n    float3 c = mx > mn ? (src - mn) * (sMax - sMin) / (mx - mn) : float3(0.0);\n    return clipColor(c + (lumW(dst) - lumW(c)));\n}\n";
    static final float LUMA_CEIL = 0.55f;
    static final float LUMA_KNEE = 0.35f;
    static final int MAX_GROUPS = 4;
    static final int MAX_SLOTS = 96;
    static final int MODE_CAPTURE = 0;
    static final int MODE_LIVE = 1;
    static final int MODE_SOLID = 2;
    private static final int N_UNIFORMS = 19;
    private static final String SHAPE = "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    float a = cr.y;\n    float2 q = abs(p) - (hs - float2(a));\n    float2 m = max(q, 0.0);\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\n";
    private static final int U_BDMAP = 0;
    private static final int U_BOX = 1;
    private static final int U_BOX2 = 14;
    private static final int U_COLOR = 4;
    private static final int U_CORNER = 2;
    private static final int U_CORNER2 = 15;
    private static final int U_EDGE = 8;
    private static final int U_INNER = 10;
    private static final int U_LENS = 3;
    private static final int U_LIGHT = 7;
    private static final int U_MERGE = 16;
    private static final int U_MISC = 12;
    private static final int U_MIX = 13;
    private static final int U_PRESS = 11;
    private static final int U_RIM = 6;
    private static final int U_SHADE = 9;
    private static final int U_UNDER = 17;
    private static final int U_UNDERXF = 18;
    private static final int U_ZOOM = 5;
    private static Bitmap grey;
    private Bitmap backdrop;
    private BitmapShader bdShader;
    private int bdVersion;
    private Slot cur;
    private BitmapShader edgeDummy;
    private int edgeH;
    private BitmapShader edgeShader;
    private float edgeStrength;
    private int edgeVersion;
    private int edgeW;
    private BitmapShader fromShader;
    private float gsKMax;
    private Look gsLook;
    private float gsMinHalf;
    private int gsN;
    private float localTx;
    private float localTy;
    private Luma luma;
    private Luma lumaFrom;
    private boolean nativeOk;
    private int next;
    private int nextGroup;
    private int nextLite;
    private float pt;
    private boolean real;
    private String[] uNames;
    private RuntimeShader uShader;
    private float[] uV;
    private int underColor;
    private float viewX;
    private float viewY;
    private static final String[] NAMES = {"bdMap", "box", "corner", "lens", "colorCtl", "zoom", "rim", "light", "edge", "shade", "innerShade", "press", "misc", "bdMix", "box2", "corner2", "mrg", "under", "underXf"};
    private static final String[] E_NAMES = {"box", "corner", "box2", "corner2", "mrg", "eraseAmt"};
    private static final String[] A_NAMES = {"box", "corner", "box2", "corner2", "mrg", "rim", "light", "edge", "shade", "innerShade", "press", "misc", "edgeMap", "refr"};
    private static final String[] GE_NAMES = {"gBox", "gShape", "gCtl", "gErase"};
    private static final String[] GA_NAMES = {"gBox", "gShape", "gCtl", "gVeil", "gTint", "gGround", "gFx", "gPress", "gRim", "gLight", "gEdge", "gShade", "gMisc"};
    private static final String[] GC_NAMES = {"gBox", "gShape", "gCtl", "gSurf", "gTint", "gFx", "gPress", "gMap", "gLens", "gColor", "gRim", "gLight", "gEdge", "gShade", "gMisc"};
    private static final String[] G_ARRAYS = {"gBox", "gShape", "gErase", "gVeil", "gTint", "gGround", "gFx", "gPress", "gSurf"};
    private final ArrayList<Lite> lites = new ArrayList<>();
    private int mode = 0;
    private int cover = 0;
    private final ArrayList<Slot> slots = new ArrayList<>();
    private final Paint pagePaint = new Paint(2);
    private final int[] loc = new int[2];
    private final RectF dst = new RectF();
    private float mixT = 1.0f;
    private final RectF edgeOnScreen = new RectF();
    private final RectF backdropOnScreen = new RectF();
    private float localScaleX = 1.0f;
    private float localScaleY = 1.0f;
    private float lightX = 0.0f;
    private float lightY = 1.0f;
    private float pageDim = -1.0f;
    private final RectF under = new RectF();
    private float underSx = 1.0f;
    private float underSy = 1.0f;
    private final float[] cornerA = new float[3];
    private final float[] cornerB = new float[3];
    private final ArrayList<GSet> groupsLive = new ArrayList<>();
    private final ArrayList<GSet> groupsCapture = new ArrayList<>();
    private boolean groupOk = true;
    private final float[] gsBox = new float[20];
    private final float[] gsShape = new float[20];
    private final float[] gsColor = new float[20];
    private final float[] gsTint = new float[20];
    private final float[] gsGround = new float[20];
    private final float[] gsFx = new float[20];
    private final float[] gsPress = new float[20];
    private final float[] gsErase = new float[20];
    private final float[] gsOpacity = new float[5];
    private final float[] gsEraseOwn = new float[5];
    private int gsTop = -1;
    private final RectF gsTopBox = new RectF();
    private final RectF gsTmp = new RectF();
    private final Path capsule = new Path();
    private final Path level = new Path();

    static final class Look {
        boolean edgeRefract;
        boolean eraseExact;
        float refractionHeight = 6.0f;
        float refractionAmount = 40.0f;
        float heightShare = 0.4f;
        float amountShare = 1.2f;
        float depthEffect = 1.0f;
        float dispersion = 0.0f;
        float zoom = 1.0f;
        float brightness = 0.0f;
        float contrast = 1.0f;
        float saturation = 1.2f;
        float gain = 1.0f;
        float adapt = 1.0f;
        int tint = 0;
        int surface = 268435455;
        float rimWidth = 0.67f;
        float rimBlur = 0.25f;
        float rimAlpha = 0.6f;
        float rimFalloff = 3.5f;
        float ambient = 0.0f;
        int rimStyle = 0;
        float glowAlpha = 0.15f;
        float glowFalloff = 4.0f;
        float glowAway = 0.5f;
        float ringAlpha = Glass.LUMA_KNEE;
        float ringWidth = 1.0f;
        float ringFade = 1.0f;
        float shadowRadius = 0.0f;
        float shadowOffsetY = 0.0f;
        float shadowAlpha = 0.0f;
        float innerRadius = 0.0f;
        float innerOffsetY = 0.0f;
        float innerAlpha = 0.0f;
        float erase = 0.9f;
        int veil = 0;
        int solid = -13487562;
        float edgeBand = 0.06f;
        float edgeWidth = 2.0f;

        Look() {
        }

        Look copy() {
            Look look = new Look();
            look.set(this);
            return look;
        }

        Look set(Look look) {
            this.refractionHeight = look.refractionHeight;
            this.refractionAmount = look.refractionAmount;
            this.heightShare = look.heightShare;
            this.amountShare = look.amountShare;
            this.depthEffect = look.depthEffect;
            this.dispersion = look.dispersion;
            this.zoom = look.zoom;
            this.brightness = look.brightness;
            this.contrast = look.contrast;
            this.saturation = look.saturation;
            this.gain = look.gain;
            this.adapt = look.adapt;
            this.tint = look.tint;
            this.surface = look.surface;
            this.rimWidth = look.rimWidth;
            this.rimBlur = look.rimBlur;
            this.rimAlpha = look.rimAlpha;
            this.rimFalloff = look.rimFalloff;
            this.ambient = look.ambient;
            this.rimStyle = look.rimStyle;
            this.glowAlpha = look.glowAlpha;
            this.glowFalloff = look.glowFalloff;
            this.glowAway = look.glowAway;
            this.ringAlpha = look.ringAlpha;
            this.ringWidth = look.ringWidth;
            this.ringFade = look.ringFade;
            this.shadowRadius = look.shadowRadius;
            this.shadowOffsetY = look.shadowOffsetY;
            this.shadowAlpha = look.shadowAlpha;
            this.innerRadius = look.innerRadius;
            this.innerOffsetY = look.innerOffsetY;
            this.innerAlpha = look.innerAlpha;
            this.erase = look.erase;
            this.eraseExact = look.eraseExact;
            this.veil = look.veil;
            this.solid = look.solid;
            this.edgeBand = look.edgeBand;
            this.edgeWidth = look.edgeWidth;
            this.edgeRefract = look.edgeRefract;
            return this;
        }

        Look lerp(Look look, Look look2, float f) {
            boolean z = false;
            set(look);
            this.refractionHeight = Glass.mix(look.refractionHeight, look2.refractionHeight, f);
            this.refractionAmount = Glass.mix(look.refractionAmount, look2.refractionAmount, f);
            this.depthEffect = Glass.mix(look.depthEffect, look2.depthEffect, f);
            this.dispersion = Glass.mix(look.dispersion, look2.dispersion, f);
            this.zoom = Glass.mix(look.zoom, look2.zoom, f);
            this.brightness = Glass.mix(look.brightness, look2.brightness, f);
            this.contrast = Glass.mix(look.contrast, look2.contrast, f);
            this.saturation = Glass.mix(look.saturation, look2.saturation, f);
            this.gain = Glass.mix(look.gain, look2.gain, f);
            this.adapt = Glass.mix(look.adapt, look2.adapt, f);
            this.tint = Glass.mixColor(look.tint, look2.tint, f);
            this.surface = Glass.mixColor(look.surface, look2.surface, f);
            this.rimAlpha = Glass.mix(look.rimAlpha, look2.rimAlpha, f);
            this.glowAlpha = Glass.mix(look.glowAlpha, look2.glowAlpha, f);
            this.ringAlpha = Glass.mix(look.ringAlpha, look2.ringAlpha, f);
            this.shadowAlpha = Glass.mix(look.shadowAlpha, look2.shadowAlpha, f);
            this.innerAlpha = Glass.mix(look.innerAlpha, look2.innerAlpha, f);
            this.erase = Glass.mix(look.erase, look2.erase, f);
            this.veil = (look.veil == 0 && look2.veil == 0) ? 0 : Glass.mixColor(look.veil != 0 ? look.veil : look.surface, look2.veil != 0 ? look2.veil : look2.surface, f);
            this.solid = Glass.mixColor(look.solid, look2.solid, f);
            this.edgeBand = Glass.mix(look.edgeBand, look2.edgeBand, f);
            if (look.edgeRefract && look2.edgeRefract) {
                z = true;
            }
            this.edgeRefract = z;
            return this;
        }

        static Look module() {
            Look look = new Look();
            look.erase = 0.2f;
            look.surface = 721420287;
            look.gain = 0.54f;
            look.solid = -15329766;
            look.rimWidth = 0.75f;
            look.rimAlpha = 0.45f;
            look.glowAlpha = 0.25f;
            look.glowFalloff = 1.5f;
            look.glowAway = 1.0f;
            look.ringAlpha = 1.0f;
            look.ringWidth = 0.6f;
            look.edgeRefract = true;
            return look;
        }

        static Look searchField() {
            Look module = module();
            module.erase = 0.0f;
            module.eraseExact = true;
            module.surface = 16777215;
            module.solid = 0;
            module.edgeRefract = false;
            module.rimAlpha = 0.225f;
            module.glowAlpha = 0.125f;
            return module;
        }

        static Look chrome() {
            Look module = module();
            module.surface = 671088639;
            module.erase = 0.18f;
            module.gain = 0.53f;
            module.rimAlpha = 0.0f;
            module.glowAlpha = 0.0f;
            module.ringAlpha = 0.0f;
            module.edgeBand = 0.0f;
            module.edgeRefract = false;
            return module;
        }

        static Look selectedWhite() {
            Look look = new Look();
            look.surface = -117440513;
            look.glowAlpha = 0.05f;
            look.erase = 0.0f;
            look.edgeBand = 0.02f;
            look.ringAlpha = 1.0f;
            look.ringWidth = 0.6f;
            look.rimWidth = 0.75f;
            look.glowFalloff = 1.5f;
            look.glowAway = 1.0f;
            look.edgeRefract = true;
            return look;
        }

        static Look selectedColor(int i) {
            Look look = new Look();
            look.tint = (-16777216) | i;
            look.surface = 352321535;
            look.saturation = 1.5f;
            look.ringAlpha = 1.0f;
            look.ringWidth = 0.6f;
            look.rimWidth = 0.75f;
            look.glowFalloff = 1.5f;
            look.glowAway = 1.0f;
            look.edgeRefract = true;
            return look;
        }

        static Look menu() {
            Look look = new Look();
            look.surface = 654311423;
            look.refractionHeight = 8.0f;
            look.refractionAmount = 24.0f;
            look.shadowRadius = 24.0f;
            look.shadowOffsetY = 4.0f;
            look.shadowAlpha = 0.1f;
            look.dispersion = 0.25f;
            look.erase = 1.0f;
            look.veil = 1114862451;
            look.solid = -12369081;
            return look;
        }

        static Look kyantControlCenter() {
            Look look = new Look();
            look.refractionHeight = 24.0f;
            look.refractionAmount = 48.0f;
            look.heightShare = 10.0f;
            look.amountShare = 10.0f;
            look.saturation = 1.5f;
            look.surface = 218103808;
            look.rimWidth = 0.5f;
            look.rimBlur = 0.25f;
            look.rimAlpha = 0.5f;
            look.rimFalloff = 2.0f;
            look.glowAlpha = 0.0f;
            look.ringAlpha = 0.0f;
            return look;
        }

        static Look kyantButton(int i) {
            Look kyantControlCenter = kyantControlCenter();
            kyantControlCenter.refractionHeight = 12.0f;
            kyantControlCenter.refractionAmount = 24.0f;
            kyantControlCenter.depthEffect = 0.0f;
            kyantControlCenter.surface = 0;
            kyantControlCenter.tint = i;
            kyantControlCenter.rimFalloff = 1.0f;
            kyantControlCenter.shadowRadius = 24.0f;
            kyantControlCenter.shadowOffsetY = 4.0f;
            kyantControlCenter.shadowAlpha = 0.1f;
            return kyantControlCenter;
        }
    }

    private static final class Slot {
        boolean colorsSet;
        int surface;
        int tint;
        int underColor;
        final RuntimeShader shader = new RuntimeShader(Glass.AGSL);
        final Paint paint = new Paint();
        final float[] v = new float[76];
        int bound = -1;

        Slot() {
            Arrays.fill(this.v, Float.NaN);
            this.paint.setShader(this.shader);
        }
    }

    private static final class Lite {
        boolean colorsSet;
        int ground;
        int surface;
        int tint;
        final RuntimeShader erase = new RuntimeShader(Glass.AGSL_ERASE);
        final RuntimeShader add = new RuntimeShader(Glass.AGSL_ADD);
        final Paint erasePaint = new Paint();
        final Paint addPaint = new Paint();
        final float[] ev = new float[Glass.E_NAMES.length * 4];
        final float[] av = new float[Glass.A_NAMES.length * 4];
        int edgeBound = -1;

        Lite() {
            Arrays.fill(this.ev, Float.NaN);
            Arrays.fill(this.av, Float.NaN);
            this.erasePaint.setShader(this.erase);
            this.erasePaint.setBlendMode(BlendMode.DST_OUT);
            this.addPaint.setShader(this.add);
        }
    }

    Glass(float f) {
        this.pt = f;
        this.slots.add(new Slot());
        clearBackdrop();
        try {
            this.lites.add(new Lite());
            this.nativeOk = true;
        } catch (Throwable th) {
            this.nativeOk = false;
            XLog.e("glass: the live programs do not compile (the flat look over the system blur)", th);
        }
    }

    void setMode(int i) {
        this.mode = i;
    }

    boolean nativeReady() {
        return this.nativeOk;
    }

    void setCover(int i) {
        this.cover = i;
    }

    float eraseOf(Look look) {
        if (this.mode != 1) {
            return 0.0f;
        }
        float max = Math.max(0.0f, Math.min(1.0f, look.erase));
        return (look.eraseExact || this.cover == 0) ? max : this.cover == 2 ? fillOf(look) < 0.995f ? 1.0f : 0.0f : max > 0.0f ? 1.0f : 0.0f;
    }

    private static Bitmap grey() {
        if (grey == null) {
            Bitmap createBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
            createBitmap.eraseColor(-9540502);
            grey = createBitmap;
        }
        return grey;
    }

    void clearBackdrop() {
        setBackdrop(grey(), new RectF(0.0f, 0.0f, 1.0f, 1.0f), null);
        this.real = false;
        this.luma = null;
        this.lumaFrom = null;
        for (int i = 0; i < this.slots.size(); i++) {
            bind(this.slots.get(i));
        }
        for (int i2 = 0; i2 < this.groupsCapture.size(); i2++) {
            GSet gSet = this.groupsCapture.get(i2);
            bindGroup(gSet.main);
            bindGroup(gSet.cover);
        }
    }

    boolean prewarm(int i) {
        if (this.mode != 0) {
            if (!this.nativeOk) {
                return false;
            }
            if (this.lites.size() >= Math.min(i, MAX_SLOTS)) {
                return warmGroup(this.groupsLive);
            }
            this.lites.add(new Lite());
            return true;
        }
        if (this.slots.size() >= Math.min(i, MAX_SLOTS)) {
            return warmGroup(this.groupsCapture);
        }
        Slot slot = new Slot();
        bind(slot);
        this.slots.add(slot);
        return true;
    }

    boolean hasBackdrop() {
        return this.real;
    }

    void setPointScale(float f) {
        this.pt = f;
    }

    void setBackdrop(Bitmap bitmap, RectF rectF) {
        setBackdrop(bitmap, rectF, null);
    }

    void setBackdrop(Bitmap bitmap, RectF rectF, Bitmap bitmap2) {
        this.backdrop = bitmap;
        this.real = true;
        this.backdropOnScreen.set(rectF);
        this.bdShader = linear(bitmap);
        this.fromShader = (bitmap2 != null && bitmap2.getWidth() == bitmap.getWidth() && bitmap2.getHeight() == bitmap.getHeight()) ? linear(bitmap2) : null;
        if (this.fromShader == null) {
            this.mixT = 1.0f;
        }
        this.bdVersion++;
    }

    void setFade(float f) {
        this.mixT = this.fromShader == null ? 1.0f : Math.max(0.0f, Math.min(1.0f, f));
        if (this.mixT >= 1.0f && this.fromShader != null) {
            this.fromShader = null;
            this.bdVersion++;
        }
    }

    void setLuma(Luma luma, Luma luma2) {
        this.luma = luma;
        this.lumaFrom = luma2;
    }

    private static BitmapShader linear(Bitmap bitmap) {
        BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        bitmapShader.setFilterMode(2);
        return bitmapShader;
    }

    private void bind(Slot slot) {
        if (slot.bound != this.bdVersion) {
            slot.shader.setInputShader("backdrop", this.bdShader);
            slot.shader.setInputShader("backdropFrom", this.fromShader != null ? this.fromShader : this.bdShader);
            slot.bound = this.bdVersion;
        }
    }

    void setEdgeBackdrop(Bitmap bitmap, RectF rectF) {
        if (bitmap == null) {
            clearEdgeBackdrop();
            return;
        }
        this.edgeShader = linear(bitmap);
        this.edgeOnScreen.set(rectF);
        this.edgeW = bitmap.getWidth();
        this.edgeH = bitmap.getHeight();
        this.edgeVersion++;
    }

    void clearEdgeBackdrop() {
        if (this.edgeShader != null) {
            this.edgeShader = null;
            this.edgeStrength = 0.0f;
            this.edgeVersion++;
        }
    }

    boolean hasEdgeBackdrop() {
        return this.edgeShader != null;
    }

    void setEdgeStrength(float f) {
        if (f < 0.0f) {
            f = 0.0f;
        } else if (f > 1.0f) {
            f = 1.0f;
        }
        this.edgeStrength = f;
    }

    private BitmapShader edgeDummy() {
        if (this.edgeDummy == null) {
            this.edgeDummy = linear(grey());
        }
        return this.edgeDummy;
    }

    Bitmap backdrop() {
        return this.backdrop;
    }

    void beginFrame(View view) {
        view.getLocationOnScreen(this.loc);
        this.viewX = this.loc[0];
        this.viewY = this.loc[1];
        this.next = 0;
        this.nextLite = 0;
        this.nextGroup = 0;
    }

    long mark() {
        return (this.nextLite << 32) | (this.next & 4294967295L);
    }

    void seek(long j) {
        this.next = Math.max(0, Math.min((int) j, this.slots.size()));
        this.nextLite = Math.max(0, Math.min((int) (j >>> 32), this.lites.size()));
    }

    private Lite nextLite() {
        Lite lite;
        if (this.nextLite < this.lites.size()) {
            lite = this.lites.get(this.nextLite);
        } else if (this.lites.size() < MAX_SLOTS) {
            lite = new Lite();
            this.lites.add(lite);
        } else {
            lite = this.lites.get(this.lites.size() - 1);
        }
        this.nextLite++;
        return lite;
    }

    private Slot nextSlot() {
        Slot slot;
        if (this.next < this.slots.size()) {
            slot = this.slots.get(this.next);
        } else if (this.slots.size() < MAX_SLOTS) {
            slot = new Slot();
            this.slots.add(slot);
        } else {
            slot = this.slots.get(this.slots.size() - 1);
        }
        this.next++;
        bind(slot);
        return slot;
    }

    void setLocalTransform(float f, float f2, float f3, float f4) {
        this.localScaleX = f;
        this.localScaleY = f2;
        this.localTx = f3;
        this.localTy = f4;
    }

    void setLightAngle(float f) {
        double radians = Math.toRadians(f);
        this.lightX = (float) Math.cos(radians);
        this.lightY = (float) Math.sin(radians);
    }

    static float gravityAngle(float f, float f2, float f3) {
        return (f * 0.5f) + (((float) Math.toDegrees(Math.atan2(f3, f2))) * 0.5f);
    }

    void drawPage(Canvas canvas, float f) {
        drawPage(canvas, f, 1.0f);
    }

    void drawPage(Canvas canvas, float f, float f2) {
        if (f2 > 0.0f) {
            this.pagePaint.setAlpha(Math.round(255.0f * Math.min(1.0f, f2)));
            if (f != this.pageDim) {
                this.pageDim = f;
                ColorMatrix colorMatrix = new ColorMatrix();
                colorMatrix.setScale(f, f, f, 1.0f);
                this.pagePaint.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
            }
            float f3 = this.backdropOnScreen.left - this.viewX;
            float f4 = this.backdropOnScreen.top - this.viewY;
            this.dst.set(f3, f4, this.backdropOnScreen.width() + f3, this.backdropOnScreen.height() + f4);
            canvas.drawBitmap(this.backdrop, (Rect) null, this.dst, this.pagePaint);
        }
    }

    void draw(Canvas canvas, Look look, RectF rectF, float f, boolean z, float f2, Press press) {
        drawShapes(canvas, look, rectF, f, z, null, 0.0f, false, 0.0f, f2, press);
    }

    void drawMerged(Canvas canvas, Look look, RectF rectF, float f, boolean z, RectF rectF2, float f2, boolean z2, float f3, float f4, Press press) {
        drawShapes(canvas, look, rectF, f, z, rectF2, f2, z2, f3, f4, press);
    }

    float fillOf(Look look) {
        return 1.0f - ((1.0f - (((look.veil != 0 ? look.veil : look.surface) >>> 24) / 255.0f)) * ((1.0f - ((0.8f * (look.tint >>> 24)) / 255.0f)) * (this.mode == 2 ? (1.0f - ((look.solid >>> 24) / 255.0f)) * 1.0f : 1.0f)));
    }

    void setUnderlay(RectF rectF, int i, float f, float f2) {
        this.under.set(rectF);
        this.underColor = i;
        this.underSx = Math.max(0.001f, f);
        this.underSy = Math.max(0.001f, f2);
    }

    private static void corner(float f, float f2, float f3, boolean z, float[] fArr) {
        float f4;
        float min = 0.5f * Math.min(f, f2);
        float max = Math.max(0.0f, Math.min(f3, min));
        float f5 = 2.0f;
        if (!z || max <= 0.0f) {
            f4 = max;
        } else {
            f4 = max * ((Math.max(0.0f, Math.min(1.0f, (min - max) / max)) * 0.6666667f) + 1.0f);
            f5 = (float) (Math.log(2.0d) / (-Math.log(1.0d - ((0.29289d * max) / f4))));
        }
        fArr[0] = max;
        fArr[1] = f4;
        fArr[2] = f5;
    }

    private void drawShapes(Canvas canvas, Look look, RectF rectF, float f, boolean z, RectF rectF2, float f2, boolean z2, float f3, float f4, Press press) {
        int i = this.underColor;
        this.underColor = 0;
        float width = rectF.width();
        float height = rectF.height();
        if (width > 0.0f && height > 0.0f && f4 > 0.0f) {
            boolean z3 = rectF2 != null && f3 > 0.0f && rectF2.width() > 0.0f && rectF2.height() > 0.0f;
            float min = Math.min(width, height) * 0.5f;
            corner(width, height, f, z, this.cornerA);
            if (this.mode != 0 && this.nativeOk) {
                drawLive(canvas, look, rectF, min, rectF2, f2, z2, z3, f3, f4, press);
                return;
            }
            this.cur = nextSlot();
            this.uShader = this.cur.shader;
            this.uV = this.cur.v;
            this.uNames = NAMES;
            float width2 = this.backdrop.getWidth() / this.backdropOnScreen.width();
            float height2 = this.backdrop.getHeight() / this.backdropOnScreen.height();
            uniform(13, this.mixT);
            uniform(0, this.localScaleX * width2, this.localScaleY * height2, ((this.localTx + this.viewX) - this.backdropOnScreen.left) * width2, ((this.localTy + this.viewY) - this.backdropOnScreen.top) * height2);
            uniform(1, rectF.left, rectF.top, rectF.right, rectF.bottom);
            uniform(2, this.cornerA[0], this.cornerA[1], this.cornerA[2]);
            if (z3) {
                corner(rectF2.width(), rectF2.height(), f2, z2, this.cornerB);
                uniform(14, rectF2.left, rectF2.top, rectF2.right, rectF2.bottom);
                uniform(U_CORNER2, this.cornerB[0], this.cornerB[1], this.cornerB[2]);
                uniform(U_MERGE, f3, 0.0f, 0.0f, 0.0f);
            } else {
                uniform(U_MERGE, 0.0f, 0.0f, 0.0f, 0.0f);
            }
            uniform(3, Math.min(look.refractionHeight * this.pt, look.heightShare * min), Math.min(look.refractionAmount * this.pt, look.amountShare * min), look.depthEffect, look.dispersion);
            float f5 = look.gain;
            if (look.adapt > 0.0f) {
                float luminance = z3 ? luminance(rectF, rectF2) : luminance(rectF, null);
                if (luminance >= 0.0f) {
                    f5 *= ((adaptGain(luminance) - 1.0f) * Math.min(1.0f, look.adapt)) + 1.0f;
                }
            }
            uniform(4, look.brightness, look.contrast, look.saturation, f5);
            uniform(5, look.zoom);
            colors(look.tint, look.surface, i);
            if ((i >>> 24) != 0) {
                uniform(U_UNDER, this.under.left, this.under.top, this.under.right, this.under.bottom);
                uniform(U_UNDERXF, this.underSx, this.underSy, rectF.centerX(), rectF.centerY());
            }
            uniform(6, this.pt * look.rimWidth, this.pt * look.rimBlur, look.rimAlpha, look.rimFalloff);
            uniform(7, this.lightX, this.lightY, look.ambient, look.glowAlpha);
            uniform(8, this.pt * look.glowFalloff, look.ringAlpha, this.pt * look.ringWidth, look.ringFade);
            uniform(9, this.pt * look.shadowRadius, this.pt * look.shadowOffsetY, look.shadowAlpha, look.innerAlpha);
            uniform(10, look.innerRadius * this.pt, look.innerOffsetY * this.pt);
            if (press != null && press.progress.value > 5.0E-4f) {
                uniform(11, press.highlightX(), press.highlightY(), press.progress.value, Math.min(width, height) * 1.5f);
            } else {
                uniform(11, 0.0f, 0.0f, 0.0f, 1.0f);
            }
            uniform(12, Math.min(1.0f, f4), look.rimStyle, look.glowAway);
            float max = Math.max(look.ringWidth * this.pt, 0.0f) + 2.0f;
            float max2 = look.shadowAlpha > 0.0f ? Math.max(max, (2.5f * look.shadowRadius * this.pt) + Math.abs(look.shadowOffsetY * this.pt)) : max;
            if (!z3) {
                canvas.drawRect(rectF.left - max2, rectF.top - max2, rectF.right + max2, rectF.bottom + max2, this.cur.paint);
                return;
            }
            float max3 = Math.max(0.0f, Math.max(rectF2.left - rectF.right, rectF.left - rectF2.right));
            float max4 = Math.max(0.0f, Math.max(rectF2.top - rectF.bottom, rectF.top - rectF2.bottom));
            float f6 = max2 + (0.25f * f3);
            if ((max3 * max3) + (max4 * max4) < f3 * f3) {
                canvas.drawRect(Math.min(rectF.left, rectF2.left) - f6, Math.min(rectF.top, rectF2.top) - f6, Math.max(rectF.right, rectF2.right) + f6, f6 + Math.max(rectF.bottom, rectF2.bottom), this.cur.paint);
            } else {
                canvas.drawRect(rectF.left - max2, rectF.top - max2, rectF.right + max2, rectF.bottom + max2, this.cur.paint);
                canvas.drawRect(rectF2.left - max2, rectF2.top - max2, rectF2.right + max2, rectF2.bottom + max2, this.cur.paint);
            }
        }
    }

    private void drawLive(Canvas canvas, Look look, RectF rectF, float f, RectF rectF2, float f2, boolean z, boolean z2, float f3, float f4, Press press) {
        Lite nextLite = nextLite();
        int round = Math.round(Math.min(1.0f, f4) * 255.0f);
        if (round > 0) {
            if (z2) {
                corner(rectF2.width(), rectF2.height(), f2, z, this.cornerB);
            }
            float eraseOf = eraseOf(look);
            if (eraseOf > 0.002f) {
                this.uShader = nextLite.erase;
                this.uV = nextLite.ev;
                this.uNames = E_NAMES;
                uniform(0, rectF.left, rectF.top, rectF.right, rectF.bottom);
                uniform(1, this.cornerA[0], this.cornerA[1], this.cornerA[2]);
                if (z2) {
                    uniform(2, rectF2.left, rectF2.top, rectF2.right, rectF2.bottom);
                    uniform(3, this.cornerB[0], this.cornerB[1], this.cornerB[2]);
                    uniform(4, f3, 0.0f, 0.0f, 0.0f);
                } else {
                    uniform(4, 0.0f, 0.0f, 0.0f, 0.0f);
                }
                uniform(5, eraseOf);
                nextLite.erasePaint.setAlpha(round);
                rects(canvas, rectF, rectF2, z2, f3, 1.0f, nextLite.erasePaint);
            }
            this.uShader = nextLite.add;
            this.uV = nextLite.av;
            this.uNames = A_NAMES;
            uniform(0, rectF.left, rectF.top, rectF.right, rectF.bottom);
            uniform(1, this.cornerA[0], this.cornerA[1], this.cornerA[2]);
            if (z2) {
                uniform(2, rectF2.left, rectF2.top, rectF2.right, rectF2.bottom);
                uniform(3, this.cornerB[0], this.cornerB[1], this.cornerB[2]);
                uniform(4, f3, 0.0f, 0.0f, 0.0f);
            } else {
                uniform(4, 0.0f, 0.0f, 0.0f, 0.0f);
            }
            int i = this.mode == 2 ? look.solid : 0;
            int i2 = look.veil != 0 ? look.veil : look.surface;
            if (!nextLite.colorsSet || nextLite.ground != i) {
                nextLite.add.setColorUniform("ground", i);
            }
            if (!nextLite.colorsSet || nextLite.tint != look.tint) {
                nextLite.add.setColorUniform("tint", look.tint);
            }
            if (!nextLite.colorsSet || nextLite.surface != i2) {
                nextLite.add.setColorUniform("surface", i2);
            }
            nextLite.ground = i;
            nextLite.tint = look.tint;
            nextLite.surface = i2;
            nextLite.colorsSet = true;
            uniform(5, this.pt * look.rimWidth, this.pt * look.rimBlur, look.rimAlpha, look.rimFalloff);
            uniform(6, this.lightX, this.lightY, look.ambient, look.glowAlpha);
            uniform(7, this.pt * look.glowFalloff, look.ringAlpha, this.pt * look.ringWidth, look.ringFade);
            uniform(8, this.pt * look.shadowRadius, this.pt * look.shadowOffsetY, look.shadowAlpha, look.innerAlpha);
            uniform(9, look.innerRadius * this.pt, look.innerOffsetY * this.pt);
            if (press != null && press.progress.value > 5.0E-4f) {
                uniform(10, press.highlightX(), press.highlightY(), press.progress.value, 3.0f * f);
            } else {
                uniform(10, 0.0f, 0.0f, 0.0f, 1.0f);
            }
            uniform(11, look.rimStyle, look.glowAway, Math.max(1.0f, Math.min(look.edgeWidth * this.pt, 0.5f * f)), this.mode == 2 ? look.edgeBand * 0.5f : look.edgeBand);
            if (nextLite.edgeBound != this.edgeVersion) {
                nextLite.add.setInputShader("edgeTex", this.edgeShader != null ? this.edgeShader : edgeDummy());
                nextLite.edgeBound = this.edgeVersion;
            }
            if (this.mode == 1 && look.edgeRefract && !z2 && this.edgeShader != null && this.edgeStrength > 0.002f) {
                float max = this.edgeW / Math.max(1.0f, this.edgeOnScreen.width());
                float max2 = this.edgeH / Math.max(1.0f, this.edgeOnScreen.height());
                uniform(12, this.localScaleX * max, this.localScaleY * max2, ((this.localTx + this.viewX) - this.edgeOnScreen.left) * max, max2 * ((this.localTy + this.viewY) - this.edgeOnScreen.top));
                uniform(13, this.pt * EDGE_BAND_PT, this.pt * EDGE_AMOUNT_PT, this.edgeStrength, 0.0f);
            } else {
                uniform(13, 0.0f, 0.0f, 0.0f, 0.0f);
            }
            float max3 = Math.max(look.ringWidth * this.pt, 0.0f) + 2.0f;
            if (look.shadowAlpha > 0.0f) {
                max3 = Math.max(max3, (2.5f * look.shadowRadius * this.pt) + Math.abs(look.shadowOffsetY * this.pt));
            }
            nextLite.addPaint.setAlpha(round);
            rects(canvas, rectF, rectF2, z2, f3, max3, nextLite.addPaint);
        }
    }

    private static void rects(Canvas canvas, RectF rectF, RectF rectF2, boolean z, float f, float f2, Paint paint) {
        if (!z) {
            canvas.drawRect(rectF.left - f2, rectF.top - f2, rectF.right + f2, rectF.bottom + f2, paint);
            return;
        }
        float f3 = (0.25f * f) + f2;
        float max = Math.max(0.0f, Math.max(rectF2.left - rectF.right, rectF.left - rectF2.right));
        float max2 = Math.max(0.0f, Math.max(rectF2.top - rectF.bottom, rectF.top - rectF2.bottom));
        if ((max * max) + (max2 * max2) < f * f) {
            canvas.drawRect(Math.min(rectF.left, rectF2.left) - f3, Math.min(rectF.top, rectF2.top) - f3, Math.max(rectF.right, rectF2.right) + f3, Math.max(rectF.bottom, rectF2.bottom) + f3, paint);
        } else {
            canvas.drawRect(rectF.left - f2, rectF.top - f2, rectF.right + f2, rectF.bottom + f2, paint);
            canvas.drawRect(rectF2.left - f2, rectF2.top - f2, rectF2.right + f2, rectF2.bottom + f2, paint);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean groupArray(String str) {
        for (String str2 : G_ARRAYS) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    private static final class GProg {
        final String[] names;
        final RuntimeShader shader;
        final float[][] v;
        final Paint paint = new Paint();
        int bound = -1;

        GProg(String str, String[] strArr, BlendMode blendMode) {
            this.shader = new RuntimeShader(str);
            this.names = strArr;
            this.v = new float[strArr.length][];
            for (int i = 0; i < strArr.length; i++) {
                this.v[i] = new float[Glass.groupArray(strArr[i]) ? 20 : 4];
                Arrays.fill(this.v[i], Float.NaN);
            }
            this.paint.setShader(this.shader);
            if (blendMode != null) {
                this.paint.setBlendMode(blendMode);
            }
        }

        void set(int i, float f, float f2, float f3, float f4) {
            float[] fArr = this.v[i];
            if (fArr[0] != f || fArr[1] != f2 || fArr[2] != f3 || fArr[3] != f4) {
                fArr[0] = f;
                fArr[1] = f2;
                fArr[2] = f3;
                fArr[3] = f4;
                this.shader.setFloatUniform(this.names[i], f, f2, f3, f4);
            }
        }

        void set(int i, float[] fArr) {
            float[] fArr2 = this.v[i];
            int length = fArr2.length;
            int i2 = 0;
            while (i2 < length && fArr2[i2] == fArr[i2]) {
                i2++;
            }
            if (i2 != length) {
                System.arraycopy(fArr, 0, fArr2, 0, length);
                this.shader.setFloatUniform(this.names[i], fArr2);
            }
        }
    }

    private static final class GSet {
        final GProg cover;
        final GProg coverErase;
        boolean coverOn;
        final RectF coverRect = new RectF();
        final GProg erase;
        final GProg main;

        GSet(boolean z) {
            if (z) {
                this.erase = new GProg(Glass.AGSL_GROUP_ERASE, Glass.GE_NAMES, BlendMode.DST_OUT);
                this.main = new GProg(Glass.AGSL_GROUP_ADD, Glass.GA_NAMES, null);
                this.coverErase = new GProg(Glass.AGSL_GROUP_ERASE, Glass.GE_NAMES, BlendMode.DST_OUT);
                this.cover = new GProg(Glass.AGSL_GROUP_ADD, Glass.GA_NAMES, BlendMode.PLUS);
                return;
            }
            this.erase = null;
            this.coverErase = null;
            this.main = new GProg(Glass.AGSL_GROUP, Glass.GC_NAMES, null);
            this.cover = new GProg(Glass.AGSL_GROUP, Glass.GC_NAMES, null);
        }
    }

    boolean groupReady() {
        if (this.groupOk) {
            return this.mode == 0 ? !this.groupsCapture.isEmpty() : this.nativeOk && !this.groupsLive.isEmpty();
        }
        return false;
    }

    void skip() {
        if (this.mode == 0 || !this.nativeOk) {
            nextSlot();
        } else {
            nextLite();
        }
    }

    void groupBegin() {
        this.gsN = 0;
        this.gsTop = -1;
        this.gsKMax = 0.0f;
        this.gsMinHalf = Float.MAX_VALUE;
        this.gsLook = null;
    }

    boolean groupAdd(Look look, RectF rectF, float f, boolean z, float f2, float f3, Press press, boolean z2) {
        if (this.gsN >= 5 || look == null) {
            return false;
        }
        float width = rectF.width();
        float height = rectF.height();
        if (width <= 0.0f || height <= 0.0f) {
            return false;
        }
        int i = this.gsN;
        int i2 = i * 4;
        float min = Math.min(width, height) * 0.5f;
        corner(width, height, f, z, this.cornerA);
        this.gsBox[i2] = rectF.left;
        this.gsBox[i2 + 1] = rectF.top;
        this.gsBox[i2 + 2] = rectF.right;
        this.gsBox[i2 + 3] = rectF.bottom;
        float max = i == 0 ? 0.0f : Math.max(0.5f, f2);
        this.gsShape[i2] = this.cornerA[0];
        this.gsShape[i2 + 1] = this.cornerA[1];
        this.gsShape[i2 + 2] = this.cornerA[2];
        this.gsShape[i2 + 3] = max;
        this.gsKMax = Math.max(this.gsKMax, max);
        this.gsMinHalf = Math.min(this.gsMinHalf, min);
        if (press != null && press.progress.value > 5.0E-4f) {
            this.gsPress[i2] = press.highlightX();
            this.gsPress[i2 + 1] = press.highlightY();
            this.gsPress[i2 + 2] = press.progress.value;
            this.gsPress[i2 + 3] = 3.0f * min;
        } else {
            this.gsPress[i2] = 0.0f;
            this.gsPress[i2 + 1] = 0.0f;
            this.gsPress[i2 + 2] = 0.0f;
            this.gsPress[i2 + 3] = 1.0f;
        }
        this.gsOpacity[i] = Math.max(0.0f, Math.min(1.0f, f3));
        premul(look.tint, this.gsTint, i2);
        if (this.mode == 0) {
            premul(look.surface, this.gsColor, i2);
            premul(0, this.gsGround, i2);
            this.gsFx[i2] = look.glowAlpha;
            this.gsFx[i2 + 1] = look.saturation;
            this.gsFx[i2 + 2] = 1.0f;
            this.gsFx[i2 + 3] = 0.0f;
            this.gsEraseOwn[i] = 0.0f;
        } else {
            premul(look.veil != 0 ? look.veil : look.surface, this.gsColor, i2);
            premul(this.mode == 2 ? look.solid : 0, this.gsGround, i2);
            this.gsFx[i2] = look.glowAlpha;
            this.gsFx[i2 + 1] = this.mode == 2 ? 0.5f * look.edgeBand : look.edgeBand;
            this.gsFx[i2 + 2] = Math.max(1.0f, Math.min(look.edgeWidth * this.pt, min * 0.5f));
            this.gsFx[i2 + 3] = 1.0f;
            this.gsEraseOwn[i] = z2 ? eraseCovering(look) : eraseOf(look);
        }
        if (z2) {
            this.gsTop = i;
            this.gsTopBox.set(rectF);
        }
        if (i == 0) {
            this.gsLook = look;
        }
        this.gsN = i + 1;
        return true;
    }

    private float eraseCovering(Look look) {
        return (this.mode == 1 && fillOf(look) < 0.995f) ? 1.0f : 0.0f;
    }

    private static void premul(int i, float[] fArr, int i2) {
        float f = (i >>> 24) / 255.0f;
        fArr[i2] = (((i >> U_MERGE) & 255) / 255.0f) * f;
        fArr[i2 + 1] = (((i >> 8) & 255) / 255.0f) * f;
        fArr[i2 + 2] = ((i & 255) / 255.0f) * f;
        fArr[i2 + 3] = f;
    }

    int drawGroup(Canvas canvas, float f, boolean z) {
        GSet nextGroupSet;
        int i = this.gsN;
        this.gsN = 0;
        Look look = this.gsLook;
        if (i < 2 || look == null) {
            return -1;
        }
        int i2 = 0;
        float f2 = 0.0f;
        while (i2 < i) {
            float max = Math.max(f2, this.gsOpacity[i2]);
            i2++;
            f2 = max;
        }
        int round = Math.round(255.0f * f2);
        if (round <= 0 || (nextGroupSet = nextGroupSet()) == null) {
            return -1;
        }
        int i3 = this.nextGroup - 1;
        for (int i4 = i * 4; i4 < 20; i4++) {
            this.gsBox[i4] = 0.0f;
            this.gsShape[i4] = 0.0f;
            this.gsColor[i4] = 0.0f;
            this.gsTint[i4] = 0.0f;
            this.gsGround[i4] = 0.0f;
            this.gsFx[i4] = 0.0f;
            this.gsPress[i4] = 0.0f;
            this.gsErase[i4] = 0.0f;
        }
        boolean z2 = this.mode != 0;
        int i5 = 0;
        boolean z3 = false;
        while (i5 < i) {
            float f3 = this.gsOpacity[i5] / f2;
            this.gsFx[(z2 ? 3 : 2) + (i5 * 4)] = f3;
            float f4 = this.gsEraseOwn[i5] * f3;
            this.gsErase[i5 * 4] = f4;
            i5++;
            z3 |= f4 > 0.002f;
        }
        float max2 = Math.max(0.75f, 0.28f * f);
        int i6 = this.gsTop;
        boolean z4 = z && i6 >= 0;
        float max3 = Math.max(look.ringWidth * this.pt, 0.0f) + 2.0f;
        if (look.shadowAlpha > 0.0f) {
            max3 = Math.max(max3, (2.5f * look.shadowRadius * this.pt) + Math.abs(look.shadowOffsetY * this.pt));
        }
        float f5 = max3 + (0.25f * this.gsKMax);
        float f6 = Float.MAX_VALUE;
        float f7 = Float.MAX_VALUE;
        float f8 = -3.4028235E38f;
        int i7 = 0;
        float f9 = -3.4028235E38f;
        while (i7 < i) {
            f6 = Math.min(f6, this.gsBox[i7 * 4]);
            f7 = Math.min(f7, this.gsBox[(i7 * 4) + 1]);
            float max4 = Math.max(f9, this.gsBox[(i7 * 4) + 2]);
            f8 = Math.max(f8, this.gsBox[(i7 * 4) + 3]);
            i7++;
            f9 = max4;
        }
        float f10 = f6 - f5;
        float f11 = f7 - f5;
        float f12 = f9 + f5;
        float f13 = f8 + f5;
        int round2 = z4 ? Math.round(255.0f * this.gsOpacity[i6]) : 0;
        if (z2) {
            if (z3) {
                setGroupErase(nextGroupSet.erase, i, max2, i6, 0.0f);
                nextGroupSet.erase.paint.setAlpha(round);
                canvas.drawRect(f10, f11, f12, f13, nextGroupSet.erase.paint);
            }
            setGroupAdd(nextGroupSet.main, i, max2, i6, 0.0f, look);
            nextGroupSet.main.paint.setAlpha(round);
            canvas.drawRect(f10, f11, f12, f13, nextGroupSet.main.paint);
            if (z4) {
                setGroupErase(nextGroupSet.coverErase, i, max2, i6, 1.0f);
                setGroupAdd(nextGroupSet.cover, i, max2, i6, 1.0f, look);
                nextGroupSet.coverErase.paint.setAlpha(round2);
                nextGroupSet.cover.paint.setAlpha(round2);
            }
        } else {
            float f14 = look.gain;
            if (look.adapt > 0.0f) {
                float groupLuminance = groupLuminance(i);
                if (groupLuminance >= 0.0f) {
                    f14 *= ((adaptGain(groupLuminance) - 1.0f) * Math.min(1.0f, look.adapt)) + 1.0f;
                }
            }
            setGroupCapture(nextGroupSet.main, i, max2, i6, 0.0f, look, f14);
            nextGroupSet.main.paint.setAlpha(round);
            canvas.drawRect(f10, f11, f12, f13, nextGroupSet.main.paint);
            if (z4) {
                setGroupCapture(nextGroupSet.cover, i, max2, i6, 1.0f, look, f14);
                nextGroupSet.cover.paint.setAlpha(round2);
            }
        }
        nextGroupSet.coverOn = z4 && round2 > 0;
        if (nextGroupSet.coverOn) {
            float f15 = 2.0f + max2;
            nextGroupSet.coverRect.set(this.gsTopBox.left - f15, this.gsTopBox.top - f15, this.gsTopBox.right + f15, f15 + this.gsTopBox.bottom);
        }
        return i3;
    }

    void drawGroupCover(Canvas canvas, int i) {
        ArrayList<GSet> arrayList = this.mode == 0 ? this.groupsCapture : this.groupsLive;
        if (i >= 0 && i < arrayList.size()) {
            GSet gSet = arrayList.get(i);
            if (gSet.coverOn) {
                gSet.coverOn = false;
                RectF rectF = gSet.coverRect;
                if (gSet.coverErase != null) {
                    canvas.drawRect(rectF, gSet.coverErase.paint);
                }
                canvas.drawRect(rectF, gSet.cover.paint);
            }
        }
    }

    private GSet nextGroupSet() {
        GSet buildGroup;
        GSet gSet;
        if (!this.groupOk) {
            return null;
        }
        ArrayList<GSet> arrayList = this.mode == 0 ? this.groupsCapture : this.groupsLive;
        if (this.nextGroup < arrayList.size()) {
            gSet = arrayList.get(this.nextGroup);
        } else {
            if (this.nextGroup < 4 && (buildGroup = buildGroup()) != null) {
                arrayList.add(buildGroup);
                gSet = buildGroup;
            }
            return null;
        }
        this.nextGroup++;
        if (gSet.erase == null) {
            bindGroup(gSet.main);
            bindGroup(gSet.cover);
            return gSet;
        }
        return gSet;
    }

    void groupFailed(Throwable th) {
        if (this.groupOk) {
            XLog.e("glass: a group failed (joined controls drawn alone)", th);
        }
        this.groupOk = false;
    }

    private GSet buildGroup() {
        try {
            return new GSet(this.mode != 0);
        } catch (Throwable th) {
            this.groupOk = false;
            XLog.e("glass: the group programs do not compile (joined controls drawn alone)", th);
            return null;
        }
    }

    private boolean warmGroup(ArrayList<GSet> arrayList) {
        GSet buildGroup;
        if (!this.groupOk || arrayList.size() >= 4 || (buildGroup = buildGroup()) == null) {
            return false;
        }
        if (buildGroup.erase == null) {
            bindGroup(buildGroup.main);
            bindGroup(buildGroup.cover);
        }
        arrayList.add(buildGroup);
        return true;
    }

    private void bindGroup(GProg gProg) {
        if (gProg.bound != this.bdVersion) {
            gProg.shader.setInputShader("backdrop", this.bdShader);
            gProg.shader.setInputShader("backdropFrom", this.fromShader != null ? this.fromShader : this.bdShader);
            gProg.bound = this.bdVersion;
        }
    }

    private void setGroupShape(GProg gProg, int i, float f, int i2, float f2) {
        gProg.set(0, this.gsBox);
        gProg.set(1, this.gsShape);
        gProg.set(2, i, f, i2, f2);
    }

    private void setGroupErase(GProg gProg, int i, float f, int i2, float f2) {
        setGroupShape(gProg, i, f, i2, f2);
        gProg.set(3, this.gsErase);
    }

    private void setGroupAdd(GProg gProg, int i, float f, int i2, float f2, Look look) {
        setGroupShape(gProg, i, f, i2, f2);
        gProg.set(3, this.gsColor);
        gProg.set(4, this.gsTint);
        gProg.set(5, this.gsGround);
        gProg.set(6, this.gsFx);
        gProg.set(7, this.gsPress);
        gProg.set(8, this.pt * look.rimWidth, this.pt * look.rimBlur, look.rimAlpha, look.rimFalloff);
        gProg.set(9, this.lightX, this.lightY, look.ambient, 0.0f);
        gProg.set(10, this.pt * look.glowFalloff, look.ringAlpha, this.pt * look.ringWidth, look.ringFade);
        gProg.set(11, this.pt * look.shadowRadius, this.pt * look.shadowOffsetY, look.shadowAlpha, look.innerAlpha);
        gProg.set(12, look.rimStyle, look.glowAway, this.pt * look.innerRadius, this.pt * look.innerOffsetY);
    }

    private void setGroupCapture(GProg gProg, int i, float f, int i2, float f2, Look look, float f3) {
        setGroupShape(gProg, i, f, i2, f2);
        gProg.set(3, this.gsColor);
        gProg.set(4, this.gsTint);
        gProg.set(5, this.gsFx);
        gProg.set(6, this.gsPress);
        float width = this.backdrop.getWidth() / this.backdropOnScreen.width();
        float height = this.backdrop.getHeight() / this.backdropOnScreen.height();
        gProg.set(7, this.localScaleX * width, this.localScaleY * height, ((this.localTx + this.viewX) - this.backdropOnScreen.left) * width, height * ((this.localTy + this.viewY) - this.backdropOnScreen.top));
        float f4 = this.gsMinHalf;
        gProg.set(8, Math.min(look.refractionHeight * this.pt, look.heightShare * f4), Math.min(look.refractionAmount * this.pt, f4 * look.amountShare), look.depthEffect, look.dispersion);
        gProg.set(9, look.brightness, look.contrast, this.mixT, f3);
        gProg.set(10, this.pt * look.rimWidth, this.pt * look.rimBlur, look.rimAlpha, look.rimFalloff);
        gProg.set(11, this.lightX, this.lightY, look.ambient, look.zoom);
        gProg.set(12, this.pt * look.glowFalloff, look.ringAlpha, this.pt * look.ringWidth, look.ringFade);
        gProg.set(13, this.pt * look.shadowRadius, this.pt * look.shadowOffsetY, look.shadowAlpha, look.innerAlpha);
        gProg.set(14, this.pt * look.innerRadius, this.pt * look.innerOffsetY, look.rimStyle, look.glowAway);
    }

    private float groupLuminance(int i) {
        Luma luma = this.luma;
        if (luma == null || !this.real) {
            return -1.0f;
        }
        float lumaGroup = lumaGroup(luma, i);
        Luma luma2 = this.lumaFrom;
        if (this.mixT < 1.0f && this.fromShader != null && luma2 != null) {
            float lumaGroup2 = lumaGroup(luma2, i);
            return (lumaGroup2 < 0.0f || lumaGroup < 0.0f) ? lumaGroup : ((lumaGroup - lumaGroup2) * this.mixT) + lumaGroup2;
        }
        return lumaGroup;
    }

    private float lumaGroup(Luma luma, int i) {
        float f = 0.0f;
        float f2 = 0.0f;
        for (int i2 = 0; i2 < i; i2++) {
            int i3 = i2 * 4;
            this.gsTmp.set(this.gsBox[i3], this.gsBox[i3 + 1], this.gsBox[i3 + 2], this.gsBox[i3 + 3]);
            float lumaRect = lumaRect(luma, this.gsTmp);
            if (lumaRect >= 0.0f) {
                float width = this.gsTmp.width() * this.gsTmp.height();
                f2 += lumaRect * width;
                f += width;
            }
        }
        if (f > 0.0f) {
            return f2 / f;
        }
        return -1.0f;
    }

    static float adaptGain(float f) {
        if (f <= LUMA_KNEE) {
            return 1.0f;
        }
        return (((1.0f - ((float) Math.exp((-(f - LUMA_KNEE)) / 0.20000002f))) * 0.20000002f) + LUMA_KNEE) / f;
    }

    private float luminance(RectF rectF, RectF rectF2) {
        Luma luma = this.luma;
        if (luma == null || !this.real) {
            return -1.0f;
        }
        float lumaOf = lumaOf(luma, rectF, rectF2);
        Luma luma2 = this.lumaFrom;
        if (this.mixT < 1.0f && this.fromShader != null && luma2 != null) {
            float lumaOf2 = lumaOf(luma2, rectF, rectF2);
            return (lumaOf2 < 0.0f || lumaOf < 0.0f) ? lumaOf : ((lumaOf - lumaOf2) * this.mixT) + lumaOf2;
        }
        return lumaOf;
    }

    private float lumaOf(Luma luma, RectF rectF, RectF rectF2) {
        float lumaRect = lumaRect(luma, rectF);
        if (rectF2 != null) {
            float lumaRect2 = lumaRect(luma, rectF2);
            if (lumaRect < 0.0f) {
                return lumaRect2;
            }
            if (lumaRect2 >= 0.0f) {
                float width = rectF.width() * rectF.height();
                float width2 = rectF2.width() * rectF2.height();
                return width + width2 > 0.0f ? ((lumaRect * width) + (lumaRect2 * width2)) / (width + width2) : lumaRect;
            }
            return lumaRect;
        }
        return lumaRect;
    }

    private float lumaRect(Luma luma, RectF rectF) {
        float f = this.viewX - this.backdropOnScreen.left;
        float f2 = this.viewY - this.backdropOnScreen.top;
        return luma.mean((rectF.left * this.localScaleX) + this.localTx + f, (rectF.top * this.localScaleY) + this.localTy + f2, f + (rectF.right * this.localScaleX) + this.localTx, f2 + (rectF.bottom * this.localScaleY) + this.localTy);
    }

    static final class Luma {
        static final int CELL = 6;
        final int h;
        final float perPx;
        final float[] sat;
        final int w;

        private Luma(int i, int i2, float f, float[] fArr) {
            this.w = i;
            this.h = i2;
            this.perPx = f;
            this.sat = fArr;
        }

        /* JADX WARN: Can't wrap try/catch for region: R(7:13|(2:15|(3:17|(1:19)|6)(1:20))(1:72)|21|22|23|(2:54|(1:56))(9:27|28|(4:30|(1:32)|33|34)|35|36|(4:38|(3:40|(2:42|43)(2:45|46)|44)|47|48)|49|50|(1:52))|6) */
        /* JADX WARN: Code restructure failed: missing block: B:57:0x0111, code lost:
        
            r1 = th;
         */
        /* JADX WARN: Code restructure failed: missing block: B:58:0x0112, code lost:
        
            r2 = r9;
         */
        /* JADX WARN: Code restructure failed: missing block: B:60:0x00f7, code lost:
        
            dev.flexy.controlcenter.XLog.e("glass luma", r1);
         */
        /* JADX WARN: Code restructure failed: missing block: B:61:0x00fc, code lost:
        
            r1 = null;
         */
        /* JADX WARN: Code restructure failed: missing block: B:62:0x00fd, code lost:
        
            if (r2 != null) goto L52;
         */
        /* JADX WARN: Code restructure failed: missing block: B:63:0x00ff, code lost:
        
            r2.recycle();
         */
        /* JADX WARN: Code restructure failed: missing block: B:65:0x010e, code lost:
        
            r1 = th;
         */
        /* JADX WARN: Code restructure failed: missing block: B:66:0x010f, code lost:
        
            r9 = r2;
         */
        /* JADX WARN: Code restructure failed: missing block: B:67:0x0106, code lost:
        
            if (r9 != null) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:68:0x0108, code lost:
        
            r9.recycle();
         */
        /* JADX WARN: Code restructure failed: missing block: B:69:0x010b, code lost:
        
            throw r1;
         */
        /* JADX WARN: Code restructure failed: missing block: B:70:0x010c, code lost:
        
            r1 = th;
         */
        /* JADX WARN: Removed duplicated region for block: B:68:0x0108  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        static Luma of(Bitmap bitmap, float f) {
            Bitmap bitmap2;
            Luma luma;
            Bitmap bitmap3;
            Bitmap bitmap4 = null;
            if (bitmap != null) {
                try {
                } catch (Throwable th) {
                    th = th;
                }
                if (!bitmap.isRecycled() && f > 0.0f) {
                    if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                        Bitmap copy = bitmap.copy(Bitmap.Config.ARGB_8888, false);
                        if (copy == null) {
                            luma = null;
                            if (copy != null) {
                                copy.recycle();
                            }
                            return luma;
                        }
                        bitmap2 = copy;
                        bitmap3 = copy;
                    } else {
                        bitmap2 = null;
                        bitmap3 = bitmap;
                    }
                    int width = bitmap3.getWidth();
                    int height = bitmap3.getHeight();
                    int i = ((width + CELL) - 1) / CELL;
                    int i2 = ((height + CELL) - 1) / CELL;
                    if (i < 1 || i2 < 1) {
                        luma = null;
                        if (bitmap2 != null) {
                            bitmap2.recycle();
                        }
                    } else {
                        float[] fArr = new float[i * i2];
                        int[] iArr = new int[i * i2];
                        int[] iArr2 = new int[width];
                        for (int i3 = 0; i3 < height; i3++) {
                            bitmap3.getPixels(iArr2, 0, width, 0, i3, width, 1);
                            int i4 = (i3 / CELL) * i;
                            for (int i5 = 0; i5 < width; i5++) {
                                int i6 = iArr2[i5];
                                int i7 = (i5 / CELL) + i4;
                                fArr[i7] = ((i6 & 255) * 0.0722f) + (0.2126f * ((i6 >> Glass.U_MERGE) & 255)) + (0.7152f * ((i6 >> 8) & 255)) + fArr[i7];
                                iArr[i7] = iArr[i7] + 1;
                            }
                        }
                        float[] fArr2 = new float[(i + 1) * (i2 + 1)];
                        for (int i8 = 0; i8 < i2; i8++) {
                            float f2 = 0.0f;
                            for (int i9 = 0; i9 < i; i9++) {
                                int i10 = (i8 * i) + i9;
                                f2 += iArr[i10] > 0 ? fArr[i10] / (iArr[i10] * 255.0f) : 0.0f;
                                fArr2[((i8 + 1) * (i + 1)) + i9 + 1] = fArr2[((i + 1) * i8) + i9 + 1] + f2;
                            }
                        }
                        luma = new Luma(i, i2, f / 6.0f, fArr2);
                        if (bitmap2 != null) {
                            bitmap2.recycle();
                        }
                    }
                    return luma;
                }
            }
            luma = null;
            if (0 != 0) {
                bitmap4.recycle();
            }
            return luma;
        }

        private float at(float f, float f2) {
            float max = Math.max(0.0f, Math.min(this.w, f));
            float max2 = Math.max(0.0f, Math.min(this.h, f2));
            int min = Math.min(this.w - 1, (int) max);
            int min2 = Math.min(this.h - 1, (int) max2);
            float f3 = max - min;
            float f4 = max2 - min2;
            int i = this.w + 1;
            float f5 = this.sat[(min2 * i) + min];
            float f6 = this.sat[(min2 * i) + min + 1];
            float f7 = this.sat[((min2 + 1) * i) + min];
            return (f3 * (this.sat[min + ((min2 + 1) * i) + 1] + ((f5 - f6) - f7)) * f4) + ((f6 - f5) * f3) + f5 + ((f7 - f5) * f4);
        }

        float mean(float f, float f2, float f3, float f4) {
            float max = Math.max(0.0f, Math.min(this.w, Math.min(f, f3) * this.perPx));
            float max2 = Math.max(0.0f, Math.min(this.w, Math.max(f, f3) * this.perPx));
            float max3 = Math.max(0.0f, Math.min(this.h, Math.min(f2, f4) * this.perPx));
            float max4 = Math.max(0.0f, Math.min(this.h, Math.max(f2, f4) * this.perPx));
            if (max2 - max < 0.5f) {
                float f5 = (max2 + max) / 2.0f;
                max = Math.max(0.0f, f5 - 0.25f);
                max2 = Math.min(this.w, f5 + 0.25f);
            }
            if (max4 - max3 < 0.5f) {
                float f6 = (max4 + max3) / 2.0f;
                max3 = Math.max(0.0f, f6 - 0.25f);
                max4 = Math.min(this.h, f6 + 0.25f);
            }
            float f7 = (max2 - max) * (max4 - max3);
            if (f7 <= 1.0E-4f) {
                return -1.0f;
            }
            return Math.max(0.0f, Math.min(1.0f, (((at(max2, max4) - at(max, max4)) - at(max2, max3)) + at(max, max3)) / f7));
        }
    }

    private void uniform(int i, float f) {
        float[] fArr = this.uV;
        int i2 = i * 4;
        if (fArr[i2] != f) {
            fArr[i2] = f;
            this.uShader.setFloatUniform(this.uNames[i], f);
        }
    }

    private void uniform(int i, float f, float f2) {
        float[] fArr = this.uV;
        int i2 = i * 4;
        if (fArr[i2] != f || fArr[i2 + 1] != f2) {
            fArr[i2] = f;
            fArr[i2 + 1] = f2;
            this.uShader.setFloatUniform(this.uNames[i], f, f2);
        }
    }

    private void uniform(int i, float f, float f2, float f3) {
        float[] fArr = this.uV;
        int i2 = i * 4;
        if (fArr[i2] != f || fArr[i2 + 1] != f2 || fArr[i2 + 2] != f3) {
            fArr[i2] = f;
            fArr[i2 + 1] = f2;
            fArr[i2 + 2] = f3;
            this.uShader.setFloatUniform(this.uNames[i], f, f2, f3);
        }
    }

    private void uniform(int i, float f, float f2, float f3, float f4) {
        float[] fArr = this.uV;
        int i2 = i * 4;
        if (fArr[i2] != f || fArr[i2 + 1] != f2 || fArr[i2 + 2] != f3 || fArr[i2 + 3] != f4) {
            fArr[i2] = f;
            fArr[i2 + 1] = f2;
            fArr[i2 + 2] = f3;
            fArr[i2 + 3] = f4;
            this.uShader.setFloatUniform(this.uNames[i], f, f2, f3, f4);
        }
    }

    private void colors(int i, int i2, int i3) {
        Slot slot = this.cur;
        if (!slot.colorsSet || slot.tint != i) {
            slot.shader.setColorUniform("tint", i);
        }
        if (!slot.colorsSet || slot.surface != i2) {
            slot.shader.setColorUniform("surface", i2);
        }
        if (!slot.colorsSet || slot.underColor != i3) {
            slot.shader.setColorUniform("underColor", i3);
        }
        slot.tint = i;
        slot.surface = i2;
        slot.underColor = i3;
        slot.colorsSet = true;
    }

    void drawSliderFill(Canvas canvas, RectF rectF, float f, Paint paint) {
        float min = Math.min(rectF.width(), rectF.height()) * 0.5f;
        this.capsule.rewind();
        this.capsule.addRoundRect(rectF, min, min, Path.Direction.CW);
        this.level.rewind();
        this.level.addRect(rectF.left - 1.0f, rectF.bottom - (Math.max(0.0f, Math.min(1.0f, f)) * rectF.height()), rectF.right + 1.0f, rectF.bottom + 1.0f, Path.Direction.CW);
        this.level.op(this.capsule, Path.Op.INTERSECT);
        canvas.drawPath(this.level, paint);
    }

    static Bitmap prepareBackdrop(Bitmap bitmap, int i, float f) {
        if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
            bitmap = bitmap.copy(Bitmap.Config.ARGB_8888, false);
        }
        int max = Math.max(1, bitmap.getWidth() / i);
        int max2 = Math.max(1, bitmap.getHeight() / i);
        Bitmap bitmap2 = bitmap;
        while (bitmap2.getWidth() > max * 2 && bitmap2.getHeight() > max2 * 2) {
            bitmap2 = Bitmap.createScaledBitmap(bitmap2, bitmap2.getWidth() / 2, bitmap2.getHeight() / 2, true);
        }
        Bitmap createScaledBitmap = Bitmap.createScaledBitmap(bitmap2, max, max2, true);
        if (createScaledBitmap == bitmap) {
            createScaledBitmap = bitmap.copy(Bitmap.Config.ARGB_8888, true);
        }
        if (createScaledBitmap.getConfig() != Bitmap.Config.ARGB_8888 || !createScaledBitmap.isMutable()) {
            createScaledBitmap = createScaledBitmap.copy(Bitmap.Config.ARGB_8888, true);
        }
        float f2 = f / i;
        int max3 = Math.max(1, Math.round(((float) (Math.sqrt(1.0d + ((4.0d * f2) * f2)) - 1.0d)) / 2.0f));
        int[] iArr = new int[max * max2];
        createScaledBitmap.getPixels(iArr, 0, max, 0, 0, max, max2);
        int[] iArr2 = new int[Math.max(max, max2)];
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 < 3) {
                for (int i4 = 0; i4 < max2; i4++) {
                    box(iArr, i4 * max, 1, max, max3, iArr2);
                }
                for (int i5 = 0; i5 < max; i5++) {
                    box(iArr, i5, max, max2, max3, iArr2);
                }
                i2 = i3 + 1;
            } else {
                createScaledBitmap.setPixels(iArr, 0, max, 0, 0, max, max2);
                return createScaledBitmap;
            }
        }
    }

    private static void box(int[] iArr, int i, int i2, int i3, int i4, int[] iArr2) {
        int i5 = (i4 * 2) + 1;
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        for (int i9 = -i4; i9 <= i4; i9++) {
            int i10 = iArr[(Math.max(0, Math.min(i3 - 1, i9)) * i2) + i];
            i8 += (i10 >> U_MERGE) & 255;
            i7 += (i10 >> 8) & 255;
            i6 += i10 & 255;
        }
        for (int i11 = 0; i11 < i3; i11++) {
            iArr2[i11] = (-16777216) | ((i8 / i5) << U_MERGE) | ((i7 / i5) << 8) | (i6 / i5);
            int i12 = iArr[(Math.min(i3 - 1, i11 + i4 + 1) * i2) + i];
            int i13 = iArr[(Math.max(0, i11 - i4) * i2) + i];
            i8 += ((i12 >> U_MERGE) & 255) - ((i13 >> U_MERGE) & 255);
            i7 += ((i12 >> 8) & 255) - ((i13 >> 8) & 255);
            i6 += (i12 & 255) - (i13 & 255);
        }
        for (int i14 = 0; i14 < i3; i14++) {
            iArr[(i14 * i2) + i] = iArr2[i14];
        }
    }

    static final class Spring {
        float damping;
        float stiffness;
        float target;
        final float threshold;
        float value;
        float velocity;

        Spring(float f, float f2, float f3) {
            this.damping = f;
            this.stiffness = f2;
            this.threshold = f3;
        }

        void snap(float f) {
            this.value = f;
            this.target = f;
            this.velocity = 0.0f;
        }

        void animateTo(float f, float f2, float f3) {
            this.target = f;
            this.stiffness = Style.stiffness(f2);
            this.damping = f3;
        }

        boolean settled() {
            return this.value == this.target && this.velocity == 0.0f;
        }

        boolean step(float f) {
            if (this.value == this.target && this.velocity == 0.0f) {
                return false;
            }
            float sqrt = ((float) Math.sqrt(this.stiffness)) * 2.0f * this.damping;
            int max = Math.max(1, (int) Math.ceil(Math.min(f, 0.06666667f) * 480.0f));
            float min = Math.min(f, 0.06666667f) / max;
            for (int i = 0; i < max; i++) {
                this.velocity += (((-this.stiffness) * (this.value - this.target)) - (this.velocity * sqrt)) * min;
                this.value += this.velocity * min;
            }
            if (Math.abs(this.value - this.target) >= this.threshold || Math.abs(this.velocity) >= this.threshold * 10.0f) {
                return true;
            }
            this.value = this.target;
            this.velocity = 0.0f;
            return false;
        }
    }

    static final class Press {
        static final float PRESS_GROW = 5.0f;
        private long lastNanos;
        float squeezeT;
        private float startX;
        private float startY;
        final Spring progress = new Spring(0.5f, 300.0f, 0.001f);
        float squeezeTo = 1.0f;
        final Spring dx = new Spring(0.5f, 300.0f, 0.5f);
        final Spring dy = new Spring(0.5f, 300.0f, 0.5f);

        Press() {
        }

        void down(float f, float f2) {
            this.startX = f;
            this.startY = f2;
            this.dx.snap(0.0f);
            this.dy.snap(0.0f);
            this.progress.target = 1.0f;
        }

        void move(float f, float f2) {
            this.dx.snap(f - this.startX);
            this.dy.snap(f2 - this.startY);
        }

        void up() {
            this.progress.target = 0.0f;
            this.dx.target = 0.0f;
            this.dy.target = 0.0f;
        }

        float highlightX() {
            return this.startX + this.dx.value;
        }

        float highlightY() {
            return this.startY + this.dy.value;
        }

        boolean step(long j) {
            float f = this.lastNanos == 0 ? 0.008333334f : (j - this.lastNanos) / 1.0E9f;
            this.lastNanos = j;
            boolean step = this.dy.step(f) | this.progress.step(f) | this.dx.step(f);
            if (!step) {
                this.lastNanos = 0L;
            }
            return step;
        }

        void apply(RectF rectF, RectF rectF2, float f, float[] fArr) {
            float width = rectF.width();
            float height = rectF.height();
            float f2 = (this.progress.value * ((PRESS_GROW * f) / height)) + 1.0f;
            if (this.squeezeT != 0.0f) {
                f2 += (this.squeezeTo - f2) * this.squeezeT;
            }
            float min = Math.min(width, height);
            float f3 = this.dx.value;
            float f4 = this.dy.value;
            float tanh = ((float) Math.tanh((0.05f * f3) / min)) * min;
            float tanh2 = min * ((float) Math.tanh((0.05f * f4) / min));
            float f5 = (4.0f * f) / height;
            double atan2 = Math.atan2(f4, f3);
            float max = Math.max(width, height);
            float abs = (Math.abs((f3 * ((float) Math.cos(atan2))) / max) * f5 * Math.min(width / height, 1.0f)) + f2;
            float abs2 = f2 + (Math.abs((f4 * ((float) Math.sin(atan2))) / max) * f5 * Math.min(height / width, 1.0f));
            float centerX = rectF.centerX() + tanh;
            float centerY = rectF.centerY() + tanh2;
            rectF2.set(centerX - ((width * abs) / 2.0f), centerY - ((height * abs2) / 2.0f), ((width * abs) / 2.0f) + centerX, ((height * abs2) / 2.0f) + centerY);
            if (fArr != null) {
                fArr[0] = abs;
                fArr[1] = abs2;
                fArr[2] = tanh;
                fArr[3] = tanh2;
            }
        }
    }

    static final class Squish {
        final Spring scaleX = new Spring(0.6f, 250.0f, 0.001f);
        final Spring scaleY = new Spring(0.7f, 250.0f, 0.001f);
        final Spring velocity = new Spring(0.5f, 300.0f, 0.01f);

        Squish() {
            this.scaleX.snap(1.0f);
            this.scaleY.snap(1.0f);
        }

        void press(float f) {
            this.scaleX.target = f;
            this.scaleY.target = f;
        }

        void release() {
            this.scaleX.target = 1.0f;
            this.scaleY.target = 1.0f;
            this.velocity.target = 0.0f;
        }

        boolean step(float f) {
            return this.scaleX.step(f) | this.scaleY.step(f) | this.velocity.step(f);
        }

        void apply(RectF rectF, RectF rectF2) {
            float f = this.velocity.value / 10.0f;
            float max = this.scaleX.value / (1.0f - Math.max(-0.2f, Math.min(0.2f, 0.75f * f)));
            float max2 = (1.0f - Math.max(-0.2f, Math.min(0.2f, f * 0.25f))) * this.scaleY.value;
            float centerX = rectF.centerX();
            float centerY = rectF.centerY();
            float width = (max * rectF.width()) / 2.0f;
            float height = (max2 * rectF.height()) / 2.0f;
            rectF2.set(centerX - width, centerY - height, width + centerX, height + centerY);
        }
    }

    static float rubberBand(float f, float f2) {
        float abs = (1.0f - (1.0f / (((Math.abs(f) * LUMA_CEIL) / f2) + 1.0f))) * f2;
        return f < 0.0f ? -abs : abs;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static float mix(float f, float f2, float f3) {
        return ((f2 - f) * f3) + f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int mixColor(int i, int i2, float f) {
        int i3 = (i >>> 24) & 255;
        int i4 = (i >> U_MERGE) & 255;
        int i5 = (i >> 8) & 255;
        int i6 = i & 255;
        int i7 = (i2 >>> 24) & 255;
        int i8 = (i2 >> U_MERGE) & 255;
        int i9 = (i2 >> 8) & 255;
        int i10 = i2 & 255;
        if (i3 == 0) {
            i6 = i10;
            i5 = i9;
            i4 = i8;
        }
        if (i7 == 0) {
            i10 = i6;
            i9 = i5;
            i8 = i4;
        }
        return Math.round(mix(i6, i10, f)) | (Math.round(mix(i5, i9, f)) << 8) | (Math.round(mix(i4, i8, f)) << U_MERGE) | (Math.round(mix(i3, i7, f)) << 24);
    }
}
