.class Ldev/flexy/controlcenter/SystemBlur$2;
.super Ljava/lang/Object;
.source "SystemBlur.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/SystemBlur;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 868
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 871
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/SystemBlur;->pending:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$1002(Z)Z

    .line 872
    # getter for: Ldev/flexy/controlcenter/SystemBlur;->installed:Z
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$100()Z

    move-result v0

    if-eqz v0, :cond_10

    # getter for: Ldev/flexy/controlcenter/SystemBlur;->broken:Z
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$200()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 879
    :cond_10
    :goto_10
    return-void

    .line 874
    :cond_11
    :try_start_11
    # invokes: Ldev/flexy/controlcenter/SystemBlur;->share()F
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->access$1100()F

    move-result v0

    .line 875
    # invokes: Ldev/flexy/controlcenter/SystemBlur;->same(F)Z
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$1200(F)Z

    move-result v1

    if-nez v1, :cond_10

    # invokes: Ldev/flexy/controlcenter/SystemBlur;->emit(F)V
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$1300(F)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_1e} :catch_1f

    goto :goto_10

    .line 876
    :catch_1f
    move-exception v0

    .line 877
    # invokes: Ldev/flexy/controlcenter/SystemBlur;->fail(Ljava/lang/Throwable;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->access$900(Ljava/lang/Throwable;)V

    goto :goto_10
.end method
