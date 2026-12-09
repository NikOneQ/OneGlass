.class Ldev/flexy/controlcenter/NcLayout$1;
.super Ljava/lang/Object;
.source "NcLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/NcLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 946
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 949
    # invokes: Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->access$000()Landroid/view/View;

    move-result-object v0

    .line 950
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->up()Z

    move-result v1

    if-nez v1, :cond_13

    # invokes: Ldev/flexy/controlcenter/NcLayout;->flatUp()Z
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->access$100()Z

    move-result v1

    if-nez v1, :cond_13

    .line 951
    # invokes: Ldev/flexy/controlcenter/NcLayout;->restoreCc()V
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->access$200()V

    .line 955
    :cond_13
    if-eqz v0, :cond_30

    sget-boolean v1, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eqz v1, :cond_1f

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_25

    :cond_1f
    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->flatHere(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_30

    :cond_25
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_30

    const/4 v1, 0x1

    goto :goto_31

    :cond_30
    const/4 v1, 0x0

    .line 956
    :goto_31
    if-eqz v1, :cond_39

    .line 957
    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 958
    return-void

    .line 960
    :cond_39
    # invokes: Ldev/flexy/controlcenter/NcLayout;->restore()V
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->access$300()V

    .line 961
    return-void
.end method
