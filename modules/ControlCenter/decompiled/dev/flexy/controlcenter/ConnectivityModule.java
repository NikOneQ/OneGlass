package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import dev.flexy.controlcenter.Controls;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Module;
import dev.flexy.controlcenter.Modules;

/* loaded from: classes.dex */
class ConnectivityModule extends Module {
    static final float BARS_PER_BOX = 0.7f;
    private static final float BAR_ASPECT = 1.568f;
    private static final float BAR_DIM = 0.3f;
    private static final float BAR_PITCH = 0.2735f;
    private static final float BAR_R = 0.284f;
    private static final float BAR_W = 0.1793f;
    private static final float GLYPH_SHARE = 0.46f;
    private static final float MINI_DX = 15.4f;
    static final int OFF = 687865855;
    static final int ON_BLUE = -15563523;
    static final int ON_GREEN = -12729249;
    static final float REF = 155.0f;
    private static final float SQUEEZE = 0.96f;
    private static final float SQUEEZE_AFTER = 0.2f;
    private static final float SQUEEZE_RESPONSE = 0.2f;
    private static final float TILE_COMPACT = 106.0f;
    private static final float TOUCH = 35.0f;
    private final float[] fitMax;
    private final float[] fitSize;
    private final String[] fitTitle;
    private float holdT;
    private int laidMode;
    private final RectF row;
    private final Glass.Spring squeeze;
    static final String[] LIST = {"airplane", "share", "wifi", "cellular", "bluetooth", "hotspot", "vpn", "nfc"};
    private static final String[] IDS = {"airplane", "share", "wifi", "cellular", "bluetooth", "hotspot", "vpn"};
    private static final float C1 = 42.33f;
    static final float BIG = 56.0f;
    private static final float C2 = 112.67f;
    static final float MINI = 25.2f;
    private static final float[][] AT = {new float[]{C1, C1, BIG}, new float[]{C2, C1, BIG}, new float[]{C1, C2, BIG}, new float[]{97.27f, 97.27f, MINI}, new float[]{128.06999f, 97.27f, MINI}, new float[]{97.27f, 128.06999f, MINI}, new float[]{128.06999f, 128.06999f, MINI}};
    private static final int SQUARE = 0;
    private static final int WIDE = 1;
    private static final int LIST_MODE = 2;
    private static final int[][] TILES_PORTRAIT = {new int[]{SQUARE, SQUARE, 4, WIDE}, new int[]{LIST_MODE, WIDE, LIST_MODE, LIST_MODE}, new int[]{SQUARE, WIDE, LIST_MODE, LIST_MODE}, new int[]{SQUARE, 3, LIST_MODE, LIST_MODE}, new int[]{LIST_MODE, 3, LIST_MODE, LIST_MODE}, new int[]{SQUARE, 5, 4, WIDE}, new int[]{SQUARE, 6, 4, WIDE}, new int[]{SQUARE, 7, 4, WIDE}};
    private static final int[][] TILES_LANDSCAPE = {new int[]{4, SQUARE, 4, WIDE}, new int[]{LIST_MODE, SQUARE, LIST_MODE, LIST_MODE}, new int[]{SQUARE, SQUARE, LIST_MODE, LIST_MODE}, new int[]{SQUARE, LIST_MODE, LIST_MODE, LIST_MODE}, new int[]{LIST_MODE, LIST_MODE, LIST_MODE, LIST_MODE}, new int[]{4, WIDE, 4, WIDE}, new int[]{4, LIST_MODE, 4, WIDE}, new int[]{4, 3, 4, WIDE}};
    private static final int[][] TILES_SQUARE = {new int[]{SQUARE, SQUARE}, new int[]{WIDE, WIDE}, new int[]{SQUARE, WIDE}, new int[]{SQUARE, LIST_MODE}, new int[]{WIDE, LIST_MODE}, new int[]{WIDE, SQUARE}, new int[]{SQUARE, 3}, new int[]{WIDE, 3}};
    private static final float[] BAR_H = {0.393f, 0.566f, 0.773f, 1.0f};
    private static final RectF BAR = new RectF();

    ConnectivityModule(Modules.Info info) {
        super(info);
        this.squeeze = new Glass.Spring(1.0f, Style.stiffness(BAR_DIM), 5.0E-4f);
        this.row = new RectF();
        this.fitTitle = new String[LIST.length];
        this.fitMax = new float[LIST.length];
        this.fitSize = new float[LIST.length];
        this.laidMode = -1;
        this.squeeze.snap(0.0f);
        this.press.squeezeTo = SQUEEZE;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean step(float f, long j) {
        boolean step = super.step(f, j);
        try {
            return step | stepSqueeze(f);
        } catch (Throwable th) {
            this.squeeze.snap(0.0f);
            this.press.squeezeT = 0.0f;
            return step;
        }
    }

    private boolean stepSqueeze(float f) {
        boolean z;
        if (this.hidden || list()) {
            this.holdT = 0.0f;
            this.squeeze.snap(0.0f);
            this.press.squeezeT = 0.0f;
            return false;
        }
        boolean z2 = this.press.progress.target >= 1.0f ? WIDE : SQUARE;
        boolean z3 = z2;
        for (int i = SQUARE; !z3 && i < this.parts.size(); i += WIDE) {
            z3 = this.parts.get(i).down;
        }
        float max = Math.max(0.0f, Math.min(f, 0.1f));
        if (z3) {
            this.holdT += max;
            if (this.holdT < 0.2f) {
                z = WIDE;
            } else if (this.squeeze.target != 1.0f) {
                this.squeeze.animateTo(1.0f, 0.2f, 1.0f);
                z = SQUARE;
            }
            boolean step = this.squeeze.step(max);
            this.press.squeezeTo = SQUEEZE;
            this.press.squeezeT = this.squeeze.value;
            return !step || z;
        }
        this.holdT = 0.0f;
        if (this.squeeze.target != 0.0f) {
            this.squeeze.animateTo(0.0f, BAR_DIM, 0.8f);
        }
        z = SQUARE;
        boolean step2 = this.squeeze.step(max);
        this.press.squeezeTo = SQUEEZE;
        this.press.squeezeT = this.squeeze.value;
        if (step2) {
        }
    }

    private int mode() {
        return this.h >= 3 ? LIST_MODE : this.w >= 3 ? WIDE : SQUARE;
    }

    boolean list() {
        return mode() == LIST_MODE;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean drawsOwnGlass() {
        return list();
    }

    @Override // dev.flexy.controlcenter.Module
    int glassCount() {
        if (list()) {
            return 8;
        }
        return WIDE;
    }

    @Override // dev.flexy.controlcenter.Module
    void layout(CCView cCView) {
        float f;
        float f2;
        float f3;
        float f4;
        int mode = mode();
        if (mode != this.laidMode) {
            this.parts.clear();
            this.laidMode = mode;
        }
        float pt = cCView.pt();
        switch (mode) {
            case WIDE /* 1 */:
                float height = this.bounds.height() / (REF * pt);
                float f5 = BIG * pt * height;
                float width = this.bounds.width() / 4.0f;
                int i = SQUARE;
                while (i < LIST.length) {
                    circlePart(LIST[i], (((i % 4) + 0.5f) * width) + this.bounds.left, ((i < 4 ? C1 : C2) * pt * height) + this.bounds.top, f5);
                    i += WIDE;
                }
                break;
            case LIST_MODE /* 2 */:
                float u = cCView.u();
                float gap = cCView.gap();
                float f6 = this.bounds.left;
                float f7 = this.bounds.top;
                float width2 = this.bounds.width();
                float height2 = this.bounds.height();
                if (width2 > 1.5f * height2) {
                    float f8 = (width2 - (7.0f * gap)) / 8.0f;
                    float f9 = (height2 - (3.0f * gap)) / 4.0f;
                    int i2 = SQUARE;
                    while (true) {
                        int i3 = i2;
                        if (i3 >= LIST.length) {
                            break;
                        } else {
                            int[] iArr = TILES_LANDSCAPE[i3];
                            float f10 = f6 + (iArr[SQUARE] * (f8 + gap));
                            float f11 = f7 + (iArr[WIDE] * (f9 + gap));
                            rectPart(LIST[i3], f10, f11, (iArr[LIST_MODE] * f8) + f10 + ((iArr[LIST_MODE] - 1) * gap), (iArr[3] * f9) + f11 + ((iArr[3] - 1) * gap));
                            i2 = i3 + WIDE;
                        }
                    }
                } else {
                    float f12 = height2 >= ((8.0f * u) + (7.0f * gap)) - 1.0f ? u : (height2 - (7.0f * gap)) / 8.0f;
                    if (f12 < 44.0f * pt) {
                        float f13 = 8.0f * pt;
                        f = (height2 - (7.0f * f13)) / 8.0f;
                        f2 = f13;
                    } else {
                        f = f12;
                        f2 = gap;
                    }
                    if (f >= 40.0f * pt) {
                        float f14 = (width2 - (3.0f * gap)) / 4.0f;
                        int i4 = SQUARE;
                        while (true) {
                            int i5 = i4;
                            if (i5 >= LIST.length) {
                                break;
                            } else {
                                int[] iArr2 = TILES_PORTRAIT[i5];
                                float f15 = f6 + (iArr2[SQUARE] * (f14 + gap));
                                float f16 = f7 + (iArr2[WIDE] * (f + f2));
                                rectPart(LIST[i5], f15, f16, (iArr2[LIST_MODE] * f14) + f15 + ((iArr2[LIST_MODE] - 1) * gap), (iArr2[3] * f) + f16 + ((iArr2[3] - 1) * f2));
                                i4 = i5 + WIDE;
                            }
                        }
                    } else {
                        float f17 = (width2 - gap) / 2.0f;
                        float min = Math.min(u, Math.max(44.0f * pt, (height2 - (3.0f * gap)) * 0.19f));
                        float f18 = ((height2 - (3.0f * gap)) - (2.0f * min)) / 2.0f;
                        int i6 = SQUARE;
                        while (true) {
                            int i7 = i6;
                            if (i7 >= LIST.length) {
                                break;
                            } else {
                                float f19 = f6 + (r0[SQUARE] * (f17 + gap));
                                switch (TILES_SQUARE[i7][WIDE]) {
                                    case SQUARE /* 0 */:
                                        f4 = min;
                                        f3 = f7;
                                        break;
                                    case WIDE /* 1 */:
                                        f3 = f7 + min + gap;
                                        f4 = f18;
                                        break;
                                    case LIST_MODE /* 2 */:
                                        f3 = f7 + min + f18 + (2.0f * gap);
                                        f4 = f18;
                                        break;
                                    default:
                                        f3 = f7 + min + (2.0f * f18) + (3.0f * gap);
                                        f4 = min;
                                        break;
                                }
                                rectPart(LIST[i7], f19, f3, f19 + f17, f3 + f4);
                                i6 = i7 + WIDE;
                            }
                        }
                    }
                }
            default:
                float min2 = Math.min(this.bounds.width(), this.bounds.height()) / (REF * pt);
                for (int i8 = SQUARE; i8 < IDS.length; i8 += WIDE) {
                    circlePart(IDS[i8], this.bounds.left + (AT[i8][SQUARE] * pt * min2), this.bounds.top + (AT[i8][WIDE] * pt * min2), Math.max(AT[i8][LIST_MODE] * pt * min2, TOUCH * pt * min2));
                }
                break;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    static boolean on(String str) {
        Controls.State state = Controls.now;
        char c = 65535;
        switch (str.hashCode()) {
            case -916596374:
                if (str.equals("cellular")) {
                    c = 3;
                    break;
                }
                break;
            case -677011630:
                if (str.equals("airplane")) {
                    c = SQUARE;
                    break;
                }
                break;
            case 108971:
                if (str.equals("nfc")) {
                    c = 7;
                    break;
                }
                break;
            case 116980:
                if (str.equals("vpn")) {
                    c = 6;
                    break;
                }
                break;
            case 3649301:
                if (str.equals("wifi")) {
                    c = 2;
                    break;
                }
                break;
            case 109400031:
                if (str.equals("share")) {
                    c = WIDE;
                    break;
                }
                break;
            case 1099603663:
                if (str.equals("hotspot")) {
                    c = 5;
                    break;
                }
                break;
            case 1968882350:
                if (str.equals("bluetooth")) {
                    c = 4;
                    break;
                }
                break;
        }
        switch (c) {
            case SQUARE /* 0 */:
                return state.airplane;
            case WIDE /* 1 */:
                try {
                    return FeatureConnectivity.quickShareOn();
                } catch (Throwable th) {
                    Features.failed("connectivity quickShareOn", th);
                    return false;
                }
            case LIST_MODE /* 2 */:
                return state.wifi;
            case 3:
                return (state.data && state.hasSim && !state.airplane) ? true : SQUARE;
            case 4:
                return state.bluetooth;
            case 5:
                return state.hotspot;
            case 6:
                return state.vpn;
            case 7:
                return state.nfc;
            default:
                return false;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue
    java.lang.NullPointerException: Cannot invoke "java.util.List.iterator()" because the return value of "jadx.core.dex.visitors.regions.SwitchOverStringVisitor$SwitchData.getNewCases()" is null
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:109)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:66)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:77)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:82)
     */
    static boolean available(String str) {
        Boolean bool = null;
        try {
            bool = FeatureConnectivity.available(str);
        } catch (Throwable th) {
            Features.failed("connectivity available", th);
        }
        if (bool != null) {
            return bool.booleanValue();
        }
        Controls.State state = Controls.now;
        char c = 65535;
        switch (str.hashCode()) {
            case -916596374:
                if (str.equals("cellular")) {
                    c = SQUARE;
                    break;
                }
                break;
            case 108971:
                if (str.equals("nfc")) {
                    c = WIDE;
                    break;
                }
                break;
        }
        switch (c) {
            case SQUARE /* 0 */:
                return state.hasSim && !state.airplane;
            case WIDE /* 1 */:
                return state.nfcPresent;
            default:
                return true;
        }
    }

    static int onColor(String str) {
        switch (str) {
            case "airplane":
                return -92099;
            case "cellular":
            case "hotspot":
                return ON_GREEN;
            default:
                return ON_BLUE;
        }
    }

    static String glyph(String str) {
        switch (str) {
            case "share":
                return "airdrop";
            case "wifi":
                return Controls.now.wifi ? "wifi" : "wifi.slash";
            case "hotspot":
                return available(str) ? "hotspot" : "hotspot.off";
            default:
                return str;
        }
    }

    static String title(String str) {
        switch (str) {
            case "airplane":
                return Text.AIRPLANE;
            case "share":
                return Text.QUICK_SHARE;
            case "wifi":
                return Text.WIFI;
            case "cellular":
                return Text.MOBILE_DATA;
            case "bluetooth":
                return Text.BLUETOOTH;
            case "hotspot":
                return Text.HOTSPOT;
            case "vpn":
                return Text.VPN;
            case "nfc":
                return Text.NFC;
            default:
                return str;
        }
    }

    static String status(String str) {
        Controls.State state = Controls.now;
        String str2 = null;
        try {
            str2 = FeatureConnectivity.status(str);
        } catch (Throwable th) {
            Features.failed("connectivity status", th);
        }
        if (str2 == null) {
            switch (str) {
                case "wifi":
                    return !state.wifi ? Text.OFF : state.wifiName != null ? state.wifiName : Text.NOT_CONNECTED;
                case "cellular":
                    return !state.hasSim ? Text.NOT_CONNECTED : (state.carrier == null || !state.data) ? Text.onOff(state.data) : state.carrier;
                case "vpn":
                    return state.vpn ? Text.ON : Text.NOT_CONNECTED;
                default:
                    return Text.onOff(on(str));
            }
        }
        return str2;
    }

    @Override // dev.flexy.controlcenter.Module
    boolean partActive(Module.Part part) {
        return on(part.id);
    }

    @Override // dev.flexy.controlcenter.Module
    void drawContent(Canvas canvas, CCView cCView, float f) {
        if (!list()) {
            drawPlatter(canvas, cCView, f);
        } else {
            drawList(canvas, cCView, f);
        }
    }

    private void drawPlatter(Canvas canvas, CCView cCView, float f) {
        float pt = cCView.pt();
        boolean z = mode() == WIDE ? WIDE : SQUARE;
        float min = Math.min(this.bounds.width(), this.bounds.height());
        if (z) {
            min = this.bounds.height();
        }
        float f2 = min / (REF * pt);
        int length = z ? LIST.length : IDS.length;
        for (int i = SQUARE; i < length; i += WIDE) {
            String str = z ? LIST[i] : IDS[i];
            Module.Part part = part(str);
            if (part != null) {
                float scale = part.scale();
                float centerX = part.r.centerX();
                float centerY = part.r.centerY();
                float f3 = (z ? BIG : AT[i][LIST_MODE]) * pt * f2;
                float f4 = (f3 / 2.0f) * scale;
                float max = Math.max(0.0f, part.stateT);
                float f5 = f * (available(str) ? 1.0f : 0.4f);
                cCView.fillCircle(canvas, centerX, centerY, f4, Style.alpha(Style.mix(OFF, onColor(str), max), f5));
                if (part.press.value > 0.001f) {
                    cCView.fillCircle(canvas, centerX, centerY, f4, Style.alpha(452984831, part.press.value * f5));
                }
                drawGlyph(canvas, cCView, str, centerX, centerY, (z ? GLYPH_SHARE * f3 : box(str) * pt * f2) * scale, max, f5);
            }
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static float box(String str) {
        char c = 65535;
        switch (str.hashCode()) {
            case -916596374:
                if (str.equals("cellular")) {
                    c = 3;
                    break;
                }
                break;
            case -677011630:
                if (str.equals("airplane")) {
                    c = 0;
                    break;
                }
                break;
            case 116980:
                if (str.equals("vpn")) {
                    c = 6;
                    break;
                }
                break;
            case 3649301:
                if (str.equals("wifi")) {
                    c = 2;
                    break;
                }
                break;
            case 109400031:
                if (str.equals("share")) {
                    c = 1;
                    break;
                }
                break;
            case 1099603663:
                if (str.equals("hotspot")) {
                    c = 5;
                    break;
                }
                break;
            case 1968882350:
                if (str.equals("bluetooth")) {
                    c = 4;
                    break;
                }
                break;
        }
        switch (c) {
            case SQUARE /* 0 */:
                return 26.5f;
            case WIDE /* 1 */:
                return 26.2f;
            case LIST_MODE /* 2 */:
                return 24.2f;
            case 3:
                return 22.185715f;
            case 4:
                return 14.9f;
            case 5:
            default:
                return 14.5f;
            case 6:
                return 15.2f;
        }
    }

    private static void drawGlyph(Canvas canvas, CCView cCView, String str, float f, float f2, float f3, float f4, float f5) {
        int i = Controls.now.cellLevel;
        if ("wifi".equals(str) || "cellular".equals(str)) {
            boolean equals = "wifi".equals(str);
            float f6 = f3 * BARS_PER_BOX;
            if (f4 < 1.0f) {
                float f7 = 0.8f + (0.2f * (1.0f - f4));
                int alpha = Style.alpha(-1, (1.0f - f4) * f5);
                if (equals) {
                    Glyphs.drawFit(canvas, "wifi.slash", f, f2, f3 * f7, alpha);
                } else {
                    Glyphs.drawInkFit(canvas, "cellular", f, f2, f6 * f7, f6 * f7, alpha);
                }
            }
            if (f4 > 0.0f) {
                float f8 = 0.8f + (0.2f * f4);
                if (equals) {
                    Glyphs.drawFit(canvas, "wifi", f, f2, f3 * f8, Style.alpha(-1, f5 * f4));
                    return;
                } else {
                    drawBars(canvas, cCView, f, f2, f6 * f8, i, f5 * f4);
                    return;
                }
            }
            return;
        }
        Glyphs.drawFit(canvas, glyph(str), f, f2, f3, Style.alpha(-1, f5));
    }

    static void drawBars(Canvas canvas, CCView cCView, float f, float f2, float f3, int i, float f4) {
        int max = Math.max(SQUARE, Math.min(4, i));
        float f5 = f3 / BAR_ASPECT;
        float f6 = f3 * BAR_W;
        float f7 = f - (f3 / 2.0f);
        float f8 = f2 + (f5 / 2.0f);
        int i2 = SQUARE;
        while (true) {
            int i3 = i2;
            if (i3 < 4) {
                float f9 = (i3 * f3 * BAR_PITCH) + f7;
                BAR.set(f9, f8 - (BAR_H[i3] * f5), f9 + f6, f8);
                cCView.fillRoundRect(canvas, BAR, f6 * BAR_R, Style.alpha(-1, (i3 < max ? 1.0f : BAR_DIM) * f4), false);
                i2 = i3 + WIDE;
            } else {
                return;
            }
        }
    }

    static boolean isTile(String str) {
        return "wifi".equals(str) || "share".equals(str) || "cellular".equals(str) || "bluetooth".equals(str);
    }

    static boolean hasChevron(String str) {
        return "wifi".equals(str) || "share".equals(str) || "bluetooth".equals(str);
    }

    private void drawList(Canvas canvas, CCView cCView, float f) {
        float height;
        float centerY;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float pt = cCView.pt();
        int i = SQUARE;
        while (true) {
            int i2 = i;
            if (i2 < LIST.length) {
                String str = LIST[i2];
                Module.Part part = part(str);
                if (part != null) {
                    this.row.set(part.r);
                    float f8 = 1.0f + (0.03f * part.press.value);
                    this.row.inset(((-this.row.width()) * (f8 - 1.0f)) / 2.0f, ((f8 - 1.0f) * (-this.row.height())) / 2.0f);
                    boolean isTile = isTile(str);
                    float min = Math.min(this.row.width(), this.row.height()) / 2.0f;
                    Glass.Look look = CCView.LOOK_MODULE;
                    RectF rectF = this.row;
                    if (isTile) {
                        min = Math.min(29.9f * pt, min);
                    }
                    cCView.glass(canvas, look, rectF, min, isTile, f, null);
                    float max = Math.max(0.0f, part.stateT);
                    float f9 = f * (available(str) ? 1.0f : 0.4f);
                    if (isTile) {
                        boolean z = part.r.height() < TILE_COMPACT * pt ? WIDE : SQUARE;
                        float f10 = (z ? 30.0f : 40.0f) * pt;
                        float f11 = (z ? 13.0f : 15.0f) * pt;
                        height = this.row.left + f11 + (f10 / 2.0f);
                        centerY = f11 + this.row.top + (f10 / 2.0f);
                        f2 = this.row.left + (19.4f * pt);
                        f3 = this.row.bottom - ((z ? 25.0f : 39.4f) * pt);
                        f4 = this.row.bottom - ((z ? 10.0f : 22.0f) * pt);
                        f5 = z ? 14.0f : 14.0f;
                        f6 = z ? 12.0f : 13.0f;
                        f7 = f10;
                    } else {
                        float height2 = part.r.height();
                        boolean z2 = height2 < BIG * pt;
                        float min2 = Math.min(40.0f * pt, height2 - (10.0f * pt));
                        height = this.row.left + (this.row.height() / 2.0f);
                        centerY = this.row.centerY();
                        f2 = (height2 / 2.0f) + this.row.left + (min2 / 2.0f) + (8.75f * pt);
                        f3 = centerY - ((z2 ? 2.0f : 4.0f) * pt);
                        f4 = centerY + ((z2 ? 12.5f : 13.0f) * pt);
                        f5 = z2 ? 14.0f : 14.0f;
                        f6 = z2 ? 12.0f : 13.0f;
                        f7 = min2;
                    }
                    cCView.fillCircle(canvas, height, centerY, f7 / 2.0f, Style.alpha(Style.mix(OFF, onColor(str), max), f9));
                    ConnPageModule.drawGlyph(canvas, cCView, str, height, centerY, f7 / (40.0f * pt), max, f9);
                    float width = (part.r.width() - (f2 - this.row.left)) - (12.0f * pt);
                    int save = canvas.save();
                    try {
                        canvas.clipRect(this.row);
                        int alpha = Style.alpha(-1, f9);
                        int alpha2 = Style.alpha(-1711276033, f9);
                        String title = title(str);
                        cCView.drawText(canvas, title, f2, f3, fitTitle(cCView, i2, title, f5, width), 600, alpha, width, true);
                        boolean z3 = (isTile && hasChevron(str)) ? WIDE : SQUARE;
                        float drawText = cCView.drawText(canvas, status(str), f2, f4, f6, 400, alpha2, z3 ? width - (14.7f * pt) : width, true);
                        if (z3) {
                            Glyphs.chevronUpDown(canvas, drawText + f2 + (11.2f * pt), f4 - (5.0f * pt), pt, alpha2);
                        }
                    } finally {
                        canvas.restoreToCount(save);
                    }
                }
                i = i2 + WIDE;
            } else {
                return;
            }
        }
    }

    private float fitTitle(CCView cCView, int i, String str, float f, float f2) {
        if (str != null) {
            if (str.equals(this.fitTitle[i]) && Math.abs(this.fitMax[i] - f2) < 0.5f && this.fitSize[i] <= f && this.fitSize[i] >= f - 2.0f) {
                return this.fitSize[i];
            }
            float f3 = f;
            while (f3 > f - 2.0f && cCView.text(f3, 600, -1).measureText(str) > f2) {
                f3 -= 0.5f;
            }
            this.fitTitle[i] = str;
            this.fitMax[i] = f2;
            this.fitSize[i] = f3;
            return f3;
        }
        return f;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // dev.flexy.controlcenter.Module
    void onTap(CCView cCView, String str) {
        if (str != null) {
            char c = 65535;
            switch (str.hashCode()) {
                case -916596374:
                    if (str.equals("cellular")) {
                        c = 3;
                        break;
                    }
                    break;
                case -677011630:
                    if (str.equals("airplane")) {
                        c = SQUARE;
                        break;
                    }
                    break;
                case 3649301:
                    if (str.equals("wifi")) {
                        c = WIDE;
                        break;
                    }
                    break;
                case 1968882350:
                    if (str.equals("bluetooth")) {
                        c = 2;
                        break;
                    }
                    break;
            }
            switch (c) {
                case SQUARE /* 0 */:
                    Launch.secured(ConnectivityModule$$Lambda$1.lambdaFactory$(Controls.now.airplane ? SQUARE : true));
                    break;
                case WIDE /* 1 */:
                    Launch.secured(ConnectivityModule$$Lambda$2.lambdaFactory$(Controls.now.wifi ? SQUARE : true));
                    break;
                case LIST_MODE /* 2 */:
                    Launch.secured(ConnectivityModule$$Lambda$3.lambdaFactory$(Controls.now.bluetooth ? SQUARE : true));
                    break;
                case 3:
                    if (available(str)) {
                        Launch.secured(ConnectivityModule$$Lambda$4.lambdaFactory$(Controls.now.data ? SQUARE : true));
                        break;
                    }
                    break;
                default:
                    try {
                        FeatureConnectivity.onTap(cCView, this, str);
                        break;
                    } catch (Throwable th) {
                        Features.failed("connectivity tap", th);
                        break;
                    }
            }
            cCView.invalidate();
        }
    }

    @Override // dev.flexy.controlcenter.Module
    void onLongPress(CCView cCView, String str) {
        try {
            FeatureConnectivity.onLongPress(cCView, this, str);
        } catch (Throwable th) {
            Features.failed("connectivity hold", th);
        }
    }
}
