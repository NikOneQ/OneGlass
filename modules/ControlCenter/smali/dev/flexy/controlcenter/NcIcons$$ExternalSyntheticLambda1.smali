.class public final synthetic Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/os/HandlerThread;


# direct methods
.method public synthetic constructor <init>(Landroid/os/HandlerThread;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda1;->f$0:Landroid/os/HandlerThread;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda1;->f$0:Landroid/os/HandlerThread;

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/NcIcons;->lambda$showGrid$1(Landroid/os/HandlerThread;Landroid/content/DialogInterface;)V

    return-void
.end method
