package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
final class ControlCenter {
    private static boolean hosted;
    static boolean legacy;
    private static boolean logged;
    private static boolean noHostLogged;
    private static boolean ready;
    static boolean slideFallback;
    private static final List<WeakReference<CCView>> VIEWS = new ArrayList();
    private static final Rect NOTHING = new Rect();
    private static WeakReference<View> rootRef = new WeakReference<>(null);
    static float expansion = 1.0f;
    static float slide = 0.0f;
    static boolean tracking = true;
    static int splitState = 1;

    private ControlCenter() {
    }

    static View root() {
        return rootRef.get();
    }

    static void install(ViewGroup viewGroup) {
        ViewGroup viewGroup2;
        CCView cCView;
        ViewGroup viewGroup3 = null;
        if (legacy) {
            try {
                viewGroup2 = CCHost.containerOf(viewGroup);
            } catch (Throwable th) {
                XLog.e("host", th);
                viewGroup2 = null;
            }
            if (viewGroup2 == null) {
                if (!noHostLogged) {
                    noHostLogged = true;
                    XLog.i("no NotificationsQuickSettingsContainer above One UI 8.0's quick settings (" + viewGroup.getClass().getName() + "), nothing replaced");
                    return;
                }
                return;
            }
        }
        Context context = viewGroup.getContext();
        Controls.install(context);
        Media.install(context);
        Symbols.install(context);
        if (!ready) {
            ready = true;
            try {
                Backdrop.init(context);
                CCHost.watch(context);
            } catch (Throwable th2) {
                XLog.e("backdrop init", th2);
            }
        }
        rootRef = new WeakReference<>(viewGroup);
        CCView find = find(context);
        if (find == null) {
            CCView cCView2 = new CCView(context);
            VIEWS.add(new WeakReference<>(cCView2));
            cCView = cCView2;
        } else {
            cCView = find;
        }
        try {
            viewGroup3 = CCHost.containerOf(viewGroup);
        } catch (Throwable th3) {
            XLog.e("host", th3);
        }
        boolean z = hosted;
        hosted = viewGroup3 != null;
        if (z && !hosted) {
            CCHost.unhost();
        }
        SystemBlur.refresh();
        if (hosted) {
            for (int childCount = viewGroup3.getChildCount() - 1; childCount >= 0; childCount--) {
                View childAt = viewGroup3.getChildAt(childCount);
                if ((childAt instanceof CCView) && childAt != cCView) {
                    viewGroup3.removeView(childAt);
                }
            }
            CCHost.attach(viewGroup3, cCView);
        } else if (cCView.getParent() != viewGroup) {
            if (cCView.getParent() instanceof ViewGroup) {
                ((ViewGroup) cCView.getParent()).removeView(cCView);
            }
            viewGroup.addView(cCView, new FrameLayout.LayoutParams(-1, -1));
        }
        if (!legacy) {
            viewGroup.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() { // from class: dev.flexy.controlcenter.ControlCenter.1
                @Override // android.view.ViewGroup.OnHierarchyChangeListener
                public void onChildViewAdded(View view, View view2) {
                    try {
                        if (!(view2 instanceof CCView) && ControlCenter.splitState != 3) {
                            view2.setVisibility(8);
                        }
                        if (!ControlCenter.hosted) {
                            int i = 0;
                            while (true) {
                                int i2 = i;
                                if (i2 < ((ViewGroup) view).getChildCount()) {
                                    View childAt2 = ((ViewGroup) view).getChildAt(i2);
                                    if (childAt2 instanceof CCView) {
                                        childAt2.bringToFront();
                                    }
                                    i = i2 + 1;
                                } else {
                                    return;
                                }
                            }
                        }
                    } catch (Throwable th4) {
                        XLog.e("root child", th4);
                    }
                }

                @Override // android.view.ViewGroup.OnHierarchyChangeListener
                public void onChildViewRemoved(View view, View view2) {
                }
            });
        }
        applySplitState(viewGroup);
        if (!hosted) {
            cCView.bringToFront();
        }
        cCView.setExpansion(expansion, slide, tracking);
        onRootVisibility(viewGroup);
        if (!logged) {
            logged = true;
            ViewParent parent = viewGroup.getParent();
            XLog.i("installed " + (hosted ? "full screen in " + viewGroup3.getClass().getName() : "in " + viewGroup.getClass().getName()) + " (root's parent " + (parent != null ? parent.getClass().getName() : "none") + ")");
        }
    }

    private static CCView find(Context context) {
        for (int size = VIEWS.size() - 1; size >= 0; size--) {
            CCView cCView = VIEWS.get(size).get();
            if (cCView == null) {
                VIEWS.remove(size);
            } else if (cCView.getContext() == context) {
                return cCView;
            }
        }
        return null;
    }

    static void onSplitState(View view, int i) {
        int i2 = splitState;
        splitState = i;
        if (i == 0 && (slide != 0.0f || slideFallback)) {
            slide = 0.0f;
            slideFallback = false;
            update();
        }
        if (view instanceof ViewGroup) {
            applySplitState((ViewGroup) view);
        }
        if (view != null) {
            onRootVisibility(view);
        } else if (hosted) {
            CCHost.notifCheck();
        }
        SystemBlur.update(false);
        if (i2 != i) {
            PopNotif.onSplitState(i2, i);
        }
    }

    private static void applySplitState(ViewGroup viewGroup) {
        int i;
        if (!legacy) {
            boolean z = splitState != 3;
            for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                View childAt = viewGroup.getChildAt(i2);
                boolean z2 = childAt instanceof CCView;
                if (z2 == z) {
                    i = 0;
                } else {
                    i = z2 ? 4 : 8;
                }
                if (childAt.getVisibility() != i) {
                    childAt.setVisibility(i);
                }
            }
        }
    }

    static boolean headerHidden(View view) {
        return CCHost.clipped(view);
    }

    static void onRootVisibility(View view) {
        boolean z = (view.getVisibility() != 0 || splitState == 3 || splitState == 1) ? false : true;
        if (hosted) {
            CCHost.setShown(z && expansion > 0.0f);
            CCHost.notifCheck();
            SystemBlur.update(false);
            return;
        }
        Controls.setVisible(z && expansion > 0.0f);
        View header = header(view);
        if (header != null) {
            boolean clipped = CCHost.clipped(header);
            if (z && !clipped) {
                header.setClipBounds(NOTHING);
                header.setImportantForAccessibility(4);
            } else if (!z && clipped) {
                header.setClipBounds(null);
                header.setImportantForAccessibility(0);
            }
        }
    }

    static View header(View view) {
        ViewParent parent = view.getParent();
        if (!(parent instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) parent;
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt.getClass().getName().endsWith(".SecQuickStatusBarHeader")) {
                return childAt;
            }
        }
        return null;
    }

    static void onExpansion(float f, boolean z) {
        View view;
        float f2 = expansion;
        expansion = Math.max(0.0f, Math.min(1.0f, f));
        tracking = z;
        if (expansion <= 0.0f && (slide != 0.0f || slideFallback)) {
            slide = 0.0f;
            slideFallback = false;
        }
        if (f2 <= 0.0f && expansion > 0.0f) {
            PopOver.refresh();
        }
        if (hosted && splitState != 3 && !SystemBlur.live()) {
            if (f2 <= 0.0f) {
                try {
                    if (expansion > 0.0f) {
                        CCHost.requestBackdrop(false, "pull");
                    }
                } catch (Throwable th) {
                    XLog.e("backdrop request", th);
                }
            }
            if (f2 > 0.0f && expansion <= 0.0f) {
                CCHost.forgetLater();
            }
        }
        update();
        ShotGate.onExpansion(expansion);
        if ((f2 > 0.0f) != (expansion > 0.0f) && (view = rootRef.get()) != null) {
            onRootVisibility(view);
        }
        SystemBlur.update(false);
    }

    static void onSlide(float f) {
        onSlide(f, false);
    }

    static void onSlide(float f, boolean z) {
        slideFallback = z;
        slide = Math.max(0.0f, Math.min(1.0f, f));
        update();
        SystemBlur.update(false);
    }

    static boolean hosted() {
        return hosted;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0015  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static void backdropModeChanged(int i, int i2) {
        int size;
        try {
        } catch (Throwable th) {
            XLog.e("backdrop mode", th);
        }
        if (i2 != 2) {
            if (i == 2) {
                Backdrop.forgetScreen("live backdrop");
            }
            for (size = VIEWS.size() - 1; size >= 0; size--) {
                CCView cCView = VIEWS.get(size).get();
                if (cCView == null) {
                    VIEWS.remove(size);
                } else {
                    cCView.backdropModeChanged();
                }
            }
        }
        if (CCHost.shown()) {
            CCHost.requestBackdrop(true, "screen capture mode");
        }
        while (size >= 0) {
        }
    }

    private static void update() {
        for (int size = VIEWS.size() - 1; size >= 0; size--) {
            CCView cCView = VIEWS.get(size).get();
            if (cCView == null) {
                VIEWS.remove(size);
            } else {
                cCView.setExpansion(expansion, slide, tracking);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void refreshAll() {
        for (int size = VIEWS.size() - 1; size >= 0; size--) {
            CCView cCView = VIEWS.get(size).get();
            if (cCView == null) {
                VIEWS.remove(size);
            } else {
                cCView.refresh();
            }
        }
    }

    static void languageChanged() {
        for (int size = VIEWS.size() - 1; size >= 0; size--) {
            CCView cCView = VIEWS.get(size).get();
            if (cCView == null) {
                VIEWS.remove(size);
            } else {
                cCView.languageChanged();
            }
        }
    }

    static CCView current() {
        CCView cCView = null;
        int size = VIEWS.size() - 1;
        while (size >= 0) {
            CCView cCView2 = VIEWS.get(size).get();
            if (cCView2 == null) {
                VIEWS.remove(size);
                cCView2 = cCView;
            } else if (!cCView2.shown()) {
                if (cCView != null || !cCView2.isAttachedToWindow()) {
                    cCView2 = cCView;
                }
            } else {
                return cCView2;
            }
            size--;
            cCView = cCView2;
        }
        return cCView;
    }

    static boolean onBack() {
        CCView current = current();
        return current != null && current.shown() && current.onBack();
    }
}
