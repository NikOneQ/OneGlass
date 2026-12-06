.class Ldev/flexy/controlcenter/NcIcons$13;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->grid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Ldev/flexy/controlcenter/NcIcons$App;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

.field final synthetic val$t:Ldev/flexy/controlcenter/NcIcons$Text;

.field final synthetic val$wait:Landroid/widget/Toast;


# direct methods
.method constructor <init>(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Pack;Landroid/widget/Toast;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 797
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$app:Landroid/content/Context;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$wait:Landroid/widget/Toast;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$activity:Landroid/app/Activity;

    iput-object p5, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p6, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iput-object p7, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 800
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$app:Landroid/content/Context;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$13;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v1, v1, Ldev/flexy/controlcenter/NcIcons$Pack;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->open(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NcIcons;->access$1800(Landroid/content/Context;Ljava/lang/String;)Ldev/flexy/controlcenter/NcIcons$PackData;

    move-result-object v0

    .line 801
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$13$1;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/NcIcons$13$1;-><init>(Ldev/flexy/controlcenter/NcIcons$13;Ldev/flexy/controlcenter/NcIcons$PackData;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 809
    return-void
.end method
