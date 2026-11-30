package dev.flexy.uikit;

import android.R;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.LinearLayout;
import android.widget.TextView;
import dev.flexy.uikit.GlassSlider;
import dev.flexy.uikit.GlassToggle;

public final class Rows {
    public static final int BLUE = -16087809;
    private static final Object FOOTER = new Object();
    public static final int GLYPH_ACCESSIBILITY = 8;
    public static final int GLYPH_BACKUP = 4;
    public static final int GLYPH_HOME = 1;
    public static final int GLYPH_LOCK = 2;
    public static final int GLYPH_MINUS = 6;
    public static final int GLYPH_PLUS = 5;
    public static final int GLYPH_POWER = 7;
    public static final int GLYPH_SLIDERS = 3;
    public static final int GRAY = -7434605;
    public static final int GREEN = -13318311;
    public static final int INDIGO = -10593050;
    public static final int ORANGE = -24822;
    public static final int PINK = -53931;
    public final Ui ui;

    public interface Format {
        String of(int i);
    }

    public static final class Section {
        public Card card;
        public TextView footer;
        public TextView header;
    }

    public Rows(Ui ui) {
        this.ui = ui;
    }

    public Section section(LinearLayout linearLayout, String str, String str2) {
        int px;
        float f;
        Section section = new Section();
        View childAt = linearLayout.getChildCount() > 0 ? linearLayout.getChildAt(linearLayout.getChildCount() - 1) : null;
        boolean z = childAt instanceof Card;
        boolean z2 = childAt != null && childAt.getTag() == FOOTER;
        boolean z3 = childAt == null || childAt.getVisibility() == 8;
        if (str != null) {
            TextView textView = new TextView(this.ui.context);
            textView.setText(str);
            textView.setTextSize(2, 17.0f);
            textView.setTypeface(this.ui.semibold);
            textView.setTextColor(this.ui.secondaryLabel);
            int px2 = this.ui.px(32.0f);
            Ui ui = this.ui;
            if (z) {
                f = 26.0f;
            } else {
                f = z2 ? 17.0f : z3 ? 18.0f : 10.0f;
            }
            textView.setPadding(px2, ui.px(f), this.ui.px(32.0f), this.ui.px(8.0f));
            textView.setAccessibilityHeading(true);
            linearLayout.addView(textView);
            section.header = textView;
        }
        Card card = new Card(this.ui);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.leftMargin = this.ui.px(16.0f);
        layoutParams.rightMargin = this.ui.px(16.0f);
        if (str != null) {
            px = 0;
        } else {
            px = this.ui.px(z ? 35.0f : z2 ? 22.0f : z3 ? 16.0f : 10.0f);
        }
        layoutParams.topMargin = px;
        linearLayout.addView(card, layoutParams);
        section.card = card;
        if (str2 != null) {
            section.footer = footer(linearLayout, str2);
        }
        return section;
    }

    public TextView footer(LinearLayout linearLayout, String str) {
        TextView textView = new TextView(this.ui.context);
        textView.setText(str);
        textView.setTextSize(2, 13.0f);
        textView.setTypeface(this.ui.regular);
        textView.setTextColor(this.ui.secondaryLabel);
        textView.setLineSpacing(0.0f, 1.1f);
        textView.setPadding(this.ui.px(32.0f), this.ui.px(8.0f), this.ui.px(32.0f), 0);
        textView.setTag(FOOTER);
        linearLayout.addView(textView);
        return textView;
    }

    public static final class Card extends LinearLayout {
        private final Paint fill;
        private final Paint line;
        private final Path path;
        private final RectF rect;
        private final Ui ui;

        Card(Ui ui) {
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
            setOutlineProvider(new ViewOutlineProvider() { // from class: dev.flexy.uikit.Rows.Card.1
                @Override // android.view.ViewOutlineProvider
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), Card.this.radius(view.getHeight()));
                }
            });
            setClipToOutline(true);
        }

        public float radius(int i) {
            return Math.min(this.ui.dp(26.0f), i / 2.0f);
        }

        @Override // android.widget.LinearLayout, android.view.View
        protected void onDraw(Canvas canvas) {
            this.rect.set(0.0f, 0.0f, getWidth(), getHeight());
            canvas.drawPath(ContinuousCorners.path(this.path, this.rect, radius(getHeight())), this.fill);
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void dispatchDraw(Canvas canvas) {
            super.dispatchDraw(canvas);
            float max = Math.max(1.0f, this.ui.dp(0.5f));
            float dp = this.ui.dp(16.0f);
            View view = null;
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 < getChildCount()) {
                    View childAt = getChildAt(i2);
                    if (childAt.getVisibility() == 0) {
                        if (view != null) {
                            float dp2 = view instanceof Row ? ((Row) view).separatorInset : this.ui.dp(16.0f);
                            float bottom = view.getBottom();
                            if (getLayoutDirection() == 1) {
                                canvas.drawRect(dp, bottom - max, getWidth() - dp2, bottom, this.line);
                            } else {
                                canvas.drawRect(dp2, bottom - max, getWidth() - dp, bottom, this.line);
                            }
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

    public static final class Row extends LinearLayout {
        private View check;
        float separatorInset;
        public TextView subtitle;
        public TextView title;
        public TextView value;

        Row(Ui ui) {
            super(ui.context);
        }

        public void setChecked(boolean z) {
            if (this.check != null) {
                this.check.setVisibility(z ? 0 : 4);
            }
        }
    }

    public Row row(Card card, String str, String str2) {
        Row row = new Row(this.ui);
        row.setOrientation(0);
        row.setGravity(16);
        row.setMinimumHeight(this.ui.px(52.0f));
        row.setPadding(this.ui.px(16.0f), this.ui.px(4.0f), this.ui.px(16.0f), this.ui.px(4.0f));
        row.setClipChildren(false);
        row.setClipToPadding(false);
        row.separatorInset = this.ui.dp(16.0f);
        LinearLayout linearLayout = new LinearLayout(this.ui.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, this.ui.px(6.0f), 0, this.ui.px(6.0f));
        row.title = text(str, 17.0f, this.ui.label);
        linearLayout.addView(row.title);
        if (str2 != null) {
            row.subtitle = text(str2, 13.0f, this.ui.secondaryLabel);
            row.subtitle.setPadding(0, this.ui.px(1.0f), 0, 0);
            linearLayout.addView(row.subtitle);
        }
        row.addView(linearLayout, new LinearLayout.LayoutParams(0, -2, 1.0f));
        card.addView(row, new LinearLayout.LayoutParams(-1, -2));
        return row;
    }

    public TextView text(String str, float f, int i) {
        TextView textView = new TextView(this.ui.context);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTypeface(this.ui.regular);
        textView.setTextColor(i);
        return textView;
    }

    public void tappable(Row row, Runnable runnable) {
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, new ColorDrawable(this.ui.cardPressed));
        stateListDrawable.addState(new int[0], new ColorDrawable(0));
        row.setBackground(stateListDrawable);
        row.setClickable(true);
        row.setFocusable(true);
        row.setOnClickListener(Rows$$Lambda$1.lambdaFactory$(runnable));
    }

    public Row valueRow(Card card, String str, String str2, boolean z, Runnable runnable) {
        Row row = row(card, str, null);
        if (str2 == null) {
            str2 = "";
        }
        row.value = text(str2, 17.0f, this.ui.secondaryLabel);
        row.value.setSingleLine(true);
        row.value.setEllipsize(TextUtils.TruncateAt.END);
        row.value.setMaxWidth(this.ui.px(180.0f));
        row.value.setGravity(8388613);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginStart(this.ui.px(8.0f));
        row.addView(row.value, layoutParams);
        if (z) {
            addChevron(row);
        }
        if (runnable != null) {
            tappable(row, runnable);
        }
        return row;
    }

    public Row navRow(Card card, int i, int i2, String str, String str2, Runnable runnable) {
        Row valueRow = valueRow(card, str, str2, true, runnable);
        View view = new View(this.ui.context);
        view.setBackground(new IconDrawable(i, i2));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(30.0f), this.ui.px(30.0f));
        layoutParams.setMarginEnd(this.ui.px(12.0f));
        valueRow.addView(view, 0, layoutParams);
        valueRow.setPaddingRelative(this.ui.px(14.0f), valueRow.getPaddingTop(), valueRow.getPaddingEnd(), valueRow.getPaddingBottom());
        valueRow.separatorInset = this.ui.dp(56.0f);
        return valueRow;
    }

    public Row actionRow(Card card, String title, boolean destructive, Runnable onClick) {
        Row r = row(card, title, null);
        r.title.setTextColor(destructive ? ui.red : ui.accent);
        tappable(r, onClick);
        return r;
    }

    public Row checkRow(Card card, String str, boolean z, Runnable runnable) {
        Row row = row(card, str, null);
        View view = new View(this.ui.context) { // from class: dev.flexy.uikit.Rows.1
            private final Paint p = new Paint(1);
            private final Path path = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(Rows.this.ui.dp(2.2f));
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setStrokeJoin(Paint.Join.ROUND);
                this.p.setColor(Rows.this.ui.accent);
                float width = getWidth();
                float height = getHeight();
                this.path.reset();
                this.path.moveTo(0.12f * width, 0.55f * height);
                this.path.lineTo(0.4f * width, 0.84f * height);
                this.path.lineTo(width * 0.9f, height * 0.18f);
                canvas.drawPath(this.path, this.p);
            }
        };
        view.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(16.0f), this.ui.px(14.0f));
        layoutParams.setMarginStart(this.ui.px(8.0f));
        layoutParams.setMarginEnd(this.ui.px(2.0f));
        row.addView(view, layoutParams);
        row.check = view;
        row.setChecked(z);
        tappable(row, runnable);
        return row;
    }

    public Row toggleRow(Card card, String str, String str2, boolean z, GlassToggle.Listener listener) {
        Row row = row(card, str, str2);
        GlassToggle glassToggle = new GlassToggle(this.ui, z);
        glassToggle.setListener(listener);
        glassToggle.setContentDescription(str);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginStart(this.ui.px(8.0f));
        row.addView(glassToggle, layoutParams);
        row.setTag(glassToggle);
        return row;
    }

    public static final class SliderCell extends LinearLayout {
        public GlassSlider slider;
        public TextView title;
        public TextView value;

        SliderCell(Ui ui) {
            super(ui.context);
        }
    }

    public SliderCell sliderCell(Card card, String str, GlassSlider glassSlider) {
        SliderCell sliderCell = new SliderCell(this.ui);
        sliderCell.setOrientation(1);
        sliderCell.setPadding(this.ui.px(16.0f), this.ui.px(13.0f), this.ui.px(16.0f), this.ui.px(4.0f));
        sliderCell.setClipChildren(false);
        sliderCell.setClipToPadding(false);
        if (str != null) {
            LinearLayout linearLayout = new LinearLayout(this.ui.context);
            linearLayout.setOrientation(0);
            sliderCell.title = text(str, 17.0f, this.ui.label);
            linearLayout.addView(sliderCell.title, new LinearLayout.LayoutParams(0, -2, 1.0f));
            sliderCell.value = text("", 17.0f, this.ui.secondaryLabel);
            sliderCell.value.setGravity(8388613);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.setMarginStart(this.ui.px(8.0f));
            linearLayout.addView(sliderCell.value, layoutParams);
            sliderCell.addView(linearLayout);
            glassSlider.setContentDescription(str);
        }
        sliderCell.slider = glassSlider;
        sliderCell.addView(glassSlider, new LinearLayout.LayoutParams(-1, -2));
        card.addView(sliderCell, new LinearLayout.LayoutParams(-1, -2));
        return sliderCell;
    }

    public SliderCell sliderCell(Card card, String str, int i, int i2, int i3, Format format, GlassSlider.Listener listener) {
        GlassSlider glassSlider = new GlassSlider(this.ui, i, i2, i3);
        SliderCell sliderCell = sliderCell(card, str, glassSlider);
        sliderCell.value.setText(format.of(glassSlider.value()));
        glassSlider.setListener(Rows$$Lambda$2.lambdaFactory$(sliderCell, format, listener));
        return sliderCell;
    }

    static /* synthetic */ void lam$sliderCell$1(SliderCell sliderCell, Format format, GlassSlider.Listener listener, int i, boolean z) {
        sliderCell.value.setText(format.of(i));
        if (listener != null) {
            listener.onChanged(i, z);
        }
    }

    public LinearLayout cell(Card card, View view) {
        LinearLayout linearLayout = new LinearLayout(this.ui.context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(this.ui.px(16.0f), this.ui.px(4.0f), this.ui.px(16.0f), this.ui.px(4.0f));
        linearLayout.setClipChildren(false);
        linearLayout.setClipToPadding(false);
        linearLayout.addView(view, new LinearLayout.LayoutParams(-1, -2));
        card.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    private void addChevron(Row row) {
        View view = new View(this.ui.context) { // from class: dev.flexy.uikit.Rows.2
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
                float dp = Rows.this.ui.dp(1.0f);
                canvas.save();
                if (getLayoutDirection() == 1) {
                    canvas.scale(-1.0f, 1.0f, width / 2.0f, 0.0f);
                }
                this.path.reset();
                this.path.moveTo(dp, dp);
                this.path.lineTo(width - dp, height / 2.0f);
                this.path.lineTo(dp, height - dp);
                canvas.drawPath(this.path, this.p);
                canvas.restore();
            }
        };
        view.setImportantForAccessibility(2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(8.0f), this.ui.px(13.0f));
        layoutParams.setMarginStart(this.ui.px(10.0f));
        layoutParams.setMarginEnd(this.ui.px(3.0f));
        row.addView(view, layoutParams);
    }

    public static final class IconDrawable extends Drawable {
        private final int color;
        private final int glyph;
        private final Paint paint = new Paint(1);
        private final Path path = new Path();
        private final RectF r = new RectF();

        public IconDrawable(int i, int i2) {
            this.color = i;
            this.glyph = i2;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(this.color);
            canvas.drawPath(ContinuousCorners.path(this.path, this.r, this.r.width() * 0.225f), this.paint);
            float centerX = this.r.centerX();
            float centerY = this.r.centerY();
            float width = this.r.width();
            this.paint.setColor(-1);
            this.paint.setStrokeCap(Paint.Cap.ROUND);
            this.paint.setStrokeJoin(Paint.Join.ROUND);
            switch (this.glyph) {
                case 1:
                    float f = width * 0.17f;
                    float f2 = width * 0.06f;
                    int i = 0;
                    while (true) {
                        int i2 = i;
                        if (i2 >= 4) {
                            break;
                        } else {
                            float f3 = centerX + (i2 % 2 == 0 ? ((-f2) / 2.0f) - f : f2 / 2.0f);
                            float f4 = centerY + (i2 < 2 ? ((-f2) / 2.0f) - f : f2 / 2.0f);
                            canvas.drawRoundRect(f3, f4, f3 + f, f4 + f, f * 0.3f, f * 0.3f, this.paint);
                            i = i2 + 1;
                        }
                    }
                case 2:
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(0.075f * width);
                    canvas.drawArc(centerX - (width * 0.14f), centerY - (0.3f * width), centerX + (width * 0.14f), centerY + (width * 0.02f), 180.0f, 180.0f, false, this.paint);
                    canvas.drawLine(centerX - (width * 0.14f), centerY - (width * 0.14f), centerX - (width * 0.14f), centerY - (width * 0.02f), this.paint);
                    canvas.drawLine(centerX + (width * 0.14f), centerY - (width * 0.14f), centerX + (width * 0.14f), centerY - (width * 0.02f), this.paint);
                    this.paint.setStyle(Paint.Style.FILL);
                    canvas.drawRoundRect(centerX - (0.23f * width), centerY - (0.04f * width), centerX + (0.23f * width), centerY + (0.27f * width), width * 0.05f, width * 0.05f, this.paint);
                    break;
                case Rows.GLYPH_SLIDERS /* 3 */:
                    this.paint.setStrokeWidth(0.07f * width);
                    float[] fArr = {0.62f, 0.38f, 0.55f};
                    int i3 = 0;
                    while (true) {
                        int i4 = i3;
                        if (i4 >= 3) {
                            break;
                        } else {
                            float f5 = centerY + ((i4 - 1) * width * 0.2f);
                            this.paint.setStyle(Paint.Style.STROKE);
                            canvas.drawLine(centerX - (width * 0.26f), f5, centerX + (width * 0.26f), f5, this.paint);
                            this.paint.setStyle(Paint.Style.FILL);
                            canvas.drawCircle((centerX - (width * 0.26f)) + (0.52f * width * fArr[i4]), f5, 0.075f * width, this.paint);
                            i3 = i4 + 1;
                        }
                    }
                case Rows.GLYPH_BACKUP /* 4 */:
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(0.07f * width);
                    this.path.reset();
                    this.path.moveTo(centerX - (width * 0.24f), centerY);
                    this.path.lineTo(centerX - (width * 0.24f), (width * 0.24f) + centerY);
                    this.path.lineTo((width * 0.24f) + centerX, (width * 0.24f) + centerY);
                    this.path.lineTo((width * 0.24f) + centerX, centerY);
                    canvas.drawPath(this.path, this.paint);
                    this.path.reset();
                    this.path.moveTo(centerX - (0.12f * width), centerY - (0.15f * width));
                    this.path.lineTo(centerX, centerY - (0.27f * width));
                    this.path.lineTo((0.12f * width) + centerX, centerY - (0.15f * width));
                    canvas.drawPath(this.path, this.paint);
                    canvas.drawLine(centerX, centerY - (width * 0.26f), centerX, centerY + (0.1f * width), this.paint);
                    break;
                case Rows.GLYPH_PLUS /* 5 */:
                case Rows.GLYPH_MINUS /* 6 */:
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(0.09f * width);
                    canvas.drawLine(centerX - (0.22f * width), centerY, centerX + (0.22f * width), centerY, this.paint);
                    if (this.glyph == 5) {
                        canvas.drawLine(centerX, centerY - (0.22f * width), centerX, centerY + (0.22f * width), this.paint);
                        break;
                    }
                    break;
                case Rows.GLYPH_POWER /* 7 */:
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(0.08f * width);
                    canvas.drawArc(centerX - (0.23f * width), centerY - (0.2f * width), centerX + (0.23f * width), centerY + (width * 0.26f), -55.0f, 290.0f, false, this.paint);
                    canvas.drawLine(centerX, centerY - (0.28f * width), centerX, centerY - (width * 0.02f), this.paint);
                    break;
                case Rows.GLYPH_ACCESSIBILITY /* 8 */:
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(width * 0.06f);
                    canvas.drawCircle(centerX, centerY, 0.3f * width, this.paint);
                    this.paint.setStyle(Paint.Style.FILL);
                    canvas.drawCircle(centerX, centerY - (0.16f * width), 0.045f * width, this.paint);
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(0.055f * width);
                    canvas.drawLine(centerX - (0.16f * width), centerY - (width * 0.06f), centerX + (0.16f * width), centerY - (width * 0.06f), this.paint);
                    canvas.drawLine(centerX, centerY - (width * 0.06f), centerX, centerY + (0.04f * width), this.paint);
                    canvas.drawLine(centerX, centerY + (0.04f * width), centerX - (0.09f * width), centerY + (0.19f * width), this.paint);
                    canvas.drawLine(centerX, centerY + (0.04f * width), centerX + (0.09f * width), centerY + (0.19f * width), this.paint);
                    break;
            }
            this.paint.setStyle(Paint.Style.FILL);
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int alpha) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter cf) {
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
}
