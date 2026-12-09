.class Ldev/flexy/controlcenter/FingerSwitch$1;
.super Ljava/lang/Object;
.source "FingerSwitch.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/FingerSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 8

    .line 164
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->dir:I
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$000()I

    move-result p1

    if-nez p1, :cond_7

    .line 165
    return-void

    .line 167
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 168
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->lastMs:J
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$100()J

    move-result-wide v0

    sub-long v0, p1, v0

    const-wide/16 v2, 0x30

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 169
    # setter for: Ldev/flexy/controlcenter/FingerSwitch;->lastMs:J
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/FingerSwitch;->access$102(J)J

    .line 170
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$200()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 171
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->waitSince:J
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$300()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x258

    cmp-long p1, p1, v0

    if-lez p1, :cond_98

    .line 173
    sget p1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    invoke-static {p1}, Ldev/flexy/controlcenter/FingerSwitch;->onSplit(I)V

    .line 174
    # invokes: Ldev/flexy/controlcenter/FingerSwitch;->done()V
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$400()V

    .line 175
    return-void

    .line 177
    :cond_34
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$500()Z

    move-result p1

    if-nez p1, :cond_98

    .line 179
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->p:F
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$600()F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    cmpg-float p1, p1, p2

    if-ltz p1, :cond_57

    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->p:F
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$600()F

    move-result p1

    cmpl-float p1, p1, p2

    if-nez p1, :cond_53

    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->commit:Z
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$700()Z

    move-result p1

    if-nez p1, :cond_53

    goto :goto_57

    :cond_53
    const p1, 0x3a3b3ee7

    goto :goto_5a

    :cond_57
    :goto_57
    const p1, 0x3a91a2b4

    .line 180
    :goto_5a
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->p:F
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$600()F

    move-result p2

    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->commit:Z
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$700()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_68

    move v2, v3

    goto :goto_6a

    :cond_68
    const/high16 v2, -0x40800000    # -1.0f

    :goto_6a
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->rate:F
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$800()F

    move-result v4

    invoke-static {p1, v4}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr v2, p1

    long-to-float p1, v0

    mul-float/2addr v2, p1

    add-float/2addr p2, v2

    # invokes: Ldev/flexy/controlcenter/FingerSwitch;->clamp(F)F
    invoke-static {p2}, Ldev/flexy/controlcenter/FingerSwitch;->access$900(F)F

    move-result p1

    # setter for: Ldev/flexy/controlcenter/FingerSwitch;->p:F
    invoke-static {p1}, Ldev/flexy/controlcenter/FingerSwitch;->access$602(F)F

    .line 181
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->commit:Z
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$700()Z

    move-result p1

    if-eqz p1, :cond_8c

    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->p:F
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$600()F

    move-result p1

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_98

    goto :goto_95

    :cond_8c
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->p:F
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$600()F

    move-result p1

    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_98

    .line 182
    :goto_95
    # invokes: Ldev/flexy/controlcenter/FingerSwitch;->finish()V
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$1000()V

    .line 185
    :cond_98
    # getter for: Ldev/flexy/controlcenter/FingerSwitch;->dir:I
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$000()I

    move-result p1

    if-eqz p1, :cond_a8

    .line 186
    # invokes: Ldev/flexy/controlcenter/FingerSwitch;->frame()V
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->access$1100()V

    .line 187
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 189
    :cond_a8
    return-void
.end method
