.class Ldev/flexy/controlcenter/NcIcons$6$2;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$6;

.field final synthetic val$out:Ljava/util/List;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$6;Ljava/util/List;)V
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

    .line 428
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$6$2;->this$0:Ldev/flexy/controlcenter/NcIcons$6;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$6$2;->val$out:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 431
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$6$2;->val$out:Ljava/util/List;

    # setter for: Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;
    invoke-static {v0}, Ldev/flexy/controlcenter/NcIcons;->access$002(Ljava/util/List;)Ljava/util/List;

    .line 432
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$6$2;->this$0:Ldev/flexy/controlcenter/NcIcons$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$6;->val$then:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 433
    return-void
.end method
