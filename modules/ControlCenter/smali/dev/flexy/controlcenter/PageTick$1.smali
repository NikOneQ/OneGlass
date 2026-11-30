.class Ldev/flexy/controlcenter/PageTick$1;
.super Landroid/database/ContentObserver;
.source "PageTick.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PageTick;->attach(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .line 77
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 80
    # invokes: Ldev/flexy/controlcenter/PageTick;->load()V
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$000()V

    .line 81
    return-void
.end method
