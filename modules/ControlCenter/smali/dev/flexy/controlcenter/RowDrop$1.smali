.class Ldev/flexy/controlcenter/RowDrop$1;
.super Ljava/lang/Object;
.source "RowDrop.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/RowDrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 3

    .line 26
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object p1

    .line 27
    # getter for: Ldev/flexy/controlcenter/RowDrop;->active:Z
    invoke-static {}, Ldev/flexy/controlcenter/RowDrop;->access$000()Z

    move-result p2

    if-eqz p2, :cond_1e

    if-nez p1, :cond_d

    goto :goto_1e

    .line 31
    :cond_d
    invoke-static {p1}, Ldev/flexy/controlcenter/RowDrop;->frame(Landroid/view/View;)V

    .line 32
    # getter for: Ldev/flexy/controlcenter/RowDrop;->active:Z
    invoke-static {}, Ldev/flexy/controlcenter/RowDrop;->access$000()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 33
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 35
    :cond_1d
    return-void

    .line 28
    :cond_1e
    :goto_1e
    const/4 p1, 0x0

    # setter for: Ldev/flexy/controlcenter/RowDrop;->active:Z
    invoke-static {p1}, Ldev/flexy/controlcenter/RowDrop;->access$002(Z)Z

    .line 29
    return-void
.end method
