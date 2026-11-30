package dev.flexy.controlcenter;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Insets;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowInsets;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class NavHost extends FrameLayout {
    private static final PathInterpolator CURVE = new PathInterpolator(0.2f, 0.85f, 0.15f, 1.0f);
    private static final long DURATION = 380;
    private ValueAnimator animator;
    private float downX;
    private float downY;
    private final int edge;
    private boolean edgeDown;
    private Insets insets;
    private boolean moving;
    private final int slop;
    private final List<Page> stack;
    private boolean swiping;
    private float t;
    private final Ui ui;
    private VelocityTracker velocity;

    NavHost(Ui ui) {
        super(ui.context);
        this.stack = new ArrayList();
        this.insets = Insets.NONE;
        this.ui = ui;
        this.slop = ViewConfiguration.get(ui.context).getScaledTouchSlop();
        this.edge = ui.px(24.0f);
        setBackgroundColor(ui.background);
        setOnApplyWindowInsetsListener(NavHost$$Lambda$1.lambdaFactory$(this));
    }

    static /* synthetic */ WindowInsets lambda$new$0(NavHost navHost, View view, WindowInsets windowInsets) {
        navHost.insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout() | WindowInsets.Type.ime());
        Iterator<Page> it = navHost.stack.iterator();
        while (it.hasNext()) {
            it.next().applyInsets(navHost.insets);
        }
        return windowInsets;
    }

    List<Page> pages() {
        return this.stack;
    }

    Page top() {
        if (this.stack.isEmpty()) {
            return null;
        }
        return this.stack.get(this.stack.size() - 1);
    }

    boolean busy() {
        return this.moving || this.swiping;
    }

    void push(Page page, boolean z) {
        if (!this.moving) {
            page.applyInsets(this.insets);
            page.setOnBack(NavHost$$Lambda$2.lambdaFactory$(this));
            this.stack.add(page);
            addView(page, new FrameLayout.LayoutParams(-1, -1));
            if (!z || this.stack.size() < 2) {
                settle(0.0f);
                showOnlyTop();
            } else {
                page.setVisibility(0);
                below().setVisibility(0);
                place(1.0f);
                run(1.0f, 0.0f, DURATION, NavHost$$Lambda$3.lambdaFactory$(this));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public boolean pop() {
        if (this.stack.size() < 2) {
            return false;
        }
        if (this.moving) {
            return true;
        }
        below().setVisibility(0);
        run(this.t, 1.0f, Math.max(120, Math.round(380.0f * (1.0f - this.t))), NavHost$$Lambda$4.lambdaFactory$(this));
        return true;
    }

    private Page below() {
        return this.stack.get(this.stack.size() - 2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeTop() {
        removeView(this.stack.remove(this.stack.size() - 1));
        settle(0.0f);
        showOnlyTop();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showOnlyTop() {
        int i = 0;
        while (i < this.stack.size()) {
            Page page = this.stack.get(i);
            page.setVisibility(i == this.stack.size() + (-1) ? 0 : 4);
            page.setTranslationX(0.0f);
            i++;
        }
        invalidate();
    }

    private void settle(float f) {
        this.t = f;
        this.moving = false;
    }

    private void run(float f, float f2, long j, final Runnable runnable) {
        if (this.animator != null) {
            this.animator.cancel();
        }
        this.moving = true;
        this.animator = ValueAnimator.ofFloat(f, f2);
        this.animator.setDuration(j);
        this.animator.setInterpolator(CURVE);
        this.animator.addUpdateListener(NavHost$$Lambda$5.lambdaFactory$(this));
        this.animator.addListener(new AnimatorListenerAdapter() { // from class: dev.flexy.controlcenter.NavHost.1
            private boolean cancelled;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.cancelled = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                NavHost.this.moving = false;
                NavHost.this.animator = null;
                if (!this.cancelled) {
                    runnable.run();
                }
            }
        });
        this.animator.start();
    }

    static /* synthetic */ void lambda$run$4(NavHost navHost, ValueAnimator valueAnimator) {
        navHost.place(((Float) valueAnimator.getAnimatedValue()).floatValue());
    }

    private void place(float f) {
        this.t = f;
        int width = getWidth();
        Page pVar = top();
        if (pVar != null) {
            pVar.setTranslationX(width * f);
        }
        if (this.stack.size() >= 2) {
            below().setTranslationX(width * (-(1.0f - f)) * 0.3f);
        }
        invalidate();
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View view, long j) {
        if (view == top() && this.stack.size() >= 2 && (this.moving || this.swiping)) {
            canvas.drawColor(Ui.alpha(-16777216, (this.ui.night ? 0.3f : 0.12f) * (1.0f - this.t)));
        }
        return super.drawChild(canvas, view, j);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.stack.size() < 2 || this.moving) {
            return this.moving;
        }
        switch (motionEvent.getActionMasked()) {
            case 0:
                this.edgeDown = motionEvent.getX() <= ((float) this.edge);
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.swiping = false;
                return false;
            case 1:
            default:
                this.edgeDown = false;
                return false;
            case 2:
                if (!this.edgeDown) {
                    return false;
                }
                float x = motionEvent.getX() - this.downX;
                float abs = Math.abs(motionEvent.getY() - this.downY);
                if (x > this.slop && x > 1.5f * abs) {
                    startSwipe(motionEvent);
                    return true;
                }
                if (abs <= this.slop) {
                    return false;
                }
                this.edgeDown = false;
                return false;
        }
    }

    private void startSwipe(MotionEvent motionEvent) {
        this.swiping = true;
        this.downX = motionEvent.getX();
        below().setVisibility(0);
        this.velocity = VelocityTracker.obtain();
        this.velocity.addMovement(motionEvent);
        getParent().requestDisallowInterceptTouchEvent(true);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z = false;
        if (!this.swiping) {
            if (motionEvent.getActionMasked() == 0 && this.stack.size() >= 2 && !this.moving && motionEvent.getX() <= this.edge) {
                this.edgeDown = true;
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                return true;
            }
            if (this.edgeDown && motionEvent.getActionMasked() == 2) {
                float x = motionEvent.getX() - this.downX;
                if (x <= this.slop || x <= Math.abs(motionEvent.getY() - this.downY) * 1.5f) {
                    return true;
                }
                startSwipe(motionEvent);
                return true;
            }
            return this.edgeDown;
        }
        this.velocity.addMovement(motionEvent);
        int max = Math.max(1, getWidth());
        switch (motionEvent.getActionMasked()) {
            case 1:
            case 3:
                this.velocity.computeCurrentVelocity(1000);
                float xVelocity = this.velocity.getXVelocity();
                this.velocity.recycle();
                this.velocity = null;
                this.swiping = false;
                this.edgeDown = false;
                if (motionEvent.getActionMasked() == 1 && (this.t > 0.5f || xVelocity > this.ui.dp(500.0f))) {
                    z = true;
                }
                if (z) {
                    run(this.t, 1.0f, Math.max(120, Math.round((1.0f - this.t) * 380.0f)), NavHost$$Lambda$6.lambdaFactory$(this));
                    break;
                } else {
                    run(this.t, 0.0f, Math.max(120, Math.round(this.t * 380.0f)), NavHost$$Lambda$7.lambdaFactory$(this));
                    break;
                }
            case 2:
                place(Math.max(0.0f, Math.min(1.0f, (motionEvent.getX() - this.downX) / max)));
                break;
        }
        return true;
    }
}
