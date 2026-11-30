package dev.flexy.uikit;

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

public final class NavHost extends FrameLayout {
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

    public NavHost(Ui ui) {
        super(ui.context);
        this.stack = new ArrayList();
        this.insets = Insets.NONE;
        this.ui = ui;
        this.slop = ViewConfiguration.get(ui.context).getScaledTouchSlop();
        this.edge = ui.px(24.0f);
        setBackgroundColor(ui.background);
        setOnApplyWindowInsetsListener(NavHost$$Lambda$1.lambdaFactory$(this));
    }

    static /* synthetic */ WindowInsets lam$new$0(NavHost navHost, View view, WindowInsets windowInsets) {
        navHost.insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        Iterator<Page> it = navHost.stack.iterator();
        while (it.hasNext()) {
            it.next().applyInsets(navHost.insets);
        }
        return windowInsets;
    }

    private float dir() {
        return getLayoutDirection() == 1 ? -1.0f : 1.0f;
    }

    private boolean atEdge(float f) {
        return dir() > 0.0f ? f <= ((float) this.edge) : f >= ((float) (getWidth() - this.edge));
    }

    public List<Page> pages() {
        return stack;
    }

    public Page top() {
        return stack.isEmpty() ? null : stack.get(stack.size() - 1);
    }

    public boolean busy() {
        return moving || swiping;
    }

    public void push(Page page, boolean animate) {
        if (moving) return;
        page.applyInsets(insets);
        page.setOnBack(() -> pop());
        stack.add(page);
        addView(page, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        if (!animate || stack.size() < 2) {
            settle(0f);
            showOnlyTop();
            return;
        }
        page.setVisibility(View.VISIBLE);
        below().setVisibility(View.VISIBLE);
        place(1f);
        run(1f, 0f, DURATION, () -> showOnlyTop());
    }

    public boolean pop() {
        if (stack.size() < 2) return false;
        if (moving) return true;
        below().setVisibility(View.VISIBLE);
        run(t, 1f, Math.max(120, Math.round(DURATION * (1f - t))), () -> removeTop());
        return true;
    }

    private Page below() {
        return stack.get(stack.size() - 2);
    }

    public void removeTop() {
        Page gone = stack.remove(stack.size() - 1);
        removeView(gone);
        settle(0f);
        showOnlyTop();
    }

    public void showOnlyTop() {
        for (int i = 0; i < stack.size(); i++) {
            Page p = stack.get(i);
            p.setVisibility(i == stack.size() - 1 ? View.VISIBLE : View.INVISIBLE);
            p.setTranslationX(0f);
        }
        invalidate();
    }

    private void settle(float v) {
        t = v;
        moving = false;
    }

    private void run(float from, float to, long ms, Runnable end) {
        if (animator != null) animator.cancel();
        moving = true;
        animator = ValueAnimator.ofFloat(from, to);
        animator.setDuration(ms);
        animator.setInterpolator(CURVE);
        animator.addUpdateListener(a -> place((Float) a.getAnimatedValue()));
        animator.addListener(new AnimatorListenerAdapter() {
            private boolean cancelled;

            @Override
            public void onAnimationCancel(Animator a) {
                cancelled = true;
            }

            @Override
            public void onAnimationEnd(Animator a) {
                moving = false;
                animator = null;
                if (!cancelled) end.run();
            }
        });
        animator.start();
    }

    private void place(float f) {
        this.t = f;
        int width = getWidth();
        Page pVar = top();
        if (pVar != null) {
            pVar.setTranslationX(dir() * f * width);
        }
        if (this.stack.size() >= 2) {
            below().setTranslationX(width * (-dir()) * (1.0f - f) * 0.3f);
        }
        invalidate();
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View child, long drawingTime) {
        if (child == top() && stack.size() >= 2 && (moving || swiping)) {
            // The page below dims under the one coming over it.
            canvas.drawColor(Ui.alpha(0xFF000000, (ui.night ? 0.3f : 0.12f) * (1f - t)));
        }
        return super.drawChild(canvas, child, drawingTime);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.stack.size() < 2 || this.moving) {
            return this.moving;
        }
        switch (motionEvent.getActionMasked()) {
            case GlassButton.GLYPH_NONE /* 0 */:
                this.edgeDown = atEdge(motionEvent.getX());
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
                float x = (motionEvent.getX() - this.downX) * dir();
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

    private void startSwipe(MotionEvent e) {
        swiping = true;
        downX = e.getX();
        below().setVisibility(View.VISIBLE);
        velocity = VelocityTracker.obtain();
        velocity.addMovement(e);
        getParent().requestDisallowInterceptTouchEvent(true);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z = false;
        if (!this.swiping) {
            if (motionEvent.getActionMasked() == 0 && this.stack.size() >= 2 && !this.moving && atEdge(motionEvent.getX())) {
                this.edgeDown = true;
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                return true;
            }
            if (this.edgeDown && motionEvent.getActionMasked() == 2) {
                float x = (motionEvent.getX() - this.downX) * dir();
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
                float xVelocity = this.velocity.getXVelocity() * dir();
                this.velocity.recycle();
                this.velocity = null;
                this.swiping = false;
                this.edgeDown = false;
                if (motionEvent.getActionMasked() == 1 && (this.t > 0.5f || xVelocity > this.ui.dp(500.0f))) {
                    z = true;
                }
                if (z) {
                    run(this.t, 1.0f, Math.max(120, Math.round((1.0f - this.t) * 380.0f)), NavHost$$Lambda$6.lambdaFactory$(this));
                } else {
                    run(this.t, 0.0f, Math.max(120, Math.round(this.t * 380.0f)), NavHost$$Lambda$7.lambdaFactory$(this));
                }
                break;
            case 2:
                place(Math.max(0.0f, Math.min(1.0f, ((motionEvent.getX() - this.downX) * dir()) / max)));
                break;
        }
        return true;
    }
}
