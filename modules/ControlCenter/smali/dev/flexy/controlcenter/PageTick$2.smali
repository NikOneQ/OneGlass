.class Ldev/flexy/controlcenter/PageTick$2;
.super Landroid/content/BroadcastReceiver;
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
.method constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 86
    const-string p1, "style"

    # getter for: Ldev/flexy/controlcenter/PageTick;->style:I
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$100()I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 87
    # getter for: Ldev/flexy/controlcenter/PageTick;->strength:I
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$200()I

    move-result v0

    const-string v1, "strength"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 86
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/PageTick;->make(II)Landroid/os/VibrationEffect;

    move-result-object p1

    const/4 p2, 0x0

    # invokes: Ldev/flexy/controlcenter/PageTick;->play(Landroid/os/VibrationEffect;Landroid/view/View;)V
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/PageTick;->access$300(Landroid/os/VibrationEffect;Landroid/view/View;)V

    .line 88
    return-void
.end method
