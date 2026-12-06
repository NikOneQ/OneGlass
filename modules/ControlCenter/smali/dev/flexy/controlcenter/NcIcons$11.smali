.class Ldev/flexy/controlcenter/NcIcons$11;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->applyPack(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

.field final synthetic val$row:Ldev/flexy/controlcenter/Rows$Row;

.field final synthetic val$t:Ldev/flexy/controlcenter/NcIcons$Text;


# direct methods
.method constructor <init>(Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/NcIcons$Text;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 716
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$app:Landroid/content/Context;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$pack:Ldev/flexy/controlcenter/NcIcons$Pack;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$row:Ldev/flexy/controlcenter/Rows$Row;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$11;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 719
    # getter for: Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$200()Ljava/util/List;

    move-result-object v0

    .line 720
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$11$1;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/NcIcons$11$1;-><init>(Ldev/flexy/controlcenter/NcIcons$11;Ljava/util/List;)V

    const-string v0, "nc-icon-pack"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 764
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 765
    return-void
.end method
