package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.view.View;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;

/**
 * Added by a local patch. With the "screen capture" backdrop each panel draws the blurred capture behind itself, so
 * while One UI slides between the quick settings and the notifications the strip that neither panel covers showed
 * One UI's own (light) quick settings background. This view sits in the same container as the Control Center and the
 * notification center, just below them in z, does not move, and draws the same blurred capture (screen-fixed) with
 * the notification center's dim, only while the panels slide.
 */
final class FixedBackdrop extends View {
    private static WeakReference<FixedBackdrop> self = new WeakReference<>(null);
    private static boolean failed;
    private static boolean noGroupLogged;
    private static boolean sizeLogged;
    private static boolean zLogged;
    private static WeakReference<View> raisedNc = new WeakReference<>(null);
    private static float ncZ;
    private static int lastState = -1;
    private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG);
    private final Matrix matrix = new Matrix();

    private FixedBackdrop(Context context) {
        super(context);
        setWillNotDraw(false);
        setOutlineProvider(null);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    static void update(View view, int state) {
        try {
            NcLayout.onSplit(state);
            boolean on = state == 2 && (!SystemBlur.live() || NcLayout.columnHere(view));
            if (state != lastState) {
                lastState = state;
                XLog.i("fixed backdrop: split state " + state + (on ? ", shown" : ", hidden") + (SystemBlur.live() ? " (system blur is live)" : ""));
            }
            FixedBackdrop fixed = self.get();
            if (!on) {
                if (fixed != null && fixed.getVisibility() != GONE) {
                    fixed.setVisibility(GONE);
                }
                View raised = raisedNc.get();
                if (raised != null) {
                    raised.setTranslationZ(ncZ);
                    raisedNc = new WeakReference<>(null);
                }
                return;
            }
            ViewGroup group = CCHost.container();
            if (group == null) {
                View cc = ControlCenter.current();
                if (cc != null && cc.getParent() instanceof ViewGroup) {
                    group = (ViewGroup) cc.getParent();
                } else if (view != null && view.getParent() instanceof ViewGroup) {
                    group = (ViewGroup) view.getParent();
                }
            }
            if (group == null) {
                if (!noGroupLogged) {
                    noGroupLogged = true;
                    XLog.i("fixed backdrop: no container for the panels");
                }
                return;
            }
            if (fixed == null || fixed.getParent() != group) {
                if (fixed != null && fixed.getParent() instanceof ViewGroup) {
                    ((ViewGroup) fixed.getParent()).removeView(fixed);
                }
                fixed = new FixedBackdrop(group.getContext());
                group.addView(fixed, new ViewGroup.MarginLayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                constrainToParent(fixed);
                self = new WeakReference<>(fixed);
                XLog.i("fixed backdrop: under the panels in " + group.getClass().getName());
            }
            // Above every One UI view of the container (One UI's quick settings frame, at 10.5, turns light while
            // it slides), below the Control Center; the notification center (0 by default) goes just above it.
            float cc = Float.MAX_VALUE;
            float others = 0.0f;
            View nc = null;
            for (int i = 0; i < group.getChildCount(); i++) {
                View child = group.getChildAt(i);
                if (child == fixed) {
                    continue;
                }
                if (child instanceof CCView) {
                    cc = Math.min(cc, child.getZ());
                } else if (child instanceof NotifCenter) {
                    nc = child;
                } else {
                    others = Math.max(others, child.getZ());
                }
            }
            float top = cc == Float.MAX_VALUE ? others + 2.0f : cc;
            float z = others + (top - others) / 3.0f;
            if (nc != null && raisedNc.get() != nc) {
                ncZ = nc.getTranslationZ();
                nc.setTranslationZ(others + (top - others) * 2.0f / 3.0f - (nc.getZ() - nc.getTranslationZ()));
                raisedNc = new WeakReference<>(nc);
            }
            if (!zLogged) {
                zLogged = true;
                StringBuilder sb = new StringBuilder("fixed backdrop: z ").append(z).append(" among");
                for (int i = 0; i < group.getChildCount(); i++) {
                    View child = group.getChildAt(i);
                    String id = "";
                    try {
                        id = child.getId() > 0 ? child.getResources().getResourceEntryName(child.getId()) : "";
                    } catch (Throwable ignored) {
                    }
                    sb.append(' ').append(child.getClass().getSimpleName()).append(id.isEmpty() ? "" : "#" + id)
                        .append('=').append(child.getZ()).append(child.getVisibility() == VISIBLE ? "" : "(hidden)")
                        .append(" a").append(child.getAlpha());
                }
                XLog.i(sb.toString());
            }
            if (fixed.getTranslationZ() != z) {
                fixed.setTranslationZ(z);
            }
            fixed.setVisibility(VISIBLE);
            fixed.invalidate();
        } catch (Throwable th) {
            if (!failed) {
                failed = true;
                XLog.e("fixed backdrop", th);
            }
        }
    }

    /** The container is a ConstraintLayout: MATCH_PARENT alone gives 0x0, so pin all sides to the parent. */
    private static void constrainToParent(View view) {
        ViewGroup.LayoutParams lp = view.getLayoutParams();
        if (lp == null || !lp.getClass().getName().endsWith("ConstraintLayout$LayoutParams")) {
            return;
        }
        int set = 0;
        for (String name : new String[] {"leftToLeft", "topToTop", "rightToRight", "bottomToBottom", "startToStart", "endToEnd"}) {
            try {
                lp.getClass().getField(name).setInt(lp, 0);
                set++;
            } catch (Throwable ignored) {
            }
        }
        if (set > 0) {
            view.setLayoutParams(lp);
        }
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        if (!sizeLogged && w > 0 && h > 0) {
            sizeLogged = true;
            XLog.i("fixed backdrop: " + w + "x" + h);
        }
    }

    private static int fbAlpha = -1;

    @Override
    protected void onVisibilityChanged(View changed, int visibility) {
        super.onVisibilityChanged(changed, visibility);
        fbAlpha = -1;
    }

    protected void onDraw(Canvas canvas) {
        try {
            // Redrawn every frame while shown (only during the slide): the capture often lands mid-slide.
            postInvalidateOnAnimation();
            if (!SystemBlur.live()) {
                // 3.09, screen capture backdrop: the very capture both panels show (Control Center's, which the
                // notification center now uses too) with their 55 % dim, so nothing changes under the slide (the
                // flat 39 % over One UI's own heavier blur flashed light at its start)
                Backdrop.Snapshot shot = Backdrop.current();
                Bitmap b = shot != null ? shot.blurred : null;
                if (b != null && !b.isRecycled()) {
                    canvas.drawBitmap(b, shot.toView(this, matrix), paint);
                    canvas.drawColor(0x8C000000);
                    return;
                }
            }
            if (true) {
                // a flat dim, as between the panels the other way (the blurred capture + 55 % black here made
                // the switch to the quick settings darker than the switch back)
                // the notification column (system blur): between the panels nothing else dims — the screen flashed
                // the only dim while sliding (the Control Center's own is off then: NcLayout.ccDim)
                if (fbAlpha < 0) {
                    try {
                        // 3.09: phone screens (the Fold's cover) 39 %: the notifications and the quick settings over One UI's
                        // blur measure 113-115 there, 45 % made the slide a darker dip (103) with a step at each end;
                        // big screens keep 45 %, the quick settings' band dim the column layout matches
                        float dflt = NcLayout.bigScreen(this) ? 0.45f : 0.39f;
                        fbAlpha = Math.round(255.0f * android.provider.Settings.Global.getFloat(getContext().getContentResolver(), "cc_fb", dflt));
                    } catch (Throwable th) {
                        fbAlpha = 0x73;
                    }
                }
                canvas.drawColor(fbAlpha << 24);
                return;
            }
            Backdrop.Snapshot shot = Backdrop.current();
            Bitmap bitmap = shot != null ? shot.blurred : null;
            if (bitmap == null || bitmap.isRecycled()) {
                canvas.drawColor(0xFF5C5C60);
                return;
            }
            canvas.drawBitmap(bitmap, shot.toView(this, matrix), paint);
            canvas.drawColor(0x8C000000);
        } catch (Throwable th) {
            if (!failed) {
                failed = true;
                XLog.e("fixed backdrop draw", th);
            }
        }
    }
}
