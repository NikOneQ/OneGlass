.class Ldev/flexy/controlcenter/ControlCenter$1;
.super Ljava/lang/Object;
.source "ControlCenter.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ControlCenter;->install(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .registers 7

    .prologue
    .line 139
    :try_start_0
    instance-of v1, p2, Ldev/flexy/controlcenter/CCView;

    if-nez v1, :cond_e

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_e

    .line 140
    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 142
    :cond_e
    # getter for: Ldev/flexy/controlcenter/ControlCenter;->hosted:Z
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->access$000()Z

    move-result v1

    if-nez v1, :cond_39

    .line 143
    const/4 v1, 0x0

    move v2, v1

    :goto_16
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, v0

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v2, v1, :cond_39

    .line 144
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 145
    instance-of v3, v1, Ldev/flexy/controlcenter/CCView;

    if-eqz v3, :cond_2f

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2f} :catch_33

    .line 143
    :cond_2f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_16

    .line 148
    :catch_33
    move-exception v1

    .line 149
    const-string v2, "root child"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 151
    :cond_39
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .prologue
    .line 155
    return-void
.end method
