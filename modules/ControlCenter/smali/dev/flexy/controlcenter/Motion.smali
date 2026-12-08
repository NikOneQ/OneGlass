.class final Ldev/flexy/controlcenter/Motion;
.super Ljava/lang/Object;
.source "Motion.java"


# static fields
.field static final CONTENT_DAMPING:F = 0.8f

.field static final CONTENT_RESPONSE:F = 0.3f

.field private static final MAP:[[F

.field static final NAV_COMMIT_PT:F = 187.5f

.field static final NAV_DURATION:F = 0.35f

.field static final NAV_PROGRAM_DAMPING:F = 1.0f

.field static final NAV_RELEASE_DAMPING:F = 0.85f

.field static final NAV_RESPONSE:F = 0.3f

.field static final RUBBER:F = 0.55f

.field static final SEGMENT_RESPONSE:F = 0.25f

.field static final SHEET_DAMPING:F = 1.0f

.field static final SHEET_FAST_DAMPING:F = 0.8f

.field static final SHEET_FAST_SPEED_PT:F = 1000.0f

.field static final SHEET_MIN_SPEED_PT:F = 250.0f

.field static final SHEET_PROJECTION:F = 0.099f

.field static final SHEET_RESPONSE:F = 0.34414423f

.field static volatile legacy:Z


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 51
    const/4 v0, 0x4

    new-array v1, v0, [F

    fill-array-data v1, :array_36

    new-array v2, v0, [F

    fill-array-data v2, :array_42

    new-array v3, v0, [F

    fill-array-data v3, :array_4e

    new-array v4, v0, [F

    fill-array-data v4, :array_5a

    new-array v5, v0, [F

    fill-array-data v5, :array_66

    new-array v6, v0, [F

    fill-array-data v6, :array_72

    new-array v7, v0, [F

    fill-array-data v7, :array_7e

    new-array v8, v0, [F

    fill-array-data v8, :array_8a

    new-array v9, v0, [F

    fill-array-data v9, :array_96

    filled-new-array/range {v1 .. v9}, [[F

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Motion;->MAP:[[F

    return-void

    nop

    :array_36
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f4ccccd    # 0.8f
        0x3e4b75da
        0x3f800000    # 1.0f
    .end array-data

    :array_42
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f19999a    # 0.6f
        0x3e4b75da
        0x3f800000    # 1.0f
    .end array-data

    :array_4e
    .array-data 4
        0x3ed70a3d    # 0.42f
        0x3f51eb85    # 0.82f
        0x3e99999a    # 0.3f
        0x3f59999a    # 0.85f
    .end array-data

    :array_5a
    .array-data 4
        0x3ea3d70a    # 0.32f
        0x3f800000    # 1.0f
        0x3e99999a    # 0.3f
        0x3f800000    # 1.0f
    .end array-data

    :array_66
    .array-data 4
        0x3ee66666    # 0.45f
        0x3f3851ec    # 0.72f
        0x3eb033ac
        0x3f800000    # 1.0f
    .end array-data

    :array_72
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f266666    # 0.65f
        0x3f000000    # 0.5f
        0x3f333333    # 0.7f
    .end array-data

    :array_7e
    .array-data 4
        0x3ea3d70a    # 0.32f
        0x3f5c28f6    # 0.86f
        0x3e99999a    # 0.3f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_8a
    .array-data 4
        0x3ec28f5c    # 0.38f
        0x3f51eb85    # 0.82f
        0x3e99999a    # 0.3f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_96
    .array-data 4
        0x3e6b851f    # 0.23f
        0x3f51eb85    # 0.82f
        0x3e99999a    # 0.3f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    return-void
.end method

.method static closeDamping(F)F
    .registers 2

    .line 110
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_5

    goto :goto_8

    :cond_5
    const p0, 0x3f4ccccd    # 0.8f

    :goto_8
    return p0
.end method

.method static closeResponse(F)F
    .registers 2

    .line 106
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_5

    goto :goto_8

    :cond_5
    const p0, 0x3e99999a    # 0.3f

    :goto_8
    return p0
.end method

.method static damping(FF)F
    .registers 6

    .line 46
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    float-to-double v2, p1

    mul-double/2addr v2, v0

    invoke-static {p0}, Ldev/flexy/controlcenter/Motion;->stiffness(F)F

    move-result p0

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    mul-double/2addr v2, p0

    double-to-float p0, v2

    return p0
.end method

.method private static find(FF)I
    .registers 7

    .line 65
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Ldev/flexy/controlcenter/Motion;->MAP:[[F

    array-length v2, v2

    if-ge v1, v2, :cond_2d

    .line 66
    sget-object v2, Ldev/flexy/controlcenter/Motion;->MAP:[[F

    aget-object v2, v2, v1

    aget v2, v2, v0

    sub-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x38d1b717    # 1.0E-4f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2a

    sget-object v2, Ldev/flexy/controlcenter/Motion;->MAP:[[F

    aget-object v2, v2, v1

    const/4 v4, 0x1

    aget v2, v2, v4

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2a

    .line 67
    return v1

    .line 65
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 70
    :cond_2d
    const/4 p0, -0x1

    return p0
.end method

.method static reduced()Z
    .registers 1

    .line 87
    :try_start_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_7

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 88
    :catchall_7
    move-exception v0

    .line 89
    const/4 v0, 0x0

    return v0
.end method

.method static rowC()F
    .registers 4

    .line 121
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 122
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->rowK()F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v2

    double-to-float v0, v0

    return v0

    .line 124
    :cond_14
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_1c

    const v0, 0x4139999a    # 11.6f

    goto :goto_26

    :cond_1c
    const v0, 0x3e99999a    # 0.3f

    const v1, 0x3f4ccccd    # 0.8f

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Motion;->damping(FF)F

    move-result v0

    :goto_26
    return v0
.end method

.method static rowK()F
    .registers 1

    .line 117
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x42700000    # 60.0f

    goto :goto_e

    :cond_7
    const v0, 0x3e99999a    # 0.3f

    invoke-static {v0}, Ldev/flexy/controlcenter/Motion;->stiffness(F)F

    move-result v0

    :goto_e
    return v0
.end method

.method static rubber(FF)F
    .registers 4

    .line 141
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_6

    .line 142
    return v0

    .line 144
    :cond_6
    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    .line 145
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    .line 146
    mul-float/2addr v0, p1

    div-float/2addr p0, p1

    const p1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    add-float/2addr p0, p1

    div-float p0, p1, p0

    sub-float/2addr p1, p0

    mul-float/2addr v0, p1

    return v0
.end method

.method static segment(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 134
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v0, :cond_c

    .line 135
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {p0, v2, v0, v1}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 137
    :cond_c
    return-void
.end method

.method private static settle(DDD)D
    .registers 21

    .line 179
    move-wide v0, p0

    const-wide v2, 0x3f90624dd2f1a9fcL    # 0.016

    :goto_6
    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    cmpg-double v6, v2, v4

    if-gez v6, :cond_85

    .line 182
    const-wide v4, 0x3fefff2e48e8a71eL    # 0.9999

    cmpl-double v4, p2, v4

    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    if-ltz v4, :cond_43

    .line 183
    neg-double v7, v0

    mul-double/2addr v7, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    .line 184
    sub-double v9, p4, v0

    mul-double v11, v9, v2

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    add-double/2addr v11, v13

    mul-double v13, v11, v7

    .line 185
    mul-double/2addr v11, v0

    sub-double/2addr v9, v11

    mul-double/2addr v9, v7

    .line 186
    nop

    .line 197
    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v4, v7, v5

    if-gez v4, :cond_7e

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3fa999999999999aL    # 0.05

    cmpg-double v4, v4, v6

    if-gez v4, :cond_7e

    .line 198
    return-wide v2

    .line 187
    :cond_43
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    mul-double v9, p2, p2

    sub-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    mul-double/2addr v7, v0

    .line 188
    mul-double v9, p2, v0

    .line 189
    neg-double v11, v9

    mul-double/2addr v11, v2

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    .line 190
    mul-double v13, v7, v2

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    neg-double v4, v5

    sub-double v9, p4, v9

    div-double/2addr v9, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v9, v6

    add-double/2addr v4, v9

    mul-double/2addr v4, v11

    .line 191
    nop

    .line 192
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3f50624dd2f1a9fcL    # 0.001

    cmpg-double v4, v4, v6

    if-gez v4, :cond_7e

    const-wide v4, 0x3f60624dd2f1a9fcL    # 0.002

    cmpg-double v4, v11, v4

    if-gez v4, :cond_7e

    .line 193
    return-wide v2

    .line 179
    :cond_7e
    const-wide v4, 0x3f70624dd2f1a9fcL    # 0.004

    add-double/2addr v2, v4

    goto :goto_6

    .line 201
    :cond_85
    return-wide v4
.end method

.method static spring(Landroid/animation/ValueAnimator;FFF)V
    .registers 15

    .line 154
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p1

    div-double/2addr v0, v2

    .line 155
    const-wide/16 v2, 0x0

    float-to-double p1, p2

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    .line 156
    float-to-double v8, p3

    move-wide v4, v0

    move-wide v6, p1

    invoke-static/range {v4 .. v9}, Ldev/flexy/controlcenter/Motion;->settle(DDD)D

    move-result-wide v2

    .line 157
    double-to-float v5, v2

    .line 158
    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v6, 0x10

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 159
    new-instance v2, Ldev/flexy/controlcenter/Motion$1;

    move-object v4, v2

    move v6, p3

    move-wide v7, p1

    move-wide v9, v0

    invoke-direct/range {v4 .. v10}, Ldev/flexy/controlcenter/Motion$1;-><init>(FFDD)V

    invoke-virtual {p0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 176
    return-void
.end method

.method static springDamping(FF)F
    .registers 3

    .line 94
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 95
    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 97
    :cond_9
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_e

    .line 98
    return p1

    .line 100
    :cond_e
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Motion;->find(FF)I

    move-result p0

    .line 101
    if-gez p0, :cond_15

    goto :goto_1c

    :cond_15
    sget-object p1, Ldev/flexy/controlcenter/Motion;->MAP:[[F

    aget-object p0, p1, p0

    const/4 p1, 0x3

    aget p1, p0, p1

    :goto_1c
    return p1
.end method

.method static springResponse(FF)F
    .registers 3

    .line 74
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_5

    .line 75
    return p0

    .line 77
    :cond_5
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Motion;->find(FF)I

    move-result p1

    .line 78
    if-gez p1, :cond_c

    goto :goto_13

    :cond_c
    sget-object p0, Ldev/flexy/controlcenter/Motion;->MAP:[[F

    aget-object p0, p0, p1

    const/4 p1, 0x2

    aget p0, p0, p1

    :goto_13
    return p0
.end method

.method static stiffness(F)F
    .registers 5

    .line 41
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    .line 42
    mul-double/2addr v0, v0

    double-to-float p0, v0

    return p0
.end method

.method static tileDelay()F
    .registers 1

    .line 129
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x42480000    # 50.0f

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method
