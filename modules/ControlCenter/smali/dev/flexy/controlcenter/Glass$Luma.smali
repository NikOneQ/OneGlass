.class final Ldev/flexy/controlcenter/Glass$Luma;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Glass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Luma"
.end annotation


# static fields
.field static final CELL:I = 0x6


# instance fields
.field final h:I

.field final perPx:F

.field final sat:[F

.field final w:I


# direct methods
.method private constructor <init>(IIF[F)V
    .registers 5

    .prologue
    .line 2745
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2746
    iput p1, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    .line 2747
    iput p2, p0, Ldev/flexy/controlcenter/Glass$Luma;->h:I

    .line 2748
    iput p3, p0, Ldev/flexy/controlcenter/Glass$Luma;->perPx:F

    .line 2749
    iput-object p4, p0, Ldev/flexy/controlcenter/Glass$Luma;->sat:[F

    .line 2750
    return-void
.end method

.method private at(FF)F
    .registers 12

    .prologue
    const/4 v2, 0x0

    .line 2807
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    int-to-float v0, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 2808
    iget v1, p0, Ldev/flexy/controlcenter/Glass$Luma;->h:I

    int-to-float v1, v1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 2809
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    add-int/lit8 v2, v2, -0x1

    float-to-int v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2810
    iget v3, p0, Ldev/flexy/controlcenter/Glass$Luma;->h:I

    add-int/lit8 v3, v3, -0x1

    float-to-int v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 2811
    int-to-float v4, v2

    sub-float/2addr v0, v4

    .line 2812
    int-to-float v4, v3

    sub-float/2addr v1, v4

    .line 2813
    iget v4, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    add-int/lit8 v4, v4, 0x1

    .line 2814
    iget-object v5, p0, Ldev/flexy/controlcenter/Glass$Luma;->sat:[F

    mul-int v6, v3, v4

    add-int/2addr v6, v2

    aget v5, v5, v6

    .line 2815
    iget-object v6, p0, Ldev/flexy/controlcenter/Glass$Luma;->sat:[F

    mul-int v7, v3, v4

    add-int/2addr v7, v2

    add-int/lit8 v7, v7, 0x1

    aget v6, v6, v7

    .line 2816
    iget-object v7, p0, Ldev/flexy/controlcenter/Glass$Luma;->sat:[F

    add-int/lit8 v8, v3, 0x1

    mul-int/2addr v8, v4

    add-int/2addr v8, v2

    aget v7, v7, v8

    .line 2817
    iget-object v8, p0, Ldev/flexy/controlcenter/Glass$Luma;->sat:[F

    add-int/lit8 v3, v3, 0x1

    mul-int/2addr v3, v4

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    aget v2, v8, v2

    .line 2818
    sub-float v3, v6, v5

    mul-float/2addr v3, v0

    add-float/2addr v3, v5

    sub-float v4, v7, v5

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    sub-float v4, v5, v6

    sub-float/2addr v4, v7

    add-float/2addr v2, v4

    mul-float/2addr v0, v2

    mul-float/2addr v0, v1

    add-float/2addr v0, v3

    return v0
.end method

.method static of(Landroid/graphics/Bitmap;F)Ldev/flexy/controlcenter/Glass$Luma;
    .registers 19

    .prologue
    .line 2758
    const/4 v2, 0x0

    .line 2760
    if-eqz p0, :cond_e

    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->isRecycled()Z
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_f6
    .catchall {:try_start_3 .. :try_end_6} :catchall_104

    move-result v1

    if-nez v1, :cond_e

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-gtz v1, :cond_15

    :cond_e
    const/4 v1, 0x0

    .line 2801
    if-eqz v2, :cond_14

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 2799
    :cond_14
    :goto_14
    return-object v1

    .line 2761
    :cond_15
    :try_start_15
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v3, :cond_114

    .line 2763
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_25} :catch_f6
    .catchall {:try_start_15 .. :try_end_25} :catchall_104

    move-result-object v2

    .line 2764
    if-nez v2, :cond_2f

    const/4 v1, 0x0

    .line 2801
    if-eqz v2, :cond_14

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_14

    :cond_2f
    move-object v9, v2

    move-object v1, v2

    .line 2767
    :goto_31
    :try_start_31
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 2768
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 2769
    add-int/lit8 v2, v4, 0x6

    add-int/lit8 v2, v2, -0x1

    div-int/lit8 v11, v2, 0x6

    .line 2770
    add-int/lit8 v2, v10, 0x6

    add-int/lit8 v2, v2, -0x1

    div-int/lit8 v12, v2, 0x6
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_45} :catch_111
    .catchall {:try_start_31 .. :try_end_45} :catchall_10c

    .line 2771
    const/4 v2, 0x1

    if-lt v11, v2, :cond_4b

    const/4 v2, 0x1

    if-ge v12, v2, :cond_52

    :cond_4b
    const/4 v1, 0x0

    .line 2801
    if-eqz v9, :cond_14

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_14

    .line 2772
    :cond_52
    mul-int v2, v11, v12

    :try_start_54
    new-array v13, v2, [F

    .line 2773
    mul-int v2, v11, v12

    new-array v14, v2, [I

    .line 2774
    new-array v2, v4, [I

    .line 2775
    const/4 v6, 0x0

    :goto_5d
    if-ge v6, v10, :cond_a7

    .line 2776
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x1

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 2777
    div-int/lit8 v3, v6, 0x6

    mul-int v5, v3, v11

    .line 2778
    const/4 v3, 0x0

    :goto_6b
    if-ge v3, v4, :cond_a4

    .line 2779
    aget v7, v2, v3

    .line 2780
    const v8, 0x3e59b3d0    # 0.2126f

    shr-int/lit8 v15, v7, 0x10

    and-int/lit16 v15, v15, 0xff

    int-to-float v15, v15

    mul-float/2addr v8, v15

    const v15, 0x3f371759    # 0.7152f

    shr-int/lit8 v16, v7, 0x8

    move/from16 v0, v16

    and-int/lit16 v0, v0, 0xff

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v16, v0

    mul-float v15, v15, v16

    add-float/2addr v8, v15

    const v15, 0x3d93dd98    # 0.0722f

    and-int/lit16 v7, v7, 0xff

    int-to-float v7, v7

    mul-float/2addr v7, v15

    add-float/2addr v7, v8

    .line 2782
    div-int/lit8 v8, v3, 0x6

    add-int/2addr v8, v5

    .line 2783
    aget v15, v13, v8

    add-float/2addr v7, v15

    aput v7, v13, v8

    .line 2784
    aget v7, v14, v8

    add-int/lit8 v7, v7, 0x1

    aput v7, v14, v8

    .line 2778
    add-int/lit8 v3, v3, 0x1

    goto :goto_6b

    .line 2775
    :cond_a4
    add-int/lit8 v6, v6, 0x1

    goto :goto_5d

    .line 2787
    :cond_a7
    add-int/lit8 v1, v11, 0x1

    add-int/lit8 v2, v12, 0x1

    mul-int/2addr v1, v2

    new-array v5, v1, [F

    .line 2788
    const/4 v1, 0x0

    move v4, v1

    :goto_b0
    if-ge v4, v12, :cond_e6

    .line 2789
    const/4 v3, 0x0

    .line 2790
    const/4 v1, 0x0

    move v2, v1

    :goto_b5
    if-ge v2, v11, :cond_e2

    .line 2791
    mul-int v1, v4, v11

    add-int/2addr v1, v2

    .line 2792
    aget v6, v14, v1

    if-lez v6, :cond_e0

    aget v6, v13, v1

    aget v1, v14, v1

    int-to-float v1, v1

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v1, v7

    div-float v1, v6, v1

    :goto_c8
    add-float/2addr v3, v1

    .line 2793
    add-int/lit8 v1, v4, 0x1

    add-int/lit8 v6, v11, 0x1

    mul-int/2addr v1, v6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v6, v11, 0x1

    mul-int/2addr v6, v4

    add-int/2addr v6, v2

    add-int/lit8 v6, v6, 0x1

    aget v6, v5, v6

    add-float/2addr v6, v3

    aput v6, v5, v1

    .line 2790
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_b5

    .line 2792
    :cond_e0
    const/4 v1, 0x0

    goto :goto_c8

    .line 2788
    :cond_e2
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_b0

    .line 2796
    :cond_e6
    new-instance v1, Ldev/flexy/controlcenter/Glass$Luma;

    const/high16 v2, 0x40c00000    # 6.0f

    div-float v2, p1, v2

    invoke-direct {v1, v11, v12, v2, v5}, Ldev/flexy/controlcenter/Glass$Luma;-><init>(IIF[F)V
    :try_end_ef
    .catch Ljava/lang/Throwable; {:try_start_54 .. :try_end_ef} :catch_111
    .catchall {:try_start_54 .. :try_end_ef} :catchall_10c

    .line 2801
    if-eqz v9, :cond_14

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_14

    .line 2797
    :catch_f6
    move-exception v1

    .line 2798
    :goto_f7
    :try_start_f7
    const-string v3, "glass luma"

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_fc
    .catchall {:try_start_f7 .. :try_end_fc} :catchall_10e

    .line 2799
    const/4 v1, 0x0

    .line 2801
    if-eqz v2, :cond_14

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_14

    :catchall_104
    move-exception v1

    move-object v9, v2

    :goto_106
    if-eqz v9, :cond_10b

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 2802
    :cond_10b
    throw v1

    .line 2801
    :catchall_10c
    move-exception v1

    goto :goto_106

    :catchall_10e
    move-exception v1

    move-object v9, v2

    goto :goto_106

    .line 2797
    :catch_111
    move-exception v1

    move-object v2, v9

    goto :goto_f7

    :cond_114
    move-object v9, v2

    move-object/from16 v1, p0

    goto/16 :goto_31
.end method


# virtual methods
.method mean(FFFF)F
    .registers 15

    .prologue
    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v7, 0x3e800000    # 0.25f

    const/4 v6, 0x0

    .line 2823
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    int-to-float v0, v0

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p0, Ldev/flexy/controlcenter/Glass$Luma;->perPx:F

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 2824
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    int-to-float v0, v0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget v2, p0, Ldev/flexy/controlcenter/Glass$Luma;->perPx:F

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2825
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Luma;->h:I

    int-to-float v0, v0

    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v4, p0, Ldev/flexy/controlcenter/Glass$Luma;->perPx:F

    mul-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 2826
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Luma;->h:I

    int-to-float v0, v0

    invoke-static {p2, p4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v5, p0, Ldev/flexy/controlcenter/Glass$Luma;->perPx:F

    mul-float/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 2828
    sub-float v4, v2, v3

    cmpg-float v4, v4, v8

    if-gez v4, :cond_65

    .line 2829
    add-float/2addr v2, v3

    div-float/2addr v2, v9

    .line 2830
    sub-float v3, v2, v7

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 2831
    iget v4, p0, Ldev/flexy/controlcenter/Glass$Luma;->w:I

    int-to-float v4, v4

    add-float/2addr v2, v7

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2833
    :cond_65
    sub-float v4, v0, v1

    cmpg-float v4, v4, v8

    if-gez v4, :cond_7b

    .line 2834
    add-float/2addr v0, v1

    div-float/2addr v0, v9

    .line 2835
    sub-float v1, v0, v7

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 2836
    iget v4, p0, Ldev/flexy/controlcenter/Glass$Luma;->h:I

    int-to-float v4, v4

    add-float/2addr v0, v7

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2838
    :cond_7b
    sub-float v4, v2, v3

    sub-float v5, v0, v1

    mul-float/2addr v4, v5

    .line 2839
    const v5, 0x38d1b717    # 1.0E-4f

    cmpl-float v5, v4, v5

    if-gtz v5, :cond_8a

    const/high16 v0, -0x40800000    # -1.0f

    .line 2841
    :goto_89
    return v0

    .line 2840
    :cond_8a
    invoke-direct {p0, v2, v0}, Ldev/flexy/controlcenter/Glass$Luma;->at(FF)F

    move-result v5

    invoke-direct {p0, v3, v0}, Ldev/flexy/controlcenter/Glass$Luma;->at(FF)F

    move-result v0

    sub-float v0, v5, v0

    invoke-direct {p0, v2, v1}, Ldev/flexy/controlcenter/Glass$Luma;->at(FF)F

    move-result v2

    sub-float/2addr v0, v2

    invoke-direct {p0, v3, v1}, Ldev/flexy/controlcenter/Glass$Luma;->at(FF)F

    move-result v1

    add-float/2addr v0, v1

    div-float/2addr v0, v4

    .line 2841
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_89
.end method
