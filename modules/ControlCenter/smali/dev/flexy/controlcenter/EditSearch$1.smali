.class Ldev/flexy/controlcenter/EditSearch$1;
.super Ljava/lang/Object;
.source "EditSearch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/EditSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/EditSearch;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/EditSearch;)V
    .registers 2

    .prologue
    .line 80
    iput-object p1, p0, Ldev/flexy/controlcenter/EditSearch$1;->this$0:Ldev/flexy/controlcenter/EditSearch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 83
    iget-object v0, p0, Ldev/flexy/controlcenter/EditSearch$1;->this$0:Ldev/flexy/controlcenter/EditSearch;

    # invokes: Ldev/flexy/controlcenter/EditSearch;->checkIme()V
    invoke-static {v0}, Ldev/flexy/controlcenter/EditSearch;->access$000(Ldev/flexy/controlcenter/EditSearch;)V

    .line 84
    return-void
.end method
