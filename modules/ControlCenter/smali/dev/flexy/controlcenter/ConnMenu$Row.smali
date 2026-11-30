.class final Ldev/flexy/controlcenter/ConnMenu$Row;
.super Ljava/lang/Object;
.source "ConnMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/ConnMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Row"
.end annotation


# instance fields
.field action:Ljava/lang/Runnable;

.field checkLeft:Z

.field checkRight:Z

.field checked:Z

.field enabled:Z

.field glyph:Ljava/lang/String;

.field height:F

.field kind:I

.field line1:Ljava/lang/String;

.field line2:Ljava/lang/String;

.field lock:Z

.field oneLine:Z

.field stays:Z

.field subtitle:Ljava/lang/String;

.field sw:Ldev/flexy/controlcenter/LiquidToggle;

.field switchOn:Ldev/flexy/controlcenter/Fn$Bool;

.field title:Ljava/lang/String;

.field top:F

.field trailText:Ljava/lang/String;

.field wifiLevel:I


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput v1, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    .line 126
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    .line 128
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    return-void
.end method


# virtual methods
.method heightPt(Z)F
    .registers 4

    .prologue
    .line 139
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->line2:Ljava/lang/String;

    if-eqz v0, :cond_15

    const/high16 v0, 0x41b00000    # 22.0f

    .line 140
    :goto_6
    iget v1, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    packed-switch v1, :pswitch_data_2a

    .line 146
    :pswitch_b
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v1, :cond_26

    if-eqz p1, :cond_23

    const v0, 0x42726666    # 60.6f

    .line 147
    :goto_14
    return v0

    .line 139
    :cond_15
    const/4 v0, 0x0

    goto :goto_6

    .line 142
    :pswitch_17
    const/high16 v1, 0x42400000    # 48.0f

    add-float/2addr v0, v1

    goto :goto_14

    .line 144
    :pswitch_1b
    if-eqz p1, :cond_20

    const/high16 v0, 0x41a00000    # 20.0f

    goto :goto_14

    :cond_20
    const/high16 v0, 0x41100000    # 9.0f

    goto :goto_14

    .line 146
    :cond_23
    const/high16 v0, 0x42500000    # 52.0f

    goto :goto_14

    .line 147
    :cond_26
    const/high16 v1, 0x42240000    # 41.0f

    add-float/2addr v0, v1

    goto :goto_14

    .line 140
    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_b
        :pswitch_1b
    .end packed-switch
.end method
