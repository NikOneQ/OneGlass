package dev.flexy.controlcenter;

import android.app.KeyguardManager;
import android.content.Context;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.FeatureEdit;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Layout;
import dev.flexy.controlcenter.Modules;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class EditMode {
    static final int ADD_DELAY_MS = 70;
    static final float ADD_FROM_BOTTOM = 66.5f;
    static final float ADD_IN_S = 0.07f;
    static final float ADD_OUT_S = 0.06f;
    static final float ADD_PRESSED = 0.55f;
    private static final ArrayList<Anim> ANIMS;
    static final int APPEAR_DELAY_MS = 180;
    private static final Glass.Spring BADGE;
    static final float BADGE_D = 26.3f;
    static final float BADGE_IN_DAMPING = 0.92f;
    static final float BADGE_IN_RESPONSE = 0.2f;
    static final float BADGE_OUT = 3.0f;
    static final int BADGE_OUT_MS = 100;
    static final float BADGE_SHEET_GONE = 0.7f;
    static final float BAR_H = 2.0f;
    static final float BAR_W = 11.4f;
    static final float BOTTOM_ZONE = 64.0f;
    private static final RectF BOX;
    static final int COLUMN_MS = 350;
    private static final Path CUT;
    static final int EDGE_MS = 550;
    private static final Runnable EDGE_RUN;
    private static final Runnable EXIT_RUN;
    private static final int G_ADD = 4;
    private static final int G_BADGE = 2;
    private static final int G_BODY = 1;
    private static final int G_NONE = 0;
    private static final int G_RING = 5;
    private static final int G_TAB = 3;
    private static final Hit HIT;
    static final boolean JIGGLE = false;
    static final float LIFT = 1.05f;
    static final int LIFT_HOLD_MS = 300;
    private static final Runnable LIFT_RUN;
    private static final boolean[] OCC;
    private static final Path PATH;
    private static final float[] PT;
    static final int REMOVE_MS = 200;
    private static final Paint RIM;
    private static final Paint RING;
    static final float RING_BAND = 3.4f;
    private static final RectF RING_BOX;
    static final float RING_HI = 0.3f;
    static final float RING_HI_PLATTER = 0.39f;
    static final float RING_LO = 0.08f;
    private static final Path RING_PATH;
    static final int SETTLE_MS = 110;
    private static final Runnable SETTLE_RUN;
    private static final Paint SHADOW;
    static final boolean SLIDER_TABS = false;
    static final int SLOT = 486539263;
    static final float TAB_IN = 4.0f;
    static final float TAB_LEN = 34.0f;
    static final float TAB_OUT = 6.5f;
    static final int TAB_RIM = -2130706433;
    static final float TARGET_IN = 8.0f;
    private static final RectF TMP;
    private static final RectF TMP2;
    static final float TOP_ZONE = 60.0f;
    static final float TOUCH_R = 22.0f;
    private static float addA;
    private static boolean addDown;
    private static boolean badgeDown;
    private static boolean badgeInBody;
    private static float badgeOutFrom;
    private static float badgeScale;
    private static float density;
    private static float downX;
    private static float downY;
    private static long enteredAt;
    private static float fingerX;
    private static float fingerY;
    private static Module gModule;
    private static Layout.Placement gPlacement;
    private static int gesture;
    private static float grabX;
    private static float grabY;
    private static Layout.Placement landingPl;
    private static long lastStep;
    private static long leftAt;
    private static Module lifted;
    private static Layout.Placement liftedPl;
    private static boolean moved;
    private static float phase;
    private static float shadowPt;
    private static int slop;
    private static float startBottom;
    private static float startRight;
    private static int targetCol;
    private static int targetRow;
    private static int[] tentCol;
    private static List<Layout.Placement> tentList;
    private static int[] tentRow;
    private static CCView view;
    private static int wantCol;
    private static int wantRow;
    private static int zone;
    private static final Glass.Look BADGE_LOOK = Glass.Look.module();
    private static final Glass.Look TAB_LOOK = Glass.Look.module();

    static {
        Runnable runnable;
        Runnable runnable2;
        Runnable runnable3;
        Runnable runnable4;
        BADGE_LOOK.surface = 1191182335;
        BADGE_LOOK.rimAlpha = 0.75f;
        BADGE_LOOK.glowAlpha = 0.1f;
        TAB_LOOK.surface = 1107296255;
        TAB_LOOK.rimAlpha = BADGE_SHEET_GONE;
        TAB_LOOK.ringAlpha = BADGE_IN_RESPONSE;
        BADGE_LOOK.erase = 0.5f;
        BADGE_LOOK.gain = 0.68f;
        TAB_LOOK.erase = 0.5f;
        TAB_LOOK.gain = 0.68f;
        ANIMS = new ArrayList<>();
        slop = 24;
        BADGE = new Glass.Spring(BADGE_IN_DAMPING, Style.stiffness(BADGE_IN_RESPONSE), 0.001f);
        density = BADGE_OUT;
        targetCol = -1;
        targetRow = -1;
        tentCol = new int[G_NONE];
        tentRow = new int[G_NONE];
        wantCol = -1;
        wantRow = -1;
        TMP = new RectF();
        TMP2 = new RectF();
        BOX = new RectF();
        PATH = new Path();
        RIM = new Paint(G_BODY);
        SHADOW = new Paint(G_BODY);
        PT = new float[G_BADGE];
        OCC = new boolean[32];
        HIT = new Hit();
        RIM.setStyle(Paint.Style.STROKE);
        RING = new Paint(G_BODY);
        RING_PATH = new Path();
        RING_BOX = new RectF();
        CUT = new Path();
        RING.setStyle(Paint.Style.STROKE);
        runnable = EditMode$$Lambda$8.instance;
        LIFT_RUN = runnable;
        runnable2 = EditMode$$Lambda$9.instance;
        SETTLE_RUN = runnable2;
        runnable3 = EditMode$$Lambda$10.instance;
        EDGE_RUN = runnable3;
        runnable4 = EditMode$$Lambda$11.instance;
        EXIT_RUN = runnable4;
    }

    private static final class Anim {
        long appearAt;
        boolean follow;
        Module m;
        long removeAt;
        Layout.Placement removing;
        final Glass.Spring dx = new Glass.Spring(0.8f, Style.stiffness(0.35f), 0.25f);
        final Glass.Spring dy = new Glass.Spring(0.8f, Style.stiffness(0.35f), 0.25f);
        final Glass.Spring scale = new Glass.Spring(0.8f, Style.stiffness(EditMode.RING_HI), 8.0E-4f);

        Anim(Module module) {
            this.m = module;
            this.dx.snap(module.editDx);
            this.dy.snap(module.editDy);
            this.scale.snap(module.editScale);
        }
    }

    private EditMode() {
    }

    static boolean enter(CCView cCView) {
        if (cCView == null || cCView.isEditing() || cCView.landscape()) {
            return false;
        }
        if (needsUnlock()) {
            Object obj = Launch.starter;
            if (obj != null) {
                try {
                    obj.getClass().getMethod("postQSRunnableDismissingKeyguard", Runnable.class).invoke(obj, EditMode$$Lambda$1.instance);
                    return true;
                } catch (Throwable th) {
                    XLog.e("edit: unlock", th);
                }
            }
            XLog.i("edit mode: locked, no ActivityStarter to unlock with");
            return false;
        }
        cCView.setEditing(true);
        return true;
    }

    static /* synthetic */ void lambda$enter$0() {
        try {
            CCView current = ControlCenter.current();
            if (current == null || !current.shown() || current.isEditing()) {
                return;
            }
            current.setEditing(true);
        } catch (Throwable th) {
            XLog.e("edit after unlock", th);
        }
    }

    private static boolean needsUnlock() {
        try {
            Object keyguardState = Sys.keyguardState();
            if (keyguardState != null) {
                Object obj = Sys.get(keyguardState, "mShowing");
                Object obj2 = Sys.get(keyguardState, "mCanDismissLockScreen");
                if ((obj instanceof Boolean) && (obj2 instanceof Boolean)) {
                    return (!((Boolean) obj).booleanValue() || ((Boolean) obj2).booleanValue()) ? G_NONE : G_BODY;
                }
            }
            Context context = Controls.context();
            KeyguardManager keyguardManager = context != null ? (KeyguardManager) context.getSystemService(KeyguardManager.class) : null;
            if (keyguardManager != null) {
                return keyguardManager.isKeyguardLocked() && keyguardManager.isDeviceLocked();
            }
            return CCHost.lockScreenUp();
        } catch (Throwable th) {
            XLog.e("edit: keyguard", th);
            return true;
        }
    }

    static void changed(CCView cCView, boolean z) {
        long uptimeMillis = SystemClock.uptimeMillis();
        if (z) {
            BADGE.snap(0.0f);
            BADGE.animateTo(1.0f, BADGE_IN_RESPONSE, BADGE_IN_DAMPING);
            badgeScale = 0.0f;
            enteredAt = uptimeMillis;
            addA = 0.0f;
            EditGallery.forgetScroll();
        } else {
            badgeOutFrom = badgeScale;
            leftAt = uptimeMillis;
        }
        if (z) {
            view = cCView;
            try {
                slop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
                density = cCView.getResources().getDisplayMetrics().density;
            } catch (Throwable th) {
            }
            landingPl = null;
            resetGesture(cCView);
            return;
        }
        try {
            cCView.removeCallbacks(LIFT_RUN);
            cCView.removeCallbacks(EDGE_RUN);
            cCView.removeCallbacks(SETTLE_RUN);
            cCView.removeCallbacks(EXIT_RUN);
            EditSearch.hide();
            EditGallery.dismiss(cCView);
        } catch (Throwable th2) {
            XLog.e("edit: leave (gallery)", th2);
        }
        try {
            if (lifted != null) {
                drop(cCView);
            }
            EditSearch.hide();
            ArrayList arrayList = new ArrayList();
            for (int i = G_NONE; i < ANIMS.size(); i += G_BODY) {
                if (ANIMS.get(i).removing != null) {
                    arrayList.add(ANIMS.get(i).removing);
                }
            }
            ANIMS.clear();
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                removeNow(cCView, (Layout.Placement) it.next(), false);
            }
        } catch (Throwable th3) {
            XLog.e("edit: leave (drop)", th3);
        }
        try {
            try {
                ANIMS.clear();
                landingPl = null;
                resetGesture(cCView);
                Layout layout = cCView.layout();
                boolean z2 = G_NONE;
                for (int pageCount = layout.pageCount() - 1; pageCount >= 0 && layout.pageCount() > G_BODY; pageCount--) {
                    if (layout.page(pageCount).isEmpty()) {
                        layout.removePage(pageCount);
                        z2 = G_BODY;
                    }
                }
                if (z2) {
                    cCView.relayout();
                }
                resetModules(cCView);
                cCView.saveLayout();
                EditTiles.prune(layout);
                if (view == cCView) {
                    view = null;
                }
            } catch (Throwable th4) {
                XLog.e("edit: leave", th4);
                if (view == cCView) {
                    view = null;
                }
            }
        } catch (Throwable th5) {
            if (view == cCView) {
                view = null;
            }
            throw th5;
        }
    }

    private static void resetGesture(CCView cCView) {
        gesture = G_NONE;
        gModule = null;
        gPlacement = null;
        lifted = null;
        liftedPl = null;
        tentList = null;
        targetRow = -1;
        targetCol = -1;
        wantRow = -1;
        wantCol = -1;
        zone = G_NONE;
        badgeDown = false;
        badgeInBody = false;
        addDown = false;
    }

    private static void resetModules(CCView cCView) {
        for (int i = G_NONE; i < cCView.pageCount(); i += G_BODY) {
            List<Module> modules = cCView.modules(i);
            for (int i2 = G_NONE; i2 < modules.size(); i2 += G_BODY) {
                Module module = modules.get(i2);
                module.editDx = 0.0f;
                module.editDy = 0.0f;
                module.editScale = 1.0f;
                module.editAlpha = 1.0f;
            }
        }
    }

    static void frame(CCView cCView) {
        boolean step;
        boolean z;
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis != lastStep) {
            float f = (lastStep == 0 || uptimeMillis - lastStep > 100) ? 0.008333334f : (uptimeMillis - lastStep) / 1000.0f;
            lastStep = uptimeMillis;
            boolean stepBadgesAndAdd = stepBadgesAndAdd(cCView, uptimeMillis, f);
            int size = ANIMS.size() - 1;
            while (size >= 0) {
                Anim anim = ANIMS.get(size);
                Module module = anim.m;
                if (anim.removing != null) {
                    float clamp01 = Style.clamp01((uptimeMillis - anim.removeAt) / 200.0f);
                    module.editScale = 1.0f - ((clamp01 * clamp01) * 0.4f);
                    module.editAlpha = 1.0f - clamp01;
                    if (clamp01 >= 1.0f) {
                        Layout.Placement placement = anim.removing;
                        anim.removing = null;
                        ANIMS.remove(size);
                        cCView.post(EditMode$$Lambda$2.lambdaFactory$(cCView, placement));
                        z = stepBadgesAndAdd;
                    } else {
                        z = true;
                    }
                } else {
                    boolean step2 = anim.scale.step(f);
                    if (anim.appearAt != 0) {
                        if (uptimeMillis < anim.appearAt) {
                            module.editAlpha = 0.0f;
                            module.editScale = 0.6f;
                            z = true;
                        } else {
                            if (anim.scale.target != 1.0f) {
                                anim.scale.animateTo(1.0f, 0.38f, 0.62f);
                            }
                            float clamp012 = Style.clamp01((uptimeMillis - anim.appearAt) / 200.0f);
                            module.editAlpha = clamp012;
                            if (clamp012 < 1.0f) {
                                step2 = true;
                            } else {
                                anim.appearAt = 0L;
                            }
                        }
                    }
                    if (anim.follow) {
                        module.editDx = (fingerX - grabX) - module.bounds.centerX();
                        module.editDy = ((fingerY - grabY) - cCView.pageOffset(module.page)) - module.bounds.centerY();
                        step = true;
                    } else {
                        step = step2 | anim.dx.step(f) | anim.dy.step(f);
                        module.editDx = anim.dx.value;
                        module.editDy = anim.dy.value;
                    }
                    module.editScale = anim.scale.value;
                    if (!step && !anim.follow && anim.appearAt == 0 && anim.dx.value == 0.0f && anim.dy.value == 0.0f && anim.scale.value == 1.0f) {
                        module.editAlpha = 1.0f;
                        ANIMS.remove(size);
                    }
                    z = stepBadgesAndAdd | step;
                }
                size--;
                stepBadgesAndAdd = z;
            }
            if (!stepBadgesAndAdd) {
                lastStep = 0L;
            } else {
                cCView.invalidateSoon();
            }
        }
    }

    static /* synthetic */ void lambda$frame$1(CCView cCView, Layout.Placement placement) {
        try {
            removeNow(cCView, placement, true);
        } catch (Throwable th) {
            XLog.e("edit: remove", th);
        }
    }

    private static boolean stepBadgesAndAdd(CCView cCView, long j, float f) {
        boolean z = false;
        if (cCView.isEditing()) {
            if (BADGE.target != 1.0f) {
                BADGE.animateTo(1.0f, BADGE_IN_RESPONSE, BADGE_IN_DAMPING);
            }
            z = G_NONE | BADGE.step(f);
            badgeScale = Math.max(0.0f, BADGE.value);
            if (j - enteredAt >= 70 && addA < 1.0f) {
                addA = Math.min(1.0f, addA + (f / ADD_IN_S));
            }
            if (addA < 1.0f) {
                return true;
            }
        } else {
            float clamp01 = Style.clamp01((j - leftAt) / 100.0f);
            badgeScale = badgeOutFrom * (1.0f - (clamp01 * clamp01));
            if (clamp01 < 1.0f && badgeOutFrom > 0.0f) {
                z = G_BODY;
            }
            if (addA > 0.0f) {
                addA = Math.max(0.0f, addA - (f / ADD_OUT_S));
                return true;
            }
        }
        return z;
    }

    private static float badgeScaleNow() {
        float f = badgeScale;
        float sheetProgress = EditGallery.sheetProgress();
        if (sheetProgress > 0.0f) {
            float clamp01 = Style.clamp01(sheetProgress / BADGE_SHEET_GONE);
            return f * (1.0f - ((BADGE_OUT - (clamp01 * BAR_H)) * (clamp01 * clamp01)));
        }
        return f;
    }

    private static float ownAlpha(CCView cCView, float f) {
        float editProgress = cCView.editProgress();
        return editProgress < 0.02f ? f : Math.min(1.0f, f / editProgress);
    }

    static void drawUnderlay(Canvas canvas, CCView cCView, int i, float f) {
        boolean z = false;
        frame(cCView);
        if (f > 0.001f) {
            occupancy(cCView.layout(), i);
            int alpha = Style.alpha(SLOT, f);
            float u = cCView.u() / BAR_H;
            for (int i2 = G_NONE; i2 < 8; i2 += G_BODY) {
                for (int i3 = G_NONE; i3 < G_ADD; i3 += G_BODY) {
                    if (!OCC[(i2 * G_ADD) + i3]) {
                        cCView.cellRect(i3, i2, G_BODY, G_BODY, TMP);
                        cCView.fillCircle(canvas, TMP.centerX(), TMP.centerY(), u, alpha);
                    }
                }
            }
            Module module = lifted;
            if (module == null && landingPl != null) {
                module = moduleFor(cCView, i, landingPl);
                z = module == null ? G_NONE : true;
            }
            if (module != null && module.page == i && !module.hidden) {
                float clamp01 = Style.clamp01((module.editScale - 1.0f) / 0.049999952f);
                if (clamp01 <= 0.01f) {
                    if (z) {
                        landingPl = null;
                        return;
                    }
                    return;
                }
                drawShadow(canvas, cCView, module, clamp01 * f);
            }
        }
    }

    private static void occupancy(Layout layout, int i) {
        int i2 = G_NONE;
        Arrays.fill(OCC, false);
        List<Layout.Placement> page = layout.page(i);
        boolean z = (tentList == page && tentCol.length == page.size()) ? G_BODY : G_NONE;
        while (true) {
            int i3 = i2;
            if (i3 < page.size()) {
                Layout.Placement placement = page.get(i3);
                if (placement != liftedPl) {
                    int i4 = z ? tentCol[i3] : placement.col;
                    int i5 = z ? tentRow[i3] : placement.row;
                    for (int i6 = i5; i6 < placement.h + i5 && i6 < 8; i6 += G_BODY) {
                        for (int i7 = i4; i7 < placement.w + i4 && i7 < G_ADD; i7 += G_BODY) {
                            if (i6 >= 0 && i7 >= 0) {
                                OCC[(i6 * G_ADD) + i7] = true;
                            }
                        }
                    }
                }
                i2 = i3 + G_BODY;
            } else {
                return;
            }
        }
    }

    private static void drawShadow(Canvas canvas, CCView cCView, Module module, float f) {
        float pt = cCView.pt();
        if (shadowPt != pt) {
            shadowPt = pt;
            SHADOW.setMaskFilter(new BlurMaskFilter(14.0f * pt, BlurMaskFilter.Blur.NORMAL));
        }
        visual(module, TMP);
        TMP.offset(0.0f, pt * TARGET_IN);
        float radius = module.radius(cCView, TMP);
        SHADOW.setColor(Style.alpha(1493172224, f));
        canvas.drawRoundRect(TMP, radius, radius, SHADOW);
    }

    private static RectF visual(Module module, RectF rectF) {
        float centerX = module.bounds.centerX() + module.editDx;
        float centerY = module.bounds.centerY() + module.editDy;
        float width = (module.bounds.width() * module.editScale) / BAR_H;
        float height = (module.bounds.height() * module.editScale) / BAR_H;
        rectF.set(centerX - width, centerY - height, centerX + width, centerY + height);
        return rectF;
    }

    static void drawOverlay(Canvas canvas, CCView cCView, int i, float f) {
        if (f > 0.001f) {
            List<Module> modules = cCView.modules(i);
            Module module = null;
            int i2 = G_NONE;
            while (i2 < modules.size()) {
                Module module2 = modules.get(i2);
                if (module2 != lifted) {
                    drawDecor(canvas, cCView, module2, f);
                    module2 = module;
                }
                i2 += G_BODY;
                module = module2;
            }
            List<Layout.Placement> page = cCView.layout().page(i);
            int i3 = G_NONE;
            while (true) {
                int i4 = i3;
                if (i4 >= page.size()) {
                    break;
                }
                Layout.Placement placement = page.get(i4);
                if (moduleFor(cCView, i, placement) == null) {
                    cCView.cellRect(placement.col, placement.row, placement.w, placement.h, TMP2);
                    float min = (placement.w < G_BADGE || placement.h < G_BADGE) ? Math.min(TMP2.width(), TMP2.height()) / BAR_H : 29.9f * cCView.pt();
                    cCView.fillRoundRect(canvas, TMP2, min, Style.alpha(352321535, f), placement.w >= G_BADGE && placement.h >= G_BADGE);
                    drawBadge(canvas, cCView, TMP2, min, badgeScaleNow(), ownAlpha(cCView, f), placement == gPlacement && badgeDown);
                }
                i3 = i4 + G_BODY;
            }
            if (module != null) {
                drawDecor(canvas, cCView, module, f);
            }
        }
    }

    private static void drawDecor(Canvas canvas, CCView cCView, Module module, float f) {
        if (!module.hidden) {
            float f2 = module.editAlpha * f * module.panelAlpha;
            if (f2 > 0.001f) {
                RectF rectF = module.shape.isEmpty() ? module.bounds : module.shape;
                float radius = module.radius(cCView, rectF);
                float f3 = module.editScale;
                boolean z = badgeDown && gModule == module;
                float badgeScaleNow = f3 * badgeScaleNow();
                float ownAlpha = ownAlpha(cCView, f) * module.editAlpha * module.panelAlpha;
                float badgeDisc = badgeDisc(cCView, rectF, radius, badgeScaleNow, z);
                if (badgeDisc > 0.5f) {
                    int save = canvas.save();
                    CUT.rewind();
                    CUT.addCircle(PT[G_NONE], PT[G_BODY], badgeDisc / BAR_H, Path.Direction.CW);
                    canvas.clipOutPath(CUT);
                    drawRing(canvas, cCView, rectF, radius, f2, cCView.editPulse());
                    canvas.restoreToCount(save);
                    drawBadge(canvas, cCView, rectF, radius, badgeScaleNow, ownAlpha, z);
                } else {
                    drawRing(canvas, cCView, rectF, radius, f2, cCView.editPulse());
                }
                if (hasTab(module.info)) {
                    drawTab(canvas, cCView, rectF, radius, f3, f2, gesture == G_TAB && gModule == module);
                }
            }
        }
    }

    private static void drawRing(Canvas canvas, CCView cCView, RectF rectF, float f, float f2, float f3) {
        if (f2 > 0.003f) {
            float pt = cCView.pt();
            float clamp01 = Style.clamp01(f3);
            float f4 = (f > ((Math.min(rectF.width(), rectF.height()) / BAR_H) - 0.5f) ? 1 : (f == ((Math.min(rectF.width(), rectF.height()) / BAR_H) - 0.5f) ? 0 : -1)) < 0 ? RING_HI_PLATTER : RING_HI;
            float f5 = RING_BAND * pt;
            ringStroke(canvas, rectF, f, f5 / BAR_H, f5, (((f4 - RING_LO) * clamp01) + RING_LO) * f2);
        }
    }

    private static void ringStroke(Canvas canvas, RectF rectF, float f, float f2, float f3, float f4) {
        RING.setStrokeWidth(f3);
        RING.setColor(Style.alpha(-1, Math.min(1.0f, f4)));
        RING_BOX.set(rectF);
        RING_BOX.inset(-f2, -f2);
        if (f >= (Math.min(rectF.width(), rectF.height()) / BAR_H) - 0.5f) {
            float min = Math.min(RING_BOX.width(), RING_BOX.height()) / BAR_H;
            canvas.drawRoundRect(RING_BOX, min, min, RING);
        } else {
            RING_PATH.rewind();
            ContinuousCorners.path(RING_PATH, RING_BOX, Math.max(0.0f, f + f2));
            canvas.drawPath(RING_PATH, RING);
        }
    }

    private static boolean hasTab(Modules.Info info) {
        return (info == null || info.sizes == null || info.sizes.length < G_BADGE || info.sizes == Modules.SLIDER || "brightness".equals(info.kind) || "volume".equals(info.kind)) ? false : true;
    }

    private static float outlineDist(RectF rectF, float f, float f2, float f3) {
        float max = Math.max(0.0f, Math.min(f, Math.min(rectF.width(), rectF.height()) / BAR_H));
        return (Math.min(Math.max(Math.abs(f2 - rectF.centerX()) - ((rectF.width() / BAR_H) - max), Math.abs(f3 - rectF.centerY()) - ((rectF.height() / BAR_H) - max)), 0.0f) + ((float) Math.hypot(Math.max(r1, 0.0f), Math.max(r2, 0.0f)))) - max;
    }

    private static void badgeCenter(RectF rectF, float f, float f2, float[] fArr) {
        float f3 = (0.29289323f * f) - (0.70710677f * f2);
        fArr[G_NONE] = rectF.left + f3;
        fArr[G_BODY] = f3 + rectF.top;
    }

    private static float badgeDisc(CCView cCView, RectF rectF, float f, float f2, boolean z) {
        float pt = cCView.pt();
        badgeCenter(rectF, f, BADGE_OUT * pt, PT);
        return (z ? 0.9f : 1.0f) * pt * BADGE_D * f2;
    }

    private static void drawBadge(Canvas canvas, CCView cCView, RectF rectF, float f, float f2, float f3, boolean z) {
        float pt = cCView.pt();
        float badgeDisc = badgeDisc(cCView, rectF, f, f2, z);
        if (badgeDisc > 0.5f) {
            BOX.set(PT[G_NONE] - (badgeDisc / BAR_H), PT[G_BODY] - (badgeDisc / BAR_H), PT[G_NONE] + (badgeDisc / BAR_H), PT[G_BODY] + (badgeDisc / BAR_H));
            cCView.glass(canvas, BADGE_LOOK, BOX, badgeDisc / BAR_H, false, f3, null);
            float f4 = ((BAR_W * pt) * f2) / BAR_H;
            float f5 = ((BAR_H * pt) * f2) / BAR_H;
            TMP.set(PT[G_NONE] - f4, PT[G_BODY] - f5, f4 + PT[G_NONE], PT[G_BODY] + f5);
            canvas.drawRoundRect(TMP, f5, f5, cCView.flat(Style.alpha(-1, f3)));
        }
    }

    private static void drawTab(Canvas canvas, CCView cCView, RectF rectF, float f, float f2, float f3, boolean z) {
        float pt = cCView.pt();
        float f4 = (z ? 1.12f : 1.0f) * f2;
        float f5 = rectF.right - f;
        float f6 = rectF.bottom - f;
        float max = Math.max(1.0f, f - ((TAB_IN * pt) * f4));
        float f7 = f + (f4 * TAB_OUT * pt);
        float f8 = (max + f7) / BAR_H;
        float min = Math.min(40.0f, (float) Math.toDegrees((((TAB_LEN * pt) * f2) / BAR_H) / f8));
        float f9 = 45.0f - min;
        float f10 = min * BAR_H;
        float f11 = (f7 - max) / BAR_H;
        PATH.rewind();
        BOX.set(f5 - f7, f6 - f7, f5 + f7, f6 + f7);
        PATH.arcTo(BOX, f9, f10, true);
        double radians = Math.toRadians(f9 + f10);
        float cos = (((float) Math.cos(radians)) * f8) + f5;
        float sin = (((float) Math.sin(radians)) * f8) + f6;
        BOX.set(cos - f11, sin - f11, cos + f11, sin + f11);
        PATH.arcTo(BOX, f9 + f10, 180.0f, false);
        BOX.set(f5 - max, f6 - max, f5 + max, max + f6);
        PATH.arcTo(BOX, f9 + f10, -f10, false);
        double radians2 = Math.toRadians(f9);
        float cos2 = (((float) Math.cos(radians2)) * f8) + f5;
        float sin2 = (f8 * ((float) Math.sin(radians2))) + f6;
        BOX.set(cos2 - f11, sin2 - f11, cos2 + f11, sin2 + f11);
        PATH.arcTo(BOX, 180.0f + f9, 180.0f, false);
        PATH.close();
        int save = canvas.save();
        canvas.clipPath(PATH);
        BOX.set(f5 - f7, f6 - f7, f5 + f7, f6 + f7);
        cCView.glass(canvas, TAB_LOOK, BOX, f7, false, f3, null);
        canvas.restoreToCount(save);
        RIM.setStrokeWidth(Math.max(1.0f, 0.6f * pt));
        RIM.setColor(Style.alpha(TAB_RIM, f3));
        canvas.drawPath(PATH, RIM);
    }

    private static void tabCenter(RectF rectF, float f, float[] fArr) {
        float f2 = 0.29289323f * f;
        fArr[G_NONE] = rectF.right - f2;
        fArr[G_BODY] = rectF.bottom - f2;
    }

    static void drawOverlayTop(Canvas canvas, CCView cCView, float f) {
        frame(cCView);
        float ownAlpha = ownAlpha(cCView, f) * addA * (1.0f - cCView.expandedProgress());
        if (ownAlpha > 0.001f) {
            float pt = cCView.pt();
            addRect(cCView, TMP);
            float centerY = TMP.centerY();
            float f2 = TMP.left + (TARGET_IN * pt);
            float f3 = addDown ? 0.55f : 1.0f;
            cCView.glyph(canvas, "plus.circle.fill", f2, centerY, 16.0f, Style.alpha(-1, ownAlpha * f3));
            cCView.drawText(canvas, FeatureEdit.T.ADD, (TARGET_IN * pt) + f2 + (6.0f * pt), centerY + (5.3f * pt), 15.0f, 600, Style.alpha(-1, ownAlpha * f3), 0.0f, false);
        }
    }

    private static RectF addRect(CCView cCView, RectF rectF) {
        float pt = cCView.pt();
        float measureText = (16.0f * pt) + (6.0f * pt) + cCView.text(15.0f, 600, -1).measureText(FeatureEdit.T.ADD);
        float sx = cCView.sx((cCView.screenWidth() / pt) / BAR_H);
        float gridBottom = cCView.tablet() ? cCView.gridBottom() + (49.0f * pt) : cCView.sy((cCView.screenHeight() / pt) - ADD_FROM_BOTTOM);
        rectF.set(sx - (measureText / BAR_H), gridBottom - (9.0f * pt), (measureText / BAR_H) + sx, gridBottom + (pt * 9.0f));
        return rectF;
    }

    private static final class Hit {
        Module m;
        Layout.Placement p;
        int page;
        int what;

        private Hit() {
        }
    }

    private static Hit hit(CCView cCView, float f, float f2) {
        Hit hit = HIT;
        hit.what = G_NONE;
        hit.m = null;
        hit.p = null;
        float pt = cCView.pt();
        int page = cCView.page();
        hit.page = page;
        float pageY = cCView.toPageY(page, f2);
        float f3 = TOUCH_R * pt;
        float f4 = 15.15f * pt;
        float f5 = (-8.0f) * pt;
        List<Module> modules = cCView.modules(page);
        Layout layout = cCView.layout();
        for (int size = modules.size() - 1; size >= 0; size--) {
            Module module = modules.get(size);
            if (!module.hidden && !removingOf(module)) {
                RectF rectF = module.bounds;
                float radius = module.radius(cCView, rectF);
                float outlineDist = outlineDist(rectF, radius, f, pageY);
                badgeCenter(rectF, radius, BADGE_OUT * pt, PT);
                float dist = dist(f, pageY, PT);
                if (dist <= f4 || (dist <= f3 && outlineDist >= f5)) {
                    hit.what = G_BADGE;
                    hit.m = module;
                    hit.p = placementOf(layout, page, module);
                    return hit;
                }
                if (hasTab(module.info)) {
                    tabCenter(rectF, radius, PT);
                    if (dist(f, pageY, PT) <= f3 && outlineDist >= f5) {
                        hit.what = G_TAB;
                        hit.m = module;
                        hit.p = placementOf(layout, page, module);
                        return hit;
                    }
                } else {
                    continue;
                }
            }
        }
        List<Layout.Placement> page2 = layout.page(page);
        int i = G_NONE;
        while (true) {
            int i2 = i;
            if (i2 < page2.size()) {
                Layout.Placement placement = page2.get(i2);
                if (moduleFor(cCView, page, placement) == null) {
                    cCView.cellRect(placement.col, placement.row, placement.w, placement.h, TMP2);
                    badgeCenter(TMP2, (placement.w < G_BADGE || placement.h < G_BADGE) ? Math.min(TMP2.width(), TMP2.height()) / BAR_H : 29.9f * pt, BADGE_OUT * pt, PT);
                    if (dist(f, pageY, PT) <= f3) {
                        hit.what = G_BADGE;
                        hit.p = placement;
                        return hit;
                    }
                }
                i = i2 + G_BODY;
            } else {
                for (int size2 = modules.size() - 1; size2 >= 0; size2--) {
                    Module module2 = modules.get(size2);
                    if (!module2.hidden && !removingOf(module2) && module2.bounds.contains(f, pageY)) {
                        hit.what = G_BODY;
                        hit.m = module2;
                        hit.p = placementOf(layout, page, module2);
                        return hit;
                    }
                }
                addRect(cCView, TMP);
                TMP.inset((-14.0f) * pt, (-12.0f) * pt);
                if (TMP.contains(f, f2) && EditGallery.sheetProgress() <= 0.0f && cCView.expandedProgress() <= 0.0f) {
                    hit.what = G_ADD;
                    return hit;
                }
                if (cCView.pageColumnAt(f, f2) != cCView.pageCount()) {
                    return hit;
                }
                hit.what = G_RING;
                return hit;
            }
        }
    }

    private static float dist(float f, float f2, float[] fArr) {
        return (float) Math.hypot(f - fArr[G_NONE], f2 - fArr[G_BODY]);
    }

    private static boolean animating(Module module) {
        for (int i = G_NONE; i < ANIMS.size(); i += G_BODY) {
            if (ANIMS.get(i).m == module) {
                return true;
            }
        }
        return false;
    }

    private static boolean removingOf(Module module) {
        for (int i = G_NONE; i < ANIMS.size(); i += G_BODY) {
            Anim anim = ANIMS.get(i);
            if (anim.m == module && anim.removing != null) {
                return true;
            }
        }
        return false;
    }

    static boolean onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        switch (motionEvent.getActionMasked()) {
            case G_NONE /* 0 */:
                resetGesture(cCView);
                Hit hit = hit(cCView, f, f2);
                if (hit.what == 0) {
                    if (cCView.page() > 0 && f2 < cCView.getHeight() - (48.0f * density)) {
                        cCView.disallowShade();
                    }
                    return false;
                }
                gesture = hit.what;
                gModule = hit.m;
                gPlacement = hit.p;
                fingerX = f;
                downX = f;
                fingerY = f2;
                downY = f2;
                moved = false;
                switch (gesture) {
                    case G_BODY /* 1 */:
                        if (gPlacement == null || gModule == null) {
                            gesture = G_NONE;
                            return true;
                        }
                        cCView.postDelayed(LIFT_RUN, 300L);
                        break;
                        break;
                    case G_BADGE /* 2 */:
                        badgeDown = true;
                        if (gModule != null && gPlacement != null && outlineDist(gModule.bounds, gModule.radius(cCView, gModule.bounds), f, cCView.toPageY(hit.page, f2)) < 0.0f) {
                            r0 = G_BODY;
                        }
                        badgeInBody = r0;
                        break;
                    case G_TAB /* 3 */:
                        startRight = gModule.bounds.right;
                        startBottom = gModule.bounds.bottom;
                        break;
                    case G_ADD /* 4 */:
                        addDown = true;
                        break;
                }
                cCView.invalidate();
                return true;
            case G_BODY /* 1 */:
            case G_TAB /* 3 */:
                r0 = motionEvent.getActionMasked() == G_TAB ? G_BODY : false;
                cCView.removeCallbacks(LIFT_RUN);
                cCView.removeCallbacks(EDGE_RUN);
                cCView.removeCallbacks(SETTLE_RUN);
                try {
                    if (lifted != null) {
                        drop(cCView);
                    } else if (!r0 && !moved) {
                        if (gesture == G_BADGE && gPlacement != null) {
                            remove(cCView, gModule, gPlacement);
                        } else if (gesture == G_ADD) {
                            EditGallery.open(cCView);
                        } else if (gesture == G_RING) {
                            newPage(cCView);
                        }
                    }
                    if (gesture == G_TAB && gPlacement != null) {
                        cCView.saveLayout();
                    }
                    return true;
                } finally {
                    resetGesture(cCView);
                    cCView.invalidate();
                }
            case G_BADGE /* 2 */:
                fingerX = f;
                fingerY = f2;
                if (!moved && Math.hypot(f - downX, f2 - downY) > slop) {
                    moved = true;
                    badgeDown = false;
                    addDown = false;
                    if (gesture == G_BADGE && badgeInBody) {
                        gesture = G_BODY;
                    }
                    if (gesture == G_BODY && lifted == null) {
                        cCView.removeCallbacks(LIFT_RUN);
                        lift(cCView, false);
                    }
                }
                if (lifted != null) {
                    dragMove(cCView, f, f2);
                } else if (gesture == G_TAB) {
                    resizeMove(cCView, f, f2);
                }
                cCView.invalidate();
                return true;
            case G_ADD /* 4 */:
            case G_RING /* 5 */:
            default:
                return true;
            case 6:
                float f3 = f - fingerX;
                float f4 = f2 - fingerY;
                downX += f3;
                downY += f4;
                grabX = f3 + grabX;
                grabY += f4;
                fingerX = f;
                fingerY = f2;
                return true;
        }
    }

    static /* synthetic */ void lambda$static$2() {
        try {
            CCView cCView = view;
            if (cCView == null || gesture != G_BODY || lifted != null || moved) {
                return;
            }
            lift(cCView, true);
        } catch (Throwable th) {
            XLog.e("edit: lift", th);
        }
    }

    private static void lift(CCView cCView, boolean z) {
        Module module = gModule;
        Layout.Placement placement = gPlacement;
        if (module != null && placement != null) {
            lifted = module;
            liftedPl = placement;
            landingPl = null;
            Anim anim = anim(module);
            anim.follow = true;
            anim.scale.animateTo(LIFT, 0.25f, 0.8f);
            grabX = downX - (module.bounds.centerX() + module.editDx);
            grabY = downY - (cCView.pageOffset(module.page) + (module.bounds.centerY() + module.editDy));
            targetCol = placement.col;
            targetRow = placement.row;
            tentList = null;
            cCView.haptic(z ? G_NONE : G_ADD);
            cCView.disallowShade();
            cCView.invalidateSoon();
        }
    }

    private static void dragMove(CCView cCView, float f, float f2) {
        int i = G_NONE;
        Module module = lifted;
        if (module != null) {
            float u = cCView.u() + cCView.gap();
            float centerX = module.bounds.left + ((fingerX - grabX) - module.bounds.centerX());
            float pageOffset = (((fingerY - grabY) - cCView.pageOffset(module.page)) - module.bounds.centerY()) + module.bounds.top;
            int round = Math.round((centerX - cCView.gridLeft()) / u);
            int round2 = Math.round((pageOffset - cCView.gridTop()) / u);
            int max = Math.max(G_NONE, Math.min(4 - liftedPl.w, round));
            int max2 = Math.max(G_NONE, Math.min(8 - liftedPl.h, round2));
            if (max != wantCol || max2 != wantRow) {
                wantCol = max;
                wantRow = max2;
                cCView.removeCallbacks(SETTLE_RUN);
                cCView.postDelayed(SETTLE_RUN, 110L);
            }
            float pt = cCView.pt();
            if (f2 < cCView.sy(TOP_ZONE)) {
                i = -1;
            } else if (f2 > cCView.sy((cCView.screenHeight() / pt) - BOTTOM_ZONE)) {
                i = G_BODY;
            } else {
                int pageColumnAt = cCView.pageColumnAt(f, f2);
                if (pageColumnAt >= 0) {
                    i = pageColumnAt + BADGE_OUT_MS;
                }
            }
            if (i != zone) {
                zone = i;
                cCView.removeCallbacks(EDGE_RUN);
                if (i != 0) {
                    cCView.postDelayed(EDGE_RUN, i >= BADGE_OUT_MS ? 350L : 550L);
                }
            }
        }
    }

    static /* synthetic */ void lambda$static$3() {
        try {
            CCView cCView = view;
            if (cCView == null || lifted == null) {
                return;
            }
            retarget(cCView, wantCol, wantRow);
        } catch (Throwable th) {
            XLog.e("edit: target", th);
        }
    }

    private static void retarget(CCView cCView, int i, int i2) {
        boolean z;
        Layout layout = cCView.layout();
        Layout.Placement placement = liftedPl;
        int pageOf = pageOf(layout, placement);
        if (pageOf >= 0) {
            List<Layout.Placement> page = layout.page(pageOf);
            int size = page.size();
            int[] iArr = new int[size];
            int[] iArr2 = new int[size];
            if (!EditGrid.arrange(page, placement, i, i2, iArr, iArr2)) {
                int[] nearestFree = EditGrid.nearestFree(page, placement, placement.w, placement.h, i, i2);
                if (nearestFree == null) {
                    nearestFree = new int[]{placement.col, placement.row};
                }
                i = nearestFree[G_NONE];
                i2 = nearestFree[G_BODY];
                for (int i3 = G_NONE; i3 < size; i3 += G_BODY) {
                    iArr[i3] = page.get(i3).col;
                    iArr2[i3] = page.get(i3).row;
                }
            }
            targetCol = i;
            targetRow = i2;
            tentList = page;
            tentCol = iArr;
            tentRow = iArr2;
            boolean z2 = false;
            int i4 = G_NONE;
            while (i4 < size) {
                Layout.Placement placement2 = page.get(i4);
                if (placement2 == placement) {
                    z = z2;
                } else {
                    Module moduleFor = moduleFor(cCView, pageOf, placement2);
                    if (moduleFor == null) {
                        z = z2;
                    } else {
                        cCView.cellRect(iArr[i4], iArr2[i4], placement2.w, placement2.h, TMP);
                        float f = TMP.left - moduleFor.bounds.left;
                        float f2 = TMP.top - moduleFor.bounds.top;
                        Anim anim = anim(moduleFor);
                        if (anim.dx.target == f && anim.dy.target == f2) {
                            z = z2;
                        } else {
                            anim.dx.animateTo(f, 0.35f, 0.85f);
                            anim.dy.animateTo(f2, 0.35f, 0.85f);
                            z = true;
                        }
                    }
                }
                i4 += G_BODY;
                z2 = z;
            }
            if (z2) {
                cCView.invalidateSoon();
            }
        }
    }

    static /* synthetic */ void lambda$static$4() {
        try {
            CCView cCView = view;
            if (cCView == null || lifted == null) {
                return;
            }
            edgeDwell(cCView);
        } catch (Throwable th) {
            XLog.e("edit: page", th);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:30:0x005d, code lost:
    
        if (r0 != false) goto L28;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void edgeDwell(CCView cCView) {
        int i = -1;
        Layout layout = cCView.layout();
        int pageOf = pageOf(layout, liftedPl);
        if (zone == -1) {
            i = cCView.page() - 1;
        } else if (zone == G_BODY) {
            int page = cCView.page() + G_BODY;
            if (page >= layout.pageCount()) {
                r0 = layout.page(cCView.page()).size() > (pageOf == cCView.page() ? G_BODY : G_NONE) ? G_BODY : false;
            }
            i = page;
        } else if (zone >= BADGE_OUT_MS && zone - 100 >= layout.pageCount()) {
            r0 = G_BODY;
        }
        if (i >= 0 && (r0 || i != pageOf)) {
            movePage(cCView, i, r0);
        }
        if (zone != 0 && lifted != null) {
            cCView.postDelayed(EDGE_RUN, zone >= BADGE_OUT_MS ? 1050L : 800L);
        }
    }

    private static void movePage(CCView cCView, int i, boolean z) {
        Layout layout = cCView.layout();
        Layout.Placement placement = liftedPl;
        int pageOf = pageOf(layout, placement);
        if (pageOf >= 0) {
            if (z) {
                i = layout.addPage();
            } else if (i < 0 || i >= layout.pageCount() || i == pageOf) {
                return;
            }
            int[] firstFree = layout.firstFree(i, placement.w, placement.h);
            if (firstFree == null) {
                if (z) {
                    layout.removePage(i);
                }
                cCView.haptic(17);
                return;
            }
            commit(cCView, EditMode$$Lambda$3.lambdaFactory$(layout, pageOf, placement, firstFree, i));
            cCView.goToPage(i, true);
            wantRow = -1;
            wantCol = -1;
            targetCol = placement.col;
            targetRow = placement.row;
            tentList = null;
        }
    }

    static /* synthetic */ void lambda$movePage$5(Layout layout, int i, Layout.Placement placement, int[] iArr, int i2) {
        layout.pages.get(i).remove(placement);
        placement.col = iArr[G_NONE];
        placement.row = iArr[G_BODY];
        layout.pages.get(i2).add(placement);
    }

    private static void drop(CCView cCView) {
        Module module = lifted;
        Layout.Placement placement = liftedPl;
        if (module == null || placement == null) {
            lifted = null;
            liftedPl = null;
            return;
        }
        Layout layout = cCView.layout();
        int pageOf = pageOf(layout, placement);
        if (wantCol >= 0 && (wantCol != targetCol || wantRow != targetRow || tentList == null)) {
            retarget(cCView, wantCol, wantRow);
        }
        List<Layout.Placement> page = pageOf >= 0 ? layout.page(pageOf) : null;
        boolean z = (page != null && tentList == page && tentCol.length == page.size()) ? true : G_NONE;
        int[] iArr = tentCol;
        int[] iArr2 = tentRow;
        int i = targetCol >= 0 ? targetCol : placement.col;
        int i2 = targetRow >= 0 ? targetRow : placement.row;
        anim(module).follow = false;
        lifted = null;
        liftedPl = null;
        tentList = null;
        commit(cCView, EditMode$$Lambda$4.lambdaFactory$(page, layout, placement, z, iArr, iArr2, i, i2, cCView));
        Module moduleFor = moduleFor(cCView, pageOf(layout, placement), placement);
        if (moduleFor != null) {
            anim(moduleFor).scale.animateTo(1.0f, 0.35f, 0.62f);
            landingPl = placement;
        }
        cCView.saveLayout();
    }

    static /* synthetic */ void lambda$drop$6(List list, Layout layout, Layout.Placement placement, boolean z, int[] iArr, int[] iArr2, int i, int i2, CCView cCView) {
        int[] nearestFree;
        if (list != null) {
            int pageOf = pageOf(layout, placement);
            if (z) {
                int i3 = G_NONE;
                while (true) {
                    int i4 = i3;
                    if (i4 >= list.size()) {
                        break;
                    }
                    Layout.Placement placement2 = (Layout.Placement) list.get(i4);
                    if (placement2 != placement) {
                        int i5 = placement2.col;
                        int i6 = placement2.row;
                        placement2.col = iArr[i4];
                        placement2.row = iArr2[i4];
                        iArr[i4] = i5;
                        iArr2[i4] = i6;
                    }
                    i3 = i4 + G_BODY;
                }
            }
            if (layout.fits(pageOf, i, i2, placement.w, placement.h, placement)) {
                placement.col = i;
                placement.row = i2;
            } else {
                if (z) {
                    int i7 = G_NONE;
                    while (true) {
                        int i8 = i7;
                        if (i8 >= list.size()) {
                            break;
                        }
                        Layout.Placement placement3 = (Layout.Placement) list.get(i8);
                        if (placement3 != placement) {
                            placement3.col = iArr[i8];
                            placement3.row = iArr2[i8];
                        }
                        i7 = i8 + G_BODY;
                    }
                }
                if (!layout.fits(pageOf, placement.col, placement.row, placement.w, placement.h, placement) && (nearestFree = EditGrid.nearestFree(list, placement, placement.w, placement.h, i, i2)) != null) {
                    placement.col = nearestFree[G_NONE];
                    placement.row = nearestFree[G_BODY];
                }
            }
            for (int pageCount = layout.pageCount() - 1; pageCount >= 0 && layout.pageCount() > G_BODY; pageCount--) {
                if (pageCount != cCView.page() && layout.page(pageCount).isEmpty()) {
                    layout.removePage(pageCount);
                    if (pageCount < cCView.page()) {
                        cCView.goToPage(cCView.page() - 1, false);
                    }
                }
            }
        }
    }

    private static void remove(CCView cCView, Module module, Layout.Placement placement) {
        if (module == null) {
            removeNow(cCView, placement, true);
            return;
        }
        Anim anim = anim(module);
        if (anim.removing == null) {
            anim.follow = false;
            anim.removing = placement;
            anim.removeAt = SystemClock.uptimeMillis();
            cCView.invalidateSoon();
        }
    }

    private static void removeNow(CCView cCView, Layout.Placement placement, boolean z) {
        Layout layout = cCView.layout();
        int pageOf = pageOf(layout, placement);
        if (pageOf >= 0) {
            List<Layout.Placement> list = layout.pages.get(pageOf);
            commit(cCView, EditMode$$Lambda$5.lambdaFactory$(list, placement, layout, pageOf));
            if (tentList == list) {
                tentList = null;
                if (lifted != null && wantCol >= 0) {
                    retarget(cCView, wantCol, wantRow);
                }
            }
            if (z) {
                cCView.saveLayout();
            }
        }
    }

    static /* synthetic */ void lambda$removeNow$7(List list, Layout.Placement placement, Layout layout, int i) {
        list.remove(placement);
        if (!list.isEmpty() || layout.pageCount() <= G_BODY) {
            return;
        }
        layout.removePage(i);
    }

    private static void resizeMove(CCView cCView, float f, float f2) {
        Modules.Info info;
        Layout layout;
        int pageOf;
        float abs;
        int i;
        int i2;
        Module module = gModule;
        Layout.Placement placement = gPlacement;
        if (module != null && placement != null && (info = Modules.info(placement.id)) != null && info.sizes != null && info.sizes.length >= G_BADGE && (pageOf = pageOf((layout = cCView.layout()), placement)) >= 0) {
            float u = cCView.u() + cCView.gap();
            cCView.cellRect(placement.col, placement.row, G_BODY, G_BODY, TMP);
            float gap = (((startRight + (f - downX)) - TMP.left) + cCView.gap()) / u;
            float gap2 = (((startBottom + (f2 - downY)) - TMP.top) + cCView.gap()) / u;
            int i3 = placement.w;
            int i4 = placement.h;
            float abs2 = (Math.abs(placement.w - gap) + Math.abs(placement.h - gap2)) - 0.01f;
            int[][] iArr = info.sizes;
            int length = iArr.length;
            int i5 = G_NONE;
            while (i5 < length) {
                int[] iArr2 = iArr[i5];
                if (iArr2[G_NONE] == placement.w && iArr2[G_BODY] == placement.h) {
                    abs = abs2;
                    i = i4;
                    i2 = i3;
                } else if (layout.fits(pageOf, placement.col, placement.row, iArr2[G_NONE], iArr2[G_BODY], placement)) {
                    abs = Math.abs(iArr2[G_NONE] - gap) + Math.abs(iArr2[G_BODY] - gap2);
                    if (abs < abs2) {
                        i2 = iArr2[G_NONE];
                        i = iArr2[G_BODY];
                    } else {
                        abs = abs2;
                        i = i4;
                        i2 = i3;
                    }
                } else {
                    abs = abs2;
                    i = i4;
                    i2 = i3;
                }
                i5 += G_BODY;
                abs2 = abs;
                i4 = i;
                i3 = i2;
            }
            if (i3 != placement.w || i4 != placement.h) {
                float width = module.bounds.width();
                float height = module.bounds.height();
                commit(cCView, EditMode$$Lambda$6.lambdaFactory$(placement, i3, i4));
                Module moduleFor = moduleFor(cCView, pageOf, placement);
                if (moduleFor != null) {
                    gModule = moduleFor;
                    float max = Math.max(0.75f, Math.min(1.25f, (float) Math.sqrt((width * height) / Math.max(1.0f, moduleFor.bounds.width() * moduleFor.bounds.height()))));
                    Anim anim = anim(moduleFor);
                    anim.scale.snap(max);
                    anim.dx.snap((moduleFor.bounds.width() * (max - 1.0f)) / BAR_H);
                    anim.dy.snap(((max - 1.0f) * moduleFor.bounds.height()) / BAR_H);
                    anim.scale.animateTo(1.0f, 0.38f, 0.66f);
                    anim.dx.animateTo(0.0f, 0.38f, 0.66f);
                    anim.dy.animateTo(0.0f, 0.38f, 0.66f);
                }
                cCView.haptic(26);
                cCView.invalidateSoon();
            }
        }
    }

    static /* synthetic */ void lambda$resizeMove$8(Layout.Placement placement, int i, int i2) {
        placement.w = i;
        placement.h = i2;
    }

    private static void newPage(CCView cCView) {
        Layout layout = cCView.layout();
        int pageCount = layout.pageCount() - 1;
        if (pageCount < 0 || !layout.page(pageCount).isEmpty()) {
            pageCount = layout.addPage();
            cCView.relayout();
            cCView.saveLayout();
        }
        cCView.goToPage(pageCount, true);
    }

    static void add(CCView cCView, String str, int i, int i2) {
        try {
            if (Modules.info(str) != null) {
                Layout layout = cCView.layout();
                int max = Math.max(G_NONE, Math.min(layout.pageCount() - 1, cCView.page()));
                int[] firstFree = layout.pageCount() > 0 ? layout.firstFree(max, i, i2) : null;
                boolean z = firstFree == null ? G_BODY : G_NONE;
                Layout.Placement placement = new Layout.Placement(str, G_NONE, G_NONE, i, i2);
                if (z) {
                    if (i > G_ADD || i2 > 8) {
                        return;
                    }
                } else {
                    placement.col = firstFree[G_NONE];
                    placement.row = firstFree[G_BODY];
                }
                int[] iArr = {max};
                commit(cCView, EditMode$$Lambda$7.lambdaFactory$(z ? -1 : max, layout, iArr, placement));
                if (iArr[G_NONE] != cCView.page()) {
                    cCView.goToPage(iArr[G_NONE], true);
                }
                Module moduleFor = moduleFor(cCView, iArr[G_NONE], placement);
                if (moduleFor != null) {
                    Anim anim = anim(moduleFor);
                    anim.scale.snap(0.6f);
                    anim.appearAt = SystemClock.uptimeMillis() + 180;
                    moduleFor.editScale = 0.6f;
                    moduleFor.editAlpha = 0.0f;
                }
                cCView.saveLayout();
                cCView.invalidateSoon();
            }
        } catch (Throwable th) {
            XLog.e("edit: add " + str, th);
        }
    }

    static /* synthetic */ void lambda$add$9(int i, Layout layout, int[] iArr, Layout.Placement placement) {
        if (i < 0) {
            i = layout.addPage();
        }
        iArr[G_NONE] = i;
        layout.pages.get(i).add(placement);
    }

    static void commit(CCView cCView, Runnable runnable) {
        Module moduleFor;
        Layout layout = cCView.layout();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int i = G_NONE;
        while (true) {
            int i2 = i;
            if (i2 >= layout.pageCount()) {
                break;
            }
            for (Layout.Placement placement : layout.page(i2)) {
                Module moduleFor2 = moduleFor(cCView, i2, placement);
                if (moduleFor2 != null) {
                    arrayList.add(placement);
                    arrayList2.add(new float[]{moduleFor2.bounds.left + moduleFor2.editDx, moduleFor2.bounds.top + moduleFor2.editDy + cCView.pageOffset(i2), moduleFor2.editScale, moduleFor2.editAlpha});
                }
            }
            i = i2 + G_BODY;
        }
        Layout.Placement placement2 = liftedPl;
        Module module = lifted;
        runnable.run();
        cCView.relayout();
        if (cCView.landscape()) {
            ANIMS.clear();
            resetModules(cCView);
            cCView.invalidateSoon();
            return;
        }
        for (int size = ANIMS.size() - 1; size >= 0; size--) {
            Anim anim = ANIMS.get(size);
            if (!cCView.modules(anim.m.page).contains(anim.m)) {
                ANIMS.remove(size);
            }
        }
        int i3 = G_NONE;
        while (true) {
            int i4 = i3;
            if (i4 < arrayList.size()) {
                Layout.Placement placement3 = (Layout.Placement) arrayList.get(i4);
                int pageOf = pageOf(layout, placement3);
                if (pageOf >= 0 && (moduleFor = moduleFor(cCView, pageOf, placement3)) != null) {
                    float[] fArr = (float[]) arrayList2.get(i4);
                    float f = fArr[G_NONE] - moduleFor.bounds.left;
                    float pageOffset = (fArr[G_BODY] - cCView.pageOffset(pageOf)) - moduleFor.bounds.top;
                    Anim anim2 = anim(moduleFor);
                    anim2.dx.snap(f);
                    anim2.dy.snap(pageOffset);
                    anim2.scale.snap(fArr[G_BADGE]);
                    moduleFor.editDx = f;
                    moduleFor.editDy = pageOffset;
                    moduleFor.editScale = fArr[G_BADGE];
                    moduleFor.editAlpha = fArr[G_TAB];
                    if (placement3 == placement2 && module != null) {
                        lifted = moduleFor;
                        anim2.follow = true;
                        anim2.scale.animateTo(LIFT, 0.25f, 0.8f);
                    } else {
                        anim2.follow = false;
                        anim2.dx.animateTo(0.0f, 0.38f, 0.8f);
                        anim2.dy.animateTo(0.0f, 0.38f, 0.8f);
                        if (fArr[G_BADGE] != 1.0f) {
                            anim2.scale.animateTo(1.0f, 0.35f, BADGE_SHEET_GONE);
                        }
                    }
                }
                i3 = i4 + G_BODY;
            } else {
                cCView.invalidateSoon();
                return;
            }
        }
    }

    private static Anim anim(Module module) {
        int i = G_NONE;
        while (true) {
            int i2 = i;
            if (i2 < ANIMS.size()) {
                if (ANIMS.get(i2).m == module) {
                    return ANIMS.get(i2);
                }
                i = i2 + G_BODY;
            } else {
                Anim anim = new Anim(module);
                ANIMS.add(anim);
                return anim;
            }
        }
    }

    static Module moduleFor(CCView cCView, int i, Layout.Placement placement) {
        if (i < 0 || placement == null) {
            return null;
        }
        List<Module> modules = cCView.modules(i);
        int i2 = G_NONE;
        while (true) {
            int i3 = i2;
            if (i3 >= modules.size()) {
                return null;
            }
            Module module = modules.get(i3);
            if (module.col != placement.col || module.row != placement.row || !module.id.equals(placement.id)) {
                i2 = i3 + G_BODY;
            } else {
                return module;
            }
        }
    }

    private static Layout.Placement placementOf(Layout layout, int i, Module module) {
        List<Layout.Placement> page = layout.page(i);
        int i2 = G_NONE;
        while (true) {
            int i3 = i2;
            if (i3 < page.size()) {
                Layout.Placement placement = page.get(i3);
                if (module.col != placement.col || module.row != placement.row || !module.id.equals(placement.id)) {
                    i2 = i3 + G_BODY;
                } else {
                    return placement;
                }
            } else {
                return null;
            }
        }
    }

    static int pageOf(Layout layout, Layout.Placement placement) {
        for (int i = G_NONE; i < layout.pageCount(); i += G_BODY) {
            List<Layout.Placement> list = layout.pages.get(i);
            for (int i2 = G_NONE; i2 < list.size(); i2 += G_BODY) {
                if (list.get(i2) == placement) {
                    return i;
                }
            }
        }
        return -1;
    }

    static void emptyTap(CCView cCView, long j) {
        if (cCView != null && j < 500 && cCView.isEditing() && !cCView.hasPanel()) {
            cCView.removeCallbacks(EXIT_RUN);
            cCView.post(EXIT_RUN);
        }
    }

    static /* synthetic */ void lambda$static$10() {
        try {
            CCView cCView = view;
            if (cCView != null && cCView.isEditing() && !cCView.hasPanel() && lifted == null) {
                cCView.setEditing(false);
            }
        } catch (Throwable th) {
            XLog.e("edit: leave on tap", th);
        }
    }
}
