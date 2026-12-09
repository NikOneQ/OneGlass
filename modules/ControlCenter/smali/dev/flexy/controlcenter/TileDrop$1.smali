.class Ldev/flexy/controlcenter/TileDrop$1;
.super Ljava/lang/Object;
.source "TileDrop.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/TileDrop;->dropIn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cc:Ldev/flexy/controlcenter/CCView;

.field final synthetic val$drop:F

.field final synthetic val$dy:Ldev/flexy/controlcenter/Glass$Spring;

.field final synthetic val$start:J

.field final synthetic val$still:Z

.field final synthetic val$z:Ldev/flexy/controlcenter/Glass$Spring;

.field final synthetic val$za:Ldev/flexy/controlcenter/Glass$Spring;


# direct methods
.method constructor <init>(JLdev/flexy/controlcenter/Glass$Spring;FLdev/flexy/controlcenter/Glass$Spring;ZLdev/flexy/controlcenter/Glass$Spring;Ldev/flexy/controlcenter/CCView;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    iput-wide p1, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$start:J

    iput-object p3, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$dy:Ldev/flexy/controlcenter/Glass$Spring;

    iput p4, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$drop:F

    iput-object p5, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$z:Ldev/flexy/controlcenter/Glass$Spring;

    iput-boolean p6, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$still:Z

    iput-object p7, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$za:Ldev/flexy/controlcenter/Glass$Spring;

    iput-object p8, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 8

    .line 42
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$start:J

    sub-long/2addr p1, v0

    long-to-float p1, p1

    invoke-static {}, Ldev/flexy/controlcenter/Motion;->tileDelay()F

    move-result p2

    sub-float/2addr p1, p2

    .line 43
    const p2, 0x44898000    # 1100.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_16

    const/4 p2, 0x1

    goto :goto_17

    :cond_16
    const/4 p2, 0x0

    .line 44
    :goto_17
    const/high16 v0, 0x41d80000    # 27.0f

    cmpg-float v1, p1, v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-gtz v1, :cond_22

    move v0, v2

    goto :goto_2e

    :cond_22
    sub-float v1, p1, v0

    neg-float v1, v1

    div-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float v0, v3, v0

    .line 45
    :goto_2e
    iget-object v1, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$dy:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz p2, :cond_33

    goto :goto_3f

    :cond_33
    const v2, 0x3f333333    # 0.7f

    const/high16 v4, 0x41780000    # 15.5f

    # invokes: Ldev/flexy/controlcenter/TileDrop;->ncSpring(FFF)F
    invoke-static {p1, v2, v4}, Ldev/flexy/controlcenter/TileDrop;->access$000(FFF)F

    move-result v2

    iget v4, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$drop:F

    mul-float/2addr v2, v4

    :goto_3f
    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 46
    iget-object v1, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$z:Ldev/flexy/controlcenter/Glass$Spring;

    if-nez p2, :cond_5a

    iget-boolean v2, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$still:Z

    if-eqz v2, :cond_4b

    goto :goto_5a

    :cond_4b
    const v2, 0x3f59999a    # 0.85f

    const/high16 v4, 0x41140000    # 9.25f

    # invokes: Ldev/flexy/controlcenter/TileDrop;->ncSpring(FFF)F
    invoke-static {p1, v2, v4}, Ldev/flexy/controlcenter/TileDrop;->access$000(FFF)F

    move-result p1

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr p1, v2

    add-float/2addr p1, v3

    goto :goto_5b

    :cond_5a
    :goto_5a
    move p1, v3

    :goto_5b
    invoke-virtual {v1, p1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 47
    iget-object p1, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$za:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz p2, :cond_63

    goto :goto_64

    :cond_63
    move v3, v0

    :goto_64
    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 48
    iget-object p1, p0, Ldev/flexy/controlcenter/TileDrop$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 49
    if-nez p2, :cond_75

    .line 50
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_75
    .catchall {:try_start_0 .. :try_end_75} :catchall_76

    .line 54
    :cond_75
    goto :goto_7c

    .line 52
    :catchall_76
    move-exception p1

    .line 53
    const-string p2, "tiles drop frame"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    :goto_7c
    return-void
.end method
