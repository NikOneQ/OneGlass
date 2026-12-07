.class Ldev/flexy/controlcenter/NcIcons$14$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$14;

.field final synthetic val$d:Ldev/flexy/controlcenter/NcIcons$PackData;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$14;Ldev/flexy/controlcenter/NcIcons$PackData;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 973
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 976
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$wait:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 977
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    if-eqz v0, :cond_30

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_30

    .line 978
    :cond_16
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v1, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v2, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v3, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v4, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$iv:Landroid/widget/ImageView;

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->this$0:Ldev/flexy/controlcenter/NcIcons$14;

    iget-object v5, v0, Ldev/flexy/controlcenter/NcIcons$14;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iget-object v6, p0, Ldev/flexy/controlcenter/NcIcons$14$1;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->showGrid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V
    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/NcIcons;->access$2500(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V

    .line 979
    return-void

    .line 977
    :cond_30
    :goto_30
    return-void
.end method
