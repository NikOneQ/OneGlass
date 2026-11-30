package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.SystemClock;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import dev.flexy.controlcenter.FeatureEdit;

/* loaded from: classes.dex */
final class EditSearch {
    private static final long IME_FIRST_TIMEOUT_MS = 5000;
    private static final long IME_TIMEOUT_MS = 2500;
    static final int MAX_FAILS = 3;
    private static final Paint PAINT = new Paint(1);
    static final long RETRY_MS = 600000;
    private static final int TYPE_STATUS_BAR_SUB_PANEL = 2017;
    private static EditSearch current;
    private static boolean everShown;
    private static long failedAt;
    private static int failures;
    private Object backCallback;
    private final View clear;
    private final EditText edit;
    private boolean gone;
    private int imeHeight;
    private boolean imeSeen;
    private final InputMethodManager imm;
    private final Listener listener;
    private final FrameLayout root;
    private final WindowManager wm;
    private final Runnable check = new Runnable() { // from class: dev.flexy.controlcenter.EditSearch.1
        @Override // java.lang.Runnable
        public void run() {
            EditSearch.this.checkIme();
        }
    };
    private final Runnable hideRun = new Runnable() { // from class: dev.flexy.controlcenter.EditSearch.2
        @Override // java.lang.Runnable
        public void run() {
            EditSearch.hide();
        }
    };

    interface Listener {
        void onDone();

        void onFailed();

        void onText(String str);
    }

    private EditSearch(Context context, WindowManager windowManager, CCView cCView, String str, Listener listener) {
        this.wm = windowManager;
        this.listener = listener;
        this.imm = (InputMethodManager) context.getSystemService(InputMethodManager.class);
        final float pt = cCView.pt();
        this.root = new FrameLayout(context);
        this.root.setBackground(null);
        this.edit = new EditText(context);
        this.edit.setBackground(null);
        this.edit.setPadding(0, 0, 0, 0);
        this.edit.setSingleLine(true);
        this.edit.setInputType(1);
        this.edit.setImeOptions(301989891);
        this.edit.setTextSize(0, 17.0f * pt);
        this.edit.setTypeface(Style.font(400));
        this.edit.setLetterSpacing(-0.02f);
        this.edit.setTextColor(-1);
        this.edit.setHintTextColor(-1711276033);
        this.edit.setHint(FeatureEdit.T.SEARCH);
        this.edit.setHighlightColor(1711311103);
        this.edit.setGravity(8388627);
        try {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-16742145);
            gradientDrawable.setSize(Math.max(2, Math.round(2.0f * pt)), Math.round(22.0f * pt));
            this.edit.setTextCursorDrawable(gradientDrawable);
        } catch (Throwable th) {
        }
        this.edit.setText(str);
        try {
            this.edit.setSelection(this.edit.length());
        } catch (Throwable th2) {
        }
        float f = 36.0f * pt;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.rightMargin = Math.round(f);
        this.root.addView(this.edit, layoutParams);
        this.clear = new View(context) { // from class: dev.flexy.controlcenter.EditSearch.3
            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                try {
                    if (EditSearch.this.edit.length() != 0) {
                        float width = getWidth() / 2.0f;
                        float height = getHeight() / 2.0f;
                        float f2 = 8.5f * pt;
                        Paint paint = EditSearch.PAINT;
                        paint.setColor(-1712591883);
                        canvas.drawCircle(width, height, f2, paint);
                        paint.setColor(-14868708);
                        GlyphData.draw(canvas, "xmark", width, height, pt * 13.0f, paint);
                    }
                } catch (Throwable th3) {
                    XLog.e("search clear", th3);
                }
            }
        };
        this.root.addView(this.clear, new FrameLayout.LayoutParams(Math.round(f), -1, 8388613));
        this.clear.setOnClickListener(new View.OnClickListener() { // from class: dev.flexy.controlcenter.EditSearch.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    EditSearch.this.edit.setText("");
                } catch (Throwable th3) {
                    XLog.e("search clear", th3);
                }
            }
        });
        this.edit.addTextChangedListener(new TextWatcher() { // from class: dev.flexy.controlcenter.EditSearch.5
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                try {
                    EditSearch.this.clear.invalidate();
                    if (!EditSearch.this.gone) {
                        EditSearch.this.listener.onText(editable.toString());
                    }
                } catch (Throwable th3) {
                    XLog.e("search text", th3);
                }
            }
        });
        this.edit.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: dev.flexy.controlcenter.EditSearch.6
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                EditSearch.hide();
                return true;
            }
        });
        this.edit.setOnKeyListener(new View.OnKeyListener() { // from class: dev.flexy.controlcenter.EditSearch.7
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                if (i != 4 || keyEvent.getAction() != 1) {
                    return false;
                }
                EditSearch.hide();
                return true;
            }
        });
        this.root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: dev.flexy.controlcenter.EditSearch.8
            @Override // android.view.View.OnApplyWindowInsetsListener
            public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                try {
                    boolean isVisible = windowInsets.isVisible(WindowInsets.Type.ime());
                    EditSearch.this.imeHeight = isVisible ? windowInsets.getInsets(WindowInsets.Type.ime()).bottom : 0;
                    if (isVisible) {
                        if (!EditSearch.this.imeSeen) {
                            EditSearch.shown();
                        }
                        EditSearch.this.imeSeen = true;
                    } else if (EditSearch.this.imeSeen) {
                        EditSearch.this.root.post(EditSearch.this.hideRun);
                    }
                } catch (Throwable th3) {
                    XLog.e("search insets", th3);
                }
                return windowInsets;
            }
        });
        this.root.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: dev.flexy.controlcenter.EditSearch.9
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                EditSearch.this.registerBack();
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                EditSearch.this.unregisterBack();
            }
        });
        this.edit.getViewTreeObserver().addOnWindowFocusChangeListener(new ViewTreeObserver.OnWindowFocusChangeListener() { // from class: dev.flexy.controlcenter.EditSearch.10
            @Override // android.view.ViewTreeObserver.OnWindowFocusChangeListener
            public void onWindowFocusChanged(boolean z) {
                if (z) {
                    EditSearch.this.showIme();
                }
            }
        });
    }

    static boolean available() {
        return failures < MAX_FAILS || SystemClock.uptimeMillis() - failedAt > RETRY_MS;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void shown() {
        everShown = true;
        failures = 0;
    }

    static boolean showing() {
        return current != null;
    }

    static int imeHeight() {
        EditSearch editSearch = current;
        if (editSearch != null) {
            return editSearch.imeHeight;
        }
        return 0;
    }

    static boolean show(CCView cCView, RectF rectF, String str, Listener listener) {
        Throwable th;
        EditSearch editSearch;
        WindowManager windowManager;
        EditSearch editSearch2;
        hide();
        if (!available() || cCView == null || cCView.landscape()) {
            return false;
        }
        cCView.getLocationOnScreen(new int[2]);
        int round = Math.round(rectF.left + r2[0]);
        int round2 = Math.round(r2[1] + rectF.top);
        int max = Math.max(1, Math.round(rectF.width()));
        int max2 = Math.max(1, Math.round(rectF.height()));
        Context[] contextArr = {Controls.context(), cCView.getContext()};
        int length = contextArr.length;
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < length) {
                Context context = contextArr[i2];
                if (context != null) {
                    try {
                        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, android.R.style.Theme.DeviceDefault);
                        windowManager = (WindowManager) contextThemeWrapper.getSystemService(WindowManager.class);
                        editSearch2 = new EditSearch(contextThemeWrapper, windowManager, cCView, str != null ? str : "", listener);
                    } catch (Throwable th2) {
                        th = th2;
                        editSearch = null;
                    }
                    try {
                        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(max, max2, TYPE_STATUS_BAR_SUB_PANEL, 16778016, -3);
                        layoutParams.gravity = 51;
                        layoutParams.x = round;
                        layoutParams.y = round2;
                        layoutParams.softInputMode = 53;
                        layoutParams.layoutInDisplayCutoutMode = MAX_FAILS;
                        layoutParams.setFitInsetsTypes(0);
                        layoutParams.windowAnimations = 0;
                        layoutParams.setTitle("ControlCenterSearch");
                        windowManager.addView(editSearch2.root, layoutParams);
                        current = editSearch2;
                        editSearch2.edit.requestFocus();
                        editSearch2.root.postDelayed(editSearch2.check, timeout());
                        return true;
                    } catch (Throwable th3) {
                        th = th3;
                        editSearch = editSearch2;
                        XLog.e("search window (" + context.getClass().getSimpleName() + ")", th);
                        if (editSearch != null) {
                            editSearch.remove();
                        }
                        i = i2 + 1;
                    }
                }
                i = i2 + 1;
            } else {
                fail("no window");
                return false;
            }
        }
    }

    static void hide() {
        EditSearch editSearch = current;
        if (editSearch != null) {
            current = null;
            editSearch.gone = true;
            editSearch.remove();
            try {
                editSearch.listener.onDone();
            } catch (Throwable th) {
                XLog.e("search done", th);
            }
        }
    }

    static void clearText() {
        EditSearch editSearch = current;
        if (editSearch != null) {
            try {
                editSearch.edit.setText("");
            } catch (Throwable th) {
                XLog.e("search clear", th);
            }
        }
    }

    private void remove() {
        this.root.removeCallbacks(this.check);
        try {
            if (this.imm != null) {
                this.imm.hideSoftInputFromWindow(this.edit.getWindowToken(), 0);
            }
        } catch (Throwable th) {
        }
        unregisterBack();
        try {
            if (this.root.isAttachedToWindow()) {
                this.wm.removeViewImmediate(this.root);
            }
        } catch (Throwable th2) {
            XLog.e("search remove", th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showIme() {
        try {
            if (!this.gone) {
                if (this.imm != null) {
                    this.imm.showSoftInput(this.edit, 1);
                }
                WindowInsetsController windowInsetsController = this.edit.getWindowInsetsController();
                if (windowInsetsController != null) {
                    windowInsetsController.show(WindowInsets.Type.ime());
                }
            }
        } catch (Throwable th) {
            XLog.e("search keyboard", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkIme() {
        if (!this.gone && current == this) {
            try {
                WindowInsets rootWindowInsets = this.root.getRootWindowInsets();
                if (rootWindowInsets != null && rootWindowInsets.isVisible(WindowInsets.Type.ime())) {
                    if (!this.imeSeen) {
                        shown();
                    }
                    this.imeSeen = true;
                }
            } catch (Throwable th) {
            }
            if (!this.imeSeen) {
                current = null;
                this.gone = true;
                remove();
                fail("no keyboard within " + timeout() + " ms");
                try {
                    this.listener.onFailed();
                } catch (Throwable th2) {
                    XLog.e("search failed", th2);
                }
            }
        }
    }

    private static long timeout() {
        return everShown ? IME_TIMEOUT_MS : IME_FIRST_TIMEOUT_MS;
    }

    private static void fail(String str) {
        failures++;
        failedAt = SystemClock.uptimeMillis();
        XLog.i("search: " + str + " (" + failures + " in a row); the section filter instead");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void registerBack() {
        OnBackInvokedDispatcher findOnBackInvokedDispatcher;
        try {
            if (Build.VERSION.SDK_INT >= 33 && this.backCallback == null && (findOnBackInvokedDispatcher = this.root.findOnBackInvokedDispatcher()) != null) {
                OnBackInvokedCallback onBackInvokedCallback = new OnBackInvokedCallback() { // from class: dev.flexy.controlcenter.EditSearch.11
                    @Override // android.window.OnBackInvokedCallback
                    public void onBackInvoked() {
                        try {
                            EditSearch.hide();
                        } catch (Throwable th) {
                            XLog.e("search back", th);
                        }
                    }
                };
                findOnBackInvokedDispatcher.registerOnBackInvokedCallback(0, onBackInvokedCallback);
                this.backCallback = onBackInvokedCallback;
            }
        } catch (Throwable th) {
            XLog.e("search back", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unregisterBack() {
        if (this.backCallback != null && Build.VERSION.SDK_INT >= 33) {
            OnBackInvokedDispatcher findOnBackInvokedDispatcher = this.root.findOnBackInvokedDispatcher();
            if (findOnBackInvokedDispatcher != null) {
                findOnBackInvokedDispatcher.unregisterOnBackInvokedCallback((OnBackInvokedCallback) this.backCallback);
            }
            this.backCallback = null;
        }
    }
}
