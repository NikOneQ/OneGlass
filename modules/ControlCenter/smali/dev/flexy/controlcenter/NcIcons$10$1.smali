.class Ldev/flexy/controlcenter/NcIcons$10$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$10;

.field final synthetic val$ps:Ljava/util/List;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$10;Ljava/util/List;)V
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

    .line 837
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$10$1;->this$0:Ldev/flexy/controlcenter/NcIcons$10;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$10$1;->val$ps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 840
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$10$1;->this$0:Ldev/flexy/controlcenter/NcIcons$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$10;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$10$1;->this$0:Ldev/flexy/controlcenter/NcIcons$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$10;->val$then:Ldev/flexy/controlcenter/NcIcons$PacksThen;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$10$1;->val$ps:Ljava/util/List;

    invoke-interface {v0, v1}, Ldev/flexy/controlcenter/NcIcons$PacksThen;->run(Ljava/util/List;)V

    .line 841
    :cond_13
    return-void
.end method
