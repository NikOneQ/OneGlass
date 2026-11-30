.class final Ldev/flexy/controlcenter/Style;
.super Ljava/lang/Object;
.source "Style.java"


# static fields
.field static final BLUE:I = -0xff7701

.field static final BLUE_ON:I = -0xe16a01

.field static final BLUE_ON_WHITE:I = -0xa95102

.field static final BOLD:I = 0x2bc

.field static final DETAIL:I = 0x77ffffff

.field static final DISC_OFF:I = 0x36ffffff

.field static final GREEN:I = -0xcb38a7

.field static final GREEN_DARK:I = -0xcf2ea8

.field static final INDIGO:I = -0xa4b00b

.field static final INNER_OFF:I = 0x1fffffff

.field static final IOS_PER_PT:F = 1.0229008f

.field static final MEDIUM:I = 0x1f4

.field static final ON_FILL:I = -0x7000001

.field static final ON_WHITE:I = -0x1000000

.field static final ON_WHITE_SECONDARY:I = -0x757572

.field static final ORANGE:I = -0x167c3

.field static final PAGE_OTHER:I = 0x57ffffff

.field static final PAGE_RING:I = -0x66000001

.field static final PLACEHOLDER:I = 0x1affffff

.field static final RECORD_ON_WHITE:I = -0xc4d0

.field static final RED:I = -0xc7c4

.field static final RED_ON_WHITE:I = -0x5aca6

.field static final REGULAR:I = 0x190

.field private static final ROBOTO:Ljava/lang/String; = "/system/fonts/Roboto-Regular.ttf"

.field private static final ROBOTO_CACHE:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field static final ROW_PRESSED:I = 0x1fffffff

.field static final SEMIBOLD:I = 0x258

.field static final SEPARATOR:I = 0x26ffffff

.field static final SLIDER_FILL:I = -0x60808

.field static final SPEAKER:I = -0xff3f19

.field static final SUN:I = -0x37ff

.field static final TEAL:I = -0xff3c30

.field static final TEXT_DISABLED:I = 0x52ffffff

.field static final TEXT_SECONDARY:I = -0x66000001

.field static final TIMER_ORANGE:I = -0x60f6

.field private static final TRACK_AT:[F

.field private static final TRACK_EM:[F

.field static final WHITE:I = -0x1

.field static final YELLOW:I = -0x3400

.field private static robotoMissing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/16 v1, 0x13

    .line 159
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Style;->ROBOTO_CACHE:Landroid/util/SparseArray;

    .line 221
    new-array v0, v1, [F

    fill-array-data v0, :array_18

    sput-object v0, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    .line 223
    new-array v0, v1, [F

    fill-array-data v0, :array_42

    sput-object v0, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    return-void

    .line 221
    :array_18
    .array-data 4
        0x40c00000    # 6.0f
        0x41100000    # 9.0f
        0x41200000    # 10.0f
        0x41300000    # 11.0f
        0x41400000    # 12.0f
        0x41500000    # 13.0f
        0x41600000    # 14.0f
        0x41700000    # 15.0f
        0x41800000    # 16.0f
        0x41880000    # 17.0f
        0x41a00000    # 20.0f
        0x41b00000    # 22.0f
        0x41c00000    # 24.0f
        0x41e00000    # 28.0f
        0x42000000    # 32.0f
        0x42100000    # 36.0f
        0x42480000    # 50.0f
        0x42800000    # 64.0f
        0x42a00000    # 80.0f
    .end array-data

    .line 223
    :array_42
    .array-data 4
        0x3d23d70a    # 0.04f
        0x3c985f07    # 0.0186f
        0x3c3fb15b    # 0.0117f
        0x3bc154ca    # 0.0059f
        0x0
        -0x443eab36    # -0.0059f
        -0x43d0b0f2    # -0.0107f
        -0x438068dc    # -0.0156f
        -0x43604189    # -0.0195f
        -0x432fec57    # -0.0254f
        -0x4347ae14    # -0.0225f
        -0x43c04ea5    # -0.0117f
        0x3b3e0ded    # 0.0029f
        0x3c6075f7    # 0.0137f
        0x3c5013a9    # 0.0127f
        0x3c28c155    # 0.0103f
        0x3bded289    # 0.0068f
        0x3b5ed289    # 0.0034f
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    return-void
.end method

.method static alpha(IF)I
    .registers 4

    .prologue
    .line 263
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_7

    .line 265
    :goto_6
    return p0

    .line 264
    :cond_7
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 265
    const v1, 0xffffff

    and-int/2addr v1, p0

    shl-int/lit8 v0, v0, 0x18

    or-int p0, v1, v0

    goto :goto_6
.end method

.method static clamp01(F)F
    .registers 4

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 279
    cmpg-float v2, p0, v0

    if-gez v2, :cond_9

    move p0, v0

    :cond_8
    :goto_8
    return p0

    :cond_9
    cmpl-float v0, p0, v1

    if-lez v0, :cond_8

    move p0, v1

    goto :goto_8
.end method

.method static easeInOut(F)F
    .registers 8

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    .line 291
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 292
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_12

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, v0

    mul-float/2addr v1, v0

    mul-float/2addr v0, v1

    :goto_11
    return v0

    :cond_12
    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, -0x40000000    # -2.0f

    mul-float/2addr v0, v2

    add-float/2addr v0, v6

    float-to-double v2, v0

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v0, v2

    div-float/2addr v0, v6

    sub-float v0, v1, v0

    goto :goto_11
.end method

.method static easeOut(F)F
    .registers 4

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 284
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 285
    sub-float v0, v2, v0

    .line 286
    mul-float v1, v0, v0

    mul-float/2addr v0, v1

    sub-float v0, v2, v0

    return v0
.end method

.method static font(I)Landroid/graphics/Typeface;
    .registers 2

    .prologue
    .line 171
    const/high16 v0, 0x41880000    # 17.0f

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Style;->font(IF)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method static font(IF)Landroid/graphics/Typeface;
    .registers 7

    .prologue
    const/4 v4, 0x1

    .line 179
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Symbols;->text(IF)Landroid/graphics/Typeface;

    move-result-object v0

    .line 180
    if-eqz v0, :cond_8

    .line 205
    :cond_7
    :goto_7
    return-object v0

    .line 181
    :cond_8
    sget-object v0, Ldev/flexy/controlcenter/Style;->ROBOTO_CACHE:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Typeface;

    .line 182
    if-nez v0, :cond_7

    .line 183
    sget-boolean v1, Ldev/flexy/controlcenter/Style;->robotoMissing:Z

    if-nez v1, :cond_43

    .line 185
    :try_start_16
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/fonts/Roboto-Regular.ttf"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_52

    .line 187
    new-instance v2, Landroid/graphics/Typeface$Builder;

    invoke-direct {v2, v1}, Landroid/graphics/Typeface$Builder;-><init>(Ljava/io/File;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\'wght\' "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/graphics/Typeface$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/Typeface$Builder;

    move-result-object v1

    .line 188
    invoke-virtual {v1}, Landroid/graphics/Typeface$Builder;->build()Landroid/graphics/Typeface;
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_42} :catch_56

    move-result-object v0

    .line 197
    :cond_43
    :goto_43
    if-nez v0, :cond_4c

    .line 199
    :try_start_45
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_4b} :catch_5f

    move-result-object v0

    .line 204
    :cond_4c
    :goto_4c
    sget-object v1, Ldev/flexy/controlcenter/Style;->ROBOTO_CACHE:Landroid/util/SparseArray;

    invoke-virtual {v1, p0, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_7

    .line 190
    :cond_52
    const/4 v1, 0x1

    :try_start_53
    sput-boolean v1, Ldev/flexy/controlcenter/Style;->robotoMissing:Z
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_55} :catch_56

    goto :goto_43

    .line 192
    :catch_56
    move-exception v1

    .line 193
    sput-boolean v4, Ldev/flexy/controlcenter/Style;->robotoMissing:Z

    .line 194
    const-string v2, "roboto"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_43

    .line 200
    :catch_5f
    move-exception v0

    .line 201
    const/16 v0, 0x258

    if-lt p0, v0, :cond_67

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_4c

    :cond_67
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_4c
.end method

.method static fontsChanged()V
    .registers 1

    .prologue
    .line 210
    sget-object v0, Ldev/flexy/controlcenter/Style;->ROBOTO_CACHE:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 211
    return-void
.end method

.method static mix(IIF)I
    .registers 12

    .prologue
    .line 270
    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_6

    .line 274
    :goto_5
    return p0

    .line 271
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_e

    move p0, p1

    goto :goto_5

    .line 272
    :cond_e
    ushr-int/lit8 v0, p0, 0x18

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v3, p0, 0xff

    .line 273
    ushr-int/lit8 v4, p1, 0x18

    shr-int/lit8 v5, p1, 0x10

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v6, p1, 0x8

    and-int/lit16 v6, v6, 0xff

    and-int/lit16 v7, p1, 0xff

    .line 274
    int-to-float v8, v0

    sub-int v0, v4, v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    add-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    int-to-float v4, v1

    sub-int v1, v5, v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    int-to-float v1, v2

    sub-int v2, v6, v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 275
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, v3

    sub-int v2, v7, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    or-int p0, v0, v1

    .line 274
    goto :goto_5
.end method

.method static onWhite(I)I
    .registers 1

    .prologue
    .line 129
    sparse-switch p0, :sswitch_data_10

    .line 137
    :goto_3
    return p0

    .line 131
    :sswitch_4
    const p0, -0xa95102

    goto :goto_3

    .line 133
    :sswitch_8
    const p0, -0xcf2ea8

    goto :goto_3

    .line 135
    :sswitch_c
    const p0, -0x5aca6

    goto :goto_3

    .line 129
    :sswitch_data_10
    .sparse-switch
        -0xff7701 -> :sswitch_4
        -0xcb38a7 -> :sswitch_8
        -0xc7c4 -> :sswitch_c
    .end sparse-switch
.end method

.method static onWhite(ILjava/lang/String;)I
    .registers 3

    .prologue
    .line 146
    const v0, -0xc7c4

    if-ne p0, v0, :cond_13

    if-eqz p1, :cond_13

    const-string v0, "record"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 147
    const v0, -0xc4d0

    .line 149
    :goto_12
    return v0

    :cond_13
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->onWhite(I)I

    move-result v0

    goto :goto_12
.end method

.method static stiffness(F)F
    .registers 5

    .prologue
    .line 297
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    double-to-float v0, v0

    .line 298
    mul-float/2addr v0, v0

    return v0
.end method

.method static text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;
    .registers 7

    .prologue
    .line 246
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 247
    const v0, 0x3f82ee6a

    mul-float/2addr v0, p2

    .line 248
    invoke-static {p3, v0}, Ldev/flexy/controlcenter/Style;->font(IF)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 249
    invoke-virtual {p0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 250
    invoke-virtual {p0, p4}, Landroid/text/TextPaint;->setColor(I)V

    .line 251
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 252
    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->tracking(F)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 253
    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 256
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->locale()Ljava/util/Locale;

    move-result-object v0

    .line 257
    invoke-virtual {p0}, Landroid/text/TextPaint;->getTextLocale()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setTextLocale(Ljava/util/Locale;)V

    .line 258
    :cond_36
    return-object p0
.end method

.method static tracking(F)F
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 229
    sget-object v0, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    aget v0, v0, v1

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_e

    sget-object v0, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    aget v0, v0, v1

    .line 236
    :goto_d
    return v0

    .line 230
    :cond_e
    const/4 v0, 0x1

    :goto_f
    sget-object v1, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    array-length v1, v1

    if-ge v0, v1, :cond_48

    .line 231
    sget-object v1, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    aget v1, v1, v0

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_45

    .line 232
    sget-object v1, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    sub-float v1, p0, v1

    sget-object v2, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    aget v2, v2, v0

    sget-object v3, Ldev/flexy/controlcenter/Style;->TRACK_AT:[F

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    sub-float/2addr v2, v3

    div-float/2addr v1, v2

    .line 233
    sget-object v2, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    add-int/lit8 v3, v0, -0x1

    aget v2, v2, v3

    sget-object v3, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    aget v3, v3, v0

    sget-object v4, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    add-int/lit8 v0, v0, -0x1

    aget v0, v4, v0

    sub-float v0, v3, v0

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    goto :goto_d

    .line 230
    :cond_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 236
    :cond_48
    sget-object v0, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    sget-object v1, Ldev/flexy/controlcenter/Style;->TRACK_EM:[F

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    goto :goto_d
.end method
