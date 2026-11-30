.class Ldev/flexy/controlcenter/Page$2;
.super Ljava/lang/Object;
.source "Page.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Page;-><init>(Ldev/flexy/controlcenter/Ui;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/Page;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Page;)V
    .registers 2

    .prologue
    .line 130
    iput-object p1, p0, Ldev/flexy/controlcenter/Page$2;->this$0:Ldev/flexy/controlcenter/Page;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 133
    iget-object v0, p0, Ldev/flexy/controlcenter/Page$2;->this$0:Ldev/flexy/controlcenter/Page;

    # getter for: Ldev/flexy/controlcenter/Page;->onBack:Ljava/lang/Runnable;
    invoke-static {v0}, Ldev/flexy/controlcenter/Page;->access$100(Ldev/flexy/controlcenter/Page;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/Page$2;->this$0:Ldev/flexy/controlcenter/Page;

    # getter for: Ldev/flexy/controlcenter/Page;->onBack:Ljava/lang/Runnable;
    invoke-static {v0}, Ldev/flexy/controlcenter/Page;->access$100(Ldev/flexy/controlcenter/Page;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 134
    :cond_11
    return-void
.end method
