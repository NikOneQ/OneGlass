.class Ldev/flexy/controlcenter/ToggleCard;
.super Ldev/flexy/controlcenter/Panel;
.source "ToggleCard.java"


# static fields
.field private static final BODY:F = 268.0f

.field private static final SWITCH_Y:F = 226.0f


# instance fields
.field private accent:I

.field private colorFill:Z

.field private final disc:Landroid/graphics/RectF;

.field private final discPress:Ldev/flexy/controlcenter/Glass$Spring;

.field private downDisc:Z

.field private downRow:Z

.field private downSw:Z

.field private glyphOff:Ljava/lang/String;

.field private glyphOn:Ljava/lang/String;

.field private k:F

.field private final row:Landroid/graphics/RectF;

.field private settings:Ljava/lang/Runnable;

.field private settingsLabel:Ljava/lang/String;

.field private state:Ldev/flexy/controlcenter/Fn$Bool;

.field private stateT:F

.field private stateText:Ldev/flexy/controlcenter/Fn$Str;

.field private final sw:Ldev/flexy/controlcenter/LiquidToggle;

.field private title:Ljava/lang/String;

.field private toggle:Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 5

    .prologue
    .line 54
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 29
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->title:Ljava/lang/String;

    .line 30
    const-string v0, "circle"

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->glyphOff:Ljava/lang/String;

    .line 31
    const-string v0, "circle.fill"

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->glyphOn:Ljava/lang/String;

    .line 32
    invoke-static {}, Ldev/flexy/controlcenter/ToggleCard$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->state:Ldev/flexy/controlcenter/Fn$Bool;

    .line 34
    const v0, -0xff7701

    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->accent:I

    .line 39
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    .line 40
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    .line 42
    new-instance v0, Ldev/flexy/controlcenter/LiquidToggle;

    invoke-direct {v0}, Ldev/flexy/controlcenter/LiquidToggle;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    .line 47
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f333333    # 0.7f

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3b03126f    # 0.002f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->discPress:Ldev/flexy/controlcenter/Glass$Spring;

    .line 51
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    .line 138
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    .line 55
    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    iput-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->look:Ldev/flexy/controlcenter/Glass$Look;

    .line 56
    return-void
.end method

.method private heightPt()F
    .registers 2

    .prologue
    .line 116
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->settings:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    const/high16 v0, 0x439f0000    # 318.0f

    :goto_6
    return v0

    :cond_7
    const/high16 v0, 0x43860000    # 268.0f

    goto :goto_6
.end method

.method private isOn()Z
    .registers 2

    .prologue
    .line 202
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->state:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v0}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_7

    move-result v0

    .line 204
    :goto_6
    return v0

    .line 203
    :catch_7
    move-exception v0

    .line 204
    const/4 v0, 0x0

    goto :goto_6
.end method

.method static synthetic lambda$new$0()Z
    .registers 1

    .prologue
    .line 32
    const/4 v0, 0x0

    return v0
.end method

.method private runToggle()V
    .registers 3

    .prologue
    .line 209
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->toggle:Ljava/lang/Runnable;

    if-nez v0, :cond_5

    .line 216
    :goto_4
    return-void

    .line 211
    :cond_5
    :try_start_5
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->toggle:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_a} :catch_e

    .line 215
    :goto_a
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    goto :goto_4

    .line 212
    :catch_e
    move-exception v0

    .line 213
    const-string v1, "card toggle"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a
.end method

.method private switchTouch(Ldev/flexy/controlcenter/CCView;IFF)Z
    .registers 12

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 221
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    sub-float v2, p3, v2

    .line 222
    iget-object v3, p0, Ldev/flexy/controlcenter/ToggleCard;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    sub-float v3, p4, v3

    .line 223
    if-nez p2, :cond_3d

    .line 224
    iget-object v4, p0, Ldev/flexy/controlcenter/ToggleCard;->toggle:Ljava/lang/Runnable;

    if-eqz v4, :cond_3b

    iget-object v4, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v4, v2, v3}, Ldev/flexy/controlcenter/LiquidToggle;->hit(FF)Z

    move-result v3

    if-eqz v3, :cond_3b

    :goto_2a
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ToggleCard;->downSw:Z

    .line 225
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ToggleCard;->downSw:Z

    if-eqz v0, :cond_38

    .line 226
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/LiquidToggle;->down(F)V

    .line 227
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 229
    :cond_38
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ToggleCard;->downSw:Z

    .line 251
    :cond_3a
    :goto_3a
    return v1

    :cond_3b
    move v0, v1

    .line 224
    goto :goto_2a

    .line 231
    :cond_3d
    iget-boolean v4, p0, Ldev/flexy/controlcenter/ToggleCard;->downSw:Z

    if-eqz v4, :cond_3a

    .line 232
    packed-switch p2, :pswitch_data_80

    .line 250
    :cond_44
    :goto_44
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    move v1, v0

    .line 251
    goto :goto_3a

    .line 234
    :pswitch_49
    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    mul-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Ldev/flexy/controlcenter/LiquidToggle;->move(FF)V

    goto :goto_44

    .line 237
    :pswitch_56
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ToggleCard;->downSw:Z

    .line 238
    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->isOn()Z

    move-result v4

    .line 239
    iget-object v5, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    iget-object v6, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v6, v2, v3}, Ldev/flexy/controlcenter/LiquidToggle;->hit(FF)Z

    move-result v2

    invoke-virtual {v5, v4, v2}, Ldev/flexy/controlcenter/LiquidToggle;->up(ZZ)I

    move-result v2

    .line 240
    if-ltz v2, :cond_44

    if-ne v2, v0, :cond_6d

    move v1, v0

    :cond_6d
    if-eq v1, v4, :cond_44

    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->runToggle()V

    goto :goto_44

    .line 244
    :pswitch_73
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ToggleCard;->downSw:Z

    .line 245
    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->isOn()Z

    move-result v2

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/LiquidToggle;->cancel(Z)V

    goto :goto_44

    .line 232
    nop

    :pswitch_data_80
    .packed-switch 0x1
        :pswitch_56
        :pswitch_49
        :pswitch_73
    .end packed-switch
.end method


# virtual methods
.method accent(IZ)Ldev/flexy/controlcenter/ToggleCard;
    .registers 3

    .prologue
    .line 94
    iput p1, p0, Ldev/flexy/controlcenter/ToggleCard;->accent:I

    .line 95
    iput-boolean p2, p0, Ldev/flexy/controlcenter/ToggleCard;->colorFill:Z

    .line 96
    return-object p0
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 20

    .prologue
    .line 157
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    mul-float v13, v3, v4

    .line 158
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sub-float v12, v3, v4

    .line 159
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float v14, v3, v4

    .line 160
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v15

    .line 161
    move-object/from16 v0, p1

    invoke-virtual {v0, v12, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 162
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 163
    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3d75c28f    # 0.06f

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleCard;->discPress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v4, v5

    add-float v10, v3, v4

    .line 164
    const/high16 v3, 0x42200000    # 40.0f

    mul-float/2addr v3, v13

    mul-float v7, v3, v10

    .line 165
    move-object/from16 v0, p0

    iget-boolean v3, v0, Ldev/flexy/controlcenter/ToggleCard;->colorFill:Z

    if-eqz v3, :cond_1c3

    const v3, 0x1fffffff

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->accent:I

    invoke-static {v3, v4, v11}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v3

    .line 167
    :goto_60
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    invoke-virtual/range {v3 .. v8}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 168
    move-object/from16 v0, p0

    iget-boolean v3, v0, Ldev/flexy/controlcenter/ToggleCard;->colorFill:Z

    if-eqz v3, :cond_1cf

    const/4 v9, -0x1

    .line 172
    :goto_84
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ToggleCard;->glyphOff:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleCard;->glyphOn:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    mul-float v3, v13, v10

    const v8, 0x3f9c71c7

    mul-float/2addr v8, v3

    move-object/from16 v3, p1

    move/from16 v10, p3

    invoke-static/range {v3 .. v11}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 174
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    .line 175
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleCard;->title:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43200000    # 160.0f

    mul-float/2addr v4, v13

    add-float v7, v3, v4

    const/high16 v3, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    mul-float v8, v3, v4

    const/16 v9, 0x258

    const/4 v3, -0x1

    .line 176
    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    .line 175
    invoke-virtual/range {v3 .. v10}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 177
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->stateText:Ldev/flexy/controlcenter/Fn$Str;

    if-eqz v3, :cond_1e2

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->stateText:Ldev/flexy/controlcenter/Fn$Str;

    invoke-interface {v3}, Ldev/flexy/controlcenter/Fn$Str;->get()Ljava/lang/String;

    move-result-object v5

    .line 178
    :goto_e6
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43380000    # 184.0f

    mul-float/2addr v4, v13

    add-float v7, v3, v4

    const/high16 v3, 0x41700000    # 15.0f

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    mul-float v8, v3, v4

    const/16 v9, 0x190

    const v3, -0x66000001

    .line 179
    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    .line 178
    invoke-virtual/range {v3 .. v10}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 181
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x43620000    # 226.0f

    mul-float/2addr v5, v13

    add-float/2addr v4, v5

    invoke-virtual {v3, v6, v4, v13}, Ldev/flexy/controlcenter/LiquidToggle;->layoutCentered(FFF)V

    .line 182
    move-object/from16 v0, p2

    invoke-virtual {v0, v12, v14}, Ldev/flexy/controlcenter/CCView;->glassTranslate(FF)V

    .line 184
    :try_start_121
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual {v3, v0, v1, v2}, Ldev/flexy/controlcenter/LiquidToggle;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_12e
    .catchall {:try_start_121 .. :try_end_12e} :catchall_1f0

    .line 186
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->glassTranslateEnd()V

    .line 188
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->settings:Ljava/lang/Runnable;

    if-eqz v3, :cond_1bd

    .line 189
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v4, v13

    add-float v8, v3, v4

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float v9, v3, v4

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v4, v13

    sub-float v10, v3, v4

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x3f000000    # 0.5f

    add-float v11, v3, v4

    const v3, 0x26ffffff

    .line 190
    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v12

    move-object/from16 v7, p1

    .line 189
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 191
    move-object/from16 v0, p0

    iget-boolean v3, v0, Ldev/flexy/controlcenter/ToggleCard;->downRow:Z

    if-eqz v3, :cond_194

    .line 192
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    const/high16 v3, 0x41800000    # 16.0f

    mul-float v10, v3, v13

    const v3, 0x1fffffff

    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v11

    const/4 v12, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v12}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 194
    :cond_194
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleCard;->settingsLabel:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v13

    add-float v7, v3, v4

    const/high16 v3, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    mul-float v8, v3, v4

    const/16 v9, 0x190

    const/4 v3, -0x1

    .line 195
    move/from16 v0, p3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    .line 194
    invoke-virtual/range {v3 .. v10}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 197
    :cond_1bd
    move-object/from16 v0, p1

    invoke-virtual {v0, v15}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 198
    return-void

    .line 166
    :cond_1c3
    const v3, 0x1fffffff

    const v4, -0x7000001

    invoke-static {v3, v4, v11}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v3

    goto/16 :goto_60

    .line 168
    :cond_1cf
    const/4 v3, -0x1

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/ToggleCard;->accent:I

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleCard;->glyphOn:Ljava/lang/String;

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/Style;->onWhite(ILjava/lang/String;)I

    move-result v4

    invoke-static {v3, v4, v11}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v9

    goto/16 :goto_84

    .line 177
    :cond_1e2
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ToggleCard;->state:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v3}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z

    move-result v3

    invoke-static {v3}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_e6

    .line 186
    :catchall_1f0
    move-exception v3

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->glassTranslateEnd()V

    .line 187
    throw v3
.end method

.method bridge synthetic from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;
    .registers 4

    .prologue
    .line 28
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/ToggleCard;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/ToggleCard;

    move-result-object v0

    return-object v0
.end method

.method from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 3

    .prologue
    .line 60
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;

    .line 61
    return-object p0
.end method

.method bridge synthetic fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/Panel;
    .registers 5

    .prologue
    .line 28
    invoke-virtual {p0, p1, p2, p3}, Ldev/flexy/controlcenter/ToggleCard;->fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/ToggleCard;

    move-result-object v0

    return-object v0
.end method

.method fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 4

    .prologue
    .line 66
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/Panel;->fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/Panel;

    .line 67
    return-object p0
.end method

.method glyphs(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 3

    .prologue
    .line 76
    iput-object p1, p0, Ldev/flexy/controlcenter/ToggleCard;->glyphOff:Ljava/lang/String;

    .line 77
    iput-object p2, p0, Ldev/flexy/controlcenter/ToggleCard;->glyphOn:Ljava/lang/String;

    .line 78
    return-object p0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 10

    .prologue
    const/high16 v1, 0x43700000    # 240.0f

    const/high16 v7, 0x42200000    # 40.0f

    .line 123
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 124
    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->heightPt()F

    move-result v0

    invoke-virtual {p0, p1, v1, v0}, Ldev/flexy/controlcenter/ToggleCard;->fitOnScreen(Ldev/flexy/controlcenter/CCView;FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    .line 129
    :goto_14
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    mul-float/2addr v0, v1

    .line 130
    const/high16 v1, 0x41f00000    # 30.0f

    mul-float/2addr v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/ToggleCard;->toRadius:F

    .line 131
    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 132
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42a40000    # 82.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 133
    iget-object v3, p0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    mul-float v4, v7, v0

    sub-float v4, v1, v4

    mul-float v5, v7, v0

    sub-float v5, v2, v5

    mul-float v6, v7, v0

    add-float/2addr v1, v6

    mul-float v6, v7, v0

    add-float/2addr v2, v6

    invoke-virtual {v3, v4, v5, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 134
    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43860000    # 268.0f

    mul-float/2addr v0, v4

    add-float/2addr v0, v3

    iget-object v3, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Ldev/flexy/controlcenter/ToggleCard;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 135
    return-void

    .line 126
    :cond_5b
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->k:F

    .line 127
    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->heightPt()F

    move-result v0

    invoke-virtual {p0, p1, v1, v0}, Ldev/flexy/controlcenter/ToggleCard;->centerOnScreen(Ldev/flexy/controlcenter/CCView;FF)V

    goto :goto_14
.end method

.method onToggle(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 2

    .prologue
    .line 100
    iput-object p1, p0, Ldev/flexy/controlcenter/ToggleCard;->toggle:Ljava/lang/Runnable;

    .line 101
    return-object p0
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 9

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 256
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    invoke-direct {p0, p1, v2, p3, p4}, Ldev/flexy/controlcenter/ToggleCard;->switchTouch(Ldev/flexy/controlcenter/CCView;IFF)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 286
    :goto_c
    return-void

    .line 257
    :cond_d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_92

    :pswitch_14
    goto :goto_c

    .line 259
    :pswitch_15
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    invoke-virtual {v2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    iput-boolean v2, p0, Ldev/flexy/controlcenter/ToggleCard;->downDisc:Z

    .line 260
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->settings:Ljava/lang/Runnable;

    if-eqz v2, :cond_40

    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    invoke-virtual {v2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_40

    :goto_29
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ToggleCard;->downRow:Z

    .line 261
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ToggleCard;->downDisc:Z

    if-eqz v0, :cond_3c

    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->discPress:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e4ccccd    # 0.2f

    const v3, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 262
    :cond_3c
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_c

    :cond_40
    move v0, v1

    .line 260
    goto :goto_29

    .line 265
    :pswitch_42
    iget-boolean v2, p0, Ldev/flexy/controlcenter/ToggleCard;->downDisc:Z

    if-eqz v2, :cond_76

    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->disc:Landroid/graphics/RectF;

    invoke-virtual {v2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_76

    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->toggle:Ljava/lang/Runnable;

    if-eqz v2, :cond_76

    .line 266
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->isOn()Z

    move-result v3

    if-nez v3, :cond_74

    :goto_5a
    invoke-virtual {v2, v0}, Ldev/flexy/controlcenter/LiquidToggle;->flip(Z)V

    .line 267
    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->runToggle()V

    .line 278
    :cond_60
    :goto_60
    :pswitch_60
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ToggleCard;->downDisc:Z

    .line 279
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ToggleCard;->downRow:Z

    .line 280
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->discPress:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 281
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_c

    :cond_74
    move v0, v1

    .line 266
    goto :goto_5a

    .line 268
    :cond_76
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ToggleCard;->downRow:Z

    if-eqz v0, :cond_60

    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->row:Landroid/graphics/RectF;

    invoke-virtual {v0, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 269
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/ToggleCard;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 271
    :try_start_85
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->settings:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_8a} :catch_8b

    goto :goto_60

    .line 272
    :catch_8b
    move-exception v0

    .line 273
    const-string v2, "card settings"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_60

    .line 257
    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_15
        :pswitch_42
        :pswitch_14
        :pswitch_60
    .end packed-switch
.end method

.method settings(Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 3

    .prologue
    .line 105
    iput-object p1, p0, Ldev/flexy/controlcenter/ToggleCard;->settingsLabel:Ljava/lang/String;

    .line 106
    iput-object p2, p0, Ldev/flexy/controlcenter/ToggleCard;->settings:Ljava/lang/Runnable;

    .line 107
    return-object p0
.end method

.method show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 2

    .prologue
    .line 111
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V

    .line 112
    return-object p0
.end method

.method state(Ldev/flexy/controlcenter/Fn$Bool;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 2

    .prologue
    .line 82
    iput-object p1, p0, Ldev/flexy/controlcenter/ToggleCard;->state:Ldev/flexy/controlcenter/Fn$Bool;

    .line 83
    return-object p0
.end method

.method stateText(Ldev/flexy/controlcenter/Fn$Str;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 2

    .prologue
    .line 88
    iput-object p1, p0, Ldev/flexy/controlcenter/ToggleCard;->stateText:Ldev/flexy/controlcenter/Fn$Str;

    .line 89
    return-object p0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 142
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v0

    .line 143
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->discPress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v2, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v2

    or-int/2addr v0, v2

    .line 144
    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleCard;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-direct {p0}, Ldev/flexy/controlcenter/ToggleCard;->isOn()Z

    move-result v3

    invoke-virtual {v2, p2, v3}, Ldev/flexy/controlcenter/LiquidToggle;->step(FZ)Z

    move-result v2

    or-int/2addr v2, v0

    .line 145
    iget-object v0, p0, Ldev/flexy/controlcenter/ToggleCard;->state:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v0}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z

    move-result v0

    if-eqz v0, :cond_45

    const/high16 v0, 0x3f800000    # 1.0f

    .line 146
    :goto_21
    iget v3, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    cmpg-float v1, v3, v1

    if-gez v1, :cond_29

    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    .line 147
    :cond_29
    iget v1, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_50

    .line 148
    const v1, 0x3e3851ec    # 0.18f

    div-float v1, p2, v1

    .line 149
    iget v2, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    cmpg-float v2, v2, v0

    if-gez v2, :cond_47

    iget v2, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_41
    iput v0, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    .line 150
    const/4 v0, 0x1

    .line 152
    :goto_44
    return v0

    :cond_45
    move v0, v1

    .line 145
    goto :goto_21

    .line 149
    :cond_47
    iget v2, p0, Ldev/flexy/controlcenter/ToggleCard;->stateT:F

    sub-float v1, v2, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_41

    :cond_50
    move v0, v2

    goto :goto_44
.end method

.method title(Ljava/lang/String;)Ldev/flexy/controlcenter/ToggleCard;
    .registers 2

    .prologue
    .line 71
    iput-object p1, p0, Ldev/flexy/controlcenter/ToggleCard;->title:Ljava/lang/String;

    .line 72
    return-object p0
.end method
