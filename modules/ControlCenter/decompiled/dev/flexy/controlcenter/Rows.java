package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import dev.flexy.controlcenter.GlassToggle;

/* loaded from: classes.dex */
final class Rows {
    final Ui ui;

    Rows(Ui ui) {
        this.ui = ui;
    }

    static final class Section {
        Card card;
        TextView footer;
        TextView header;

        Section() {
        }
    }

    Section section(LinearLayout linearLayout, String str, String str2) {
        Section section = new Section();
        if (str != null) {
            TextView textView = new TextView(this.ui.context);
            textView.setText(str);
            textView.setTextSize(2, 13.0f);
            textView.setTypeface(this.ui.regular);
            textView.setAllCaps(true);
            textView.setLetterSpacing(0.02f);
            textView.setTextColor(this.ui.secondaryLabel);
            textView.setPadding(this.ui.px(32.0f), this.ui.px(22.0f), this.ui.px(32.0f), this.ui.px(7.0f));
            textView.setAccessibilityHeading(true);
            linearLayout.addView(textView);
            section.header = textView;
        }
        Card card = new Card(this.ui);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.leftMargin = this.ui.px(16.0f);
        layoutParams.rightMargin = this.ui.px(16.0f);
        layoutParams.topMargin = str != null ? 0 : this.ui.px(22.0f);
        linearLayout.addView(card, layoutParams);
        section.card = card;
        if (str2 != null) {
            section.footer = footer(linearLayout, str2);
        }
        return section;
    }

    TextView footer(LinearLayout linearLayout, String str) {
        TextView textView = new TextView(this.ui.context);
        textView.setText(str);
        textView.setTextSize(2, 13.0f);
        textView.setTypeface(this.ui.regular);
        textView.setTextColor(this.ui.secondaryLabel);
        textView.setLineSpacing(0.0f, 1.08f);
        textView.setPadding(this.ui.px(32.0f), this.ui.px(7.0f), this.ui.px(32.0f), 0);
        linearLayout.addView(textView);
        return textView;
    }

    static final class Card extends LinearLayout {
        private final Paint fill;
        private final Paint line;
        private final Path path;
        private final RectF rect;
        private final Ui ui;

        Card(final Ui ui) {
            super(ui.context);
            this.fill = new Paint(1);
            this.line = new Paint();
            this.path = new Path();
            this.rect = new RectF();
            this.ui = ui;
            setOrientation(1);
            setWillNotDraw(false);
            setClipChildren(false);
            this.fill.setColor(ui.card);
            this.line.setColor(ui.separator);
            setOutlineProvider(new ViewOutlineProvider() { // from class: dev.flexy.controlcenter.Rows.Card.1
                @Override // android.view.ViewOutlineProvider
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), ui.dp(12.0f));
                }
            });
            setClipToOutline(true);
        }

        @Override // android.widget.LinearLayout, android.view.View
        protected void onDraw(Canvas canvas) {
            this.rect.set(0.0f, 0.0f, getWidth(), getHeight());
            canvas.drawPath(ContinuousCorners.path(this.path, this.rect, this.ui.dp(12.0f)), this.fill);
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void dispatchDraw(Canvas canvas) {
            super.dispatchDraw(canvas);
            float max = Math.max(1.0f, this.ui.dp(0.5f));
            View view = null;
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 < getChildCount()) {
                    View childAt = getChildAt(i2);
                    if (childAt.getVisibility() == 0) {
                        if (view != null) {
                            float dp = view instanceof Row ? ((Row) view).separatorInset : this.ui.dp(16.0f);
                            float bottom = view.getBottom();
                            canvas.drawRect(dp, bottom - max, getWidth(), bottom, this.line);
                        }
                        view = childAt;
                    }
                    i = i2 + 1;
                } else {
                    return;
                }
            }
        }
    }

    static final class Row extends LinearLayout {
        View check;
        View icon;
        float separatorInset;
        TextView subtitle;
        TextView title;
        TextView value;

        Row(Ui ui) {
            super(ui.context);
        }
    }

    Row row(Card card, String str, String str2) {
        Row row = new Row(this.ui);
        row.setOrientation(0);
        row.setGravity(16);
        row.setMinimumHeight(this.ui.px(50.0f));
        row.setPadding(this.ui.px(16.0f), this.ui.px(8.0f), this.ui.px(16.0f), this.ui.px(8.0f));
        row.setClipChildren(false);
        row.setClipToPadding(false);
        row.separatorInset = this.ui.dp(16.0f);
        LinearLayout linearLayout = new LinearLayout(this.ui.context);
        linearLayout.setOrientation(1);
        row.title = text(str, 17.0f, this.ui.label);
        linearLayout.addView(row.title);
        if (str2 != null) {
            row.subtitle = text(str2, 13.0f, this.ui.secondaryLabel);
            row.subtitle.setPadding(0, this.ui.px(2.0f), 0, 0);
            linearLayout.addView(row.subtitle);
        }
        row.addView(linearLayout, new LinearLayout.LayoutParams(0, -2, 1.0f));
        card.addView(row, new LinearLayout.LayoutParams(-1, -2));
        return row;
    }

    TextView text(String str, float f, int i) {
        TextView textView = new TextView(this.ui.context);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTypeface(this.ui.regular);
        textView.setTextColor(i);
        return textView;
    }

    void tappable(Row row, Runnable runnable) {
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, new ColorDrawable(this.ui.cardPressed));
        stateListDrawable.addState(new int[0], new ColorDrawable(0));
        row.setBackground(stateListDrawable);
        row.setClickable(true);
        row.setFocusable(true);
        row.setOnClickListener(Rows$$Lambda$1.lambdaFactory$(runnable));
    }

    Row valueRow(Card card, String str, String str2, boolean z, Runnable runnable) {
        return valueRow(card, str, null, str2, z, runnable);
    }

    Row valueRow(Card card, String str, String str2, String str3, boolean z, Runnable runnable) {
        Row row = row(card, str, str2);
        if (str3 == null) {
            str3 = "";
        }
        row.value = text(str3, 17.0f, this.ui.secondaryLabel);
        row.value.setSingleLine(true);
        row.value.setEllipsize(TextUtils.TruncateAt.END);
        row.value.setMaxWidth(this.ui.px(180.0f));
        row.value.setGravity(8388613);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = this.ui.px(8.0f);
        row.addView(row.value, layoutParams);
        if (z) {
            addChevron(row);
        }
        if (runnable != null) {
            tappable(row, runnable);
        }
        return row;
    }

    Row navRow(Card card, int i, String str, String str2, String str3, Runnable runnable) {
        Row valueRow = valueRow(card, str2, str3, true, runnable);
        View view = new View(this.ui.context);
        view.setBackground(new IconDrawable(this.ui, i, str));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(30.0f), this.ui.px(30.0f));
        layoutParams.rightMargin = this.ui.px(14.0f);
        valueRow.addView(view, 0, layoutParams);
        valueRow.separatorInset = this.ui.dp(60.0f);
        return valueRow;
    }

    Row actionRow(Card card, String str, boolean z, Runnable runnable) {
        Row row = row(card, str, null);
        row.title.setTextColor(z ? this.ui.red : this.ui.accent);
        tappable(row, runnable);
        return row;
    }

    Row checkRow(Card card, String str, String str2, boolean z, Runnable runnable) {
        Row row = row(card, str, str2);
        row.check = new CheckView(this.ui);
        row.check.setVisibility(z ? 0 : 4);
        row.check.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(18.0f), this.ui.px(18.0f));
        layoutParams.leftMargin = this.ui.px(8.0f);
        row.addView(row.check, layoutParams);
        row.setSelected(z);
        if (runnable != null) {
            tappable(row, runnable);
        }
        return row;
    }

    static void setChecked(Row row, boolean z) {
        if (row.check != null) {
            row.check.setVisibility(z ? 0 : 4);
        }
        row.setSelected(z);
    }

    void addIcon(Row row, Drawable drawable) {
        ImageView imageView = new ImageView(this.ui.context);
        imageView.setImageDrawable(drawable);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        imageView.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(30.0f), this.ui.px(30.0f));
        layoutParams.rightMargin = this.ui.px(14.0f);
        row.addView(imageView, 0, layoutParams);
        row.icon = imageView;
        row.separatorInset = this.ui.dp(60.0f);
    }

    static final class CheckView extends View {
        private final Paint p;
        private final Path path;
        private final Ui ui;

        CheckView(Ui ui) {
            super(ui.context);
            this.p = new Paint(1);
            this.path = new Path();
            this.ui = ui;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            this.p.setStrokeWidth(this.ui.dp(2.4f));
            this.p.setColor(this.ui.accent);
            this.path.reset();
            this.path.moveTo(0.14f * width, 0.54f * height);
            this.path.lineTo(0.4f * width, 0.8f * height);
            this.path.lineTo(width * 0.88f, height * 0.2f);
            canvas.drawPath(this.path, this.p);
        }
    }

    Row toggleRow(Card card, String str, String str2, boolean z, GlassToggle.Listener listener) {
        Row row = row(card, str, str2);
        GlassToggle glassToggle = new GlassToggle(this.ui, z);
        glassToggle.setListener(listener);
        glassToggle.setContentDescription(str);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = this.ui.px(8.0f);
        row.addView(glassToggle, layoutParams);
        row.setTag(glassToggle);
        return row;
    }

    static final class SliderCell extends LinearLayout {
        GlassSlider slider;
        TextView title;
        TextView value;

        SliderCell(Ui ui) {
            super(ui.context);
        }
    }

    SliderCell sliderCell(Card card, String str, GlassSlider glassSlider) {
        SliderCell sliderCell = new SliderCell(this.ui);
        sliderCell.setOrientation(1);
        sliderCell.setPadding(this.ui.px(16.0f), this.ui.px(12.0f), this.ui.px(16.0f), this.ui.px(4.0f));
        sliderCell.setClipChildren(false);
        sliderCell.setClipToPadding(false);
        if (str != null) {
            LinearLayout linearLayout = new LinearLayout(this.ui.context);
            linearLayout.setOrientation(0);
            sliderCell.title = text(str, 17.0f, this.ui.label);
            linearLayout.addView(sliderCell.title, new LinearLayout.LayoutParams(0, -2, 1.0f));
            sliderCell.value = text("", 17.0f, this.ui.secondaryLabel);
            sliderCell.value.setGravity(8388613);
            linearLayout.addView(sliderCell.value);
            sliderCell.addView(linearLayout);
            glassSlider.setContentDescription(str);
        }
        sliderCell.slider = glassSlider;
        sliderCell.addView(glassSlider, new LinearLayout.LayoutParams(-1, -2));
        card.addView(sliderCell, new LinearLayout.LayoutParams(-1, -2));
        return sliderCell;
    }

    LinearLayout cell(Card card, View view) {
        LinearLayout linearLayout = new LinearLayout(this.ui.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(this.ui.px(16.0f), this.ui.px(6.0f), this.ui.px(16.0f), this.ui.px(6.0f));
        linearLayout.setClipChildren(false);
        linearLayout.setClipToPadding(false);
        linearLayout.addView(view, new LinearLayout.LayoutParams(-1, -2));
        card.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    private void addChevron(Row row) {
        View view = new View(this.ui.context) { // from class: dev.flexy.controlcenter.Rows.1
            private final Paint p = new Paint(1);
            private final Path path = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(Rows.this.ui.dp(2.0f));
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setStrokeJoin(Paint.Join.ROUND);
                this.p.setColor(Rows.this.ui.tertiaryLabel);
                float width = getWidth();
                float height = getHeight();
                this.path.reset();
                this.path.moveTo(width * 0.3f, 0.22f * height);
                this.path.lineTo(0.72f * width, 0.5f * height);
                this.path.lineTo(width * 0.3f, height * 0.78f);
                canvas.drawPath(this.path, this.p);
            }
        };
        view.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(10.0f), this.ui.px(16.0f));
        layoutParams.leftMargin = this.ui.px(8.0f);
        row.addView(view, layoutParams);
    }

    static final class IconDrawable extends Drawable {
        private final int color;
        private final String glyph;
        private final Paint paint = new Paint(1);
        private final Path path = new Path();
        private final RectF r = new RectF();
        private final Ui ui;

        IconDrawable(Ui ui, int i, String str) {
            this.ui = ui;
            this.color = i;
            this.glyph = str;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(this.color);
            canvas.drawPath(ContinuousCorners.path(this.path, this.r, this.r.width() * 0.225f), this.paint);
            if (this.glyph != null) {
                if ("grid".equals(this.glyph)) {
                    this.paint.setColor(-1);
                    float width = this.r.width();
                    float f = width * 0.17f;
                    float f2 = width * 0.06f;
                    int i = 0;
                    while (true) {
                        int i2 = i;
                        if (i2 < 4) {
                            float centerX = this.r.centerX() + (i2 % 2 == 0 ? ((-f2) / 2.0f) - f : f2 / 2.0f);
                            float centerY = this.r.centerY() + (i2 < 2 ? ((-f2) / 2.0f) - f : f2 / 2.0f);
                            canvas.drawRoundRect(centerX, centerY, centerX + f, centerY + f, f * 0.3f, f * 0.3f, this.paint);
                            i = i2 + 1;
                        } else {
                            return;
                        }
                    }
                } else {
                    try {
                        Glyphs.draw(canvas, this.glyph, this.r.centerX(), this.r.centerY(), 0.72f * this.r.width(), -1);
                    } catch (Throwable th) {
                    }
                }
            }
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }
    }
}
