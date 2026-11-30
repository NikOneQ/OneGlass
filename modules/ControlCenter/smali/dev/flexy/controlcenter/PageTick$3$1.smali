.class Ldev/flexy/controlcenter/PageTick$3$1;
.super Ljava/lang/Object;
.source "PageTick.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PageTick$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/PageTick$3;

.field final synthetic val$got:[I


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/PageTick$3;[I)V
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

    .line 202
    iput-object p1, p0, Ldev/flexy/controlcenter/PageTick$3$1;->this$0:Ldev/flexy/controlcenter/PageTick$3;

    iput-object p2, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 205
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-eqz v0, :cond_a

    move v0, v2

    goto :goto_b

    :cond_a
    move v0, v1

    :goto_b
    # setter for: Ldev/flexy/controlcenter/PageTick;->on:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$502(Z)Z

    .line 206
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    aget v0, v0, v2

    # setter for: Ldev/flexy/controlcenter/PageTick;->style:I
    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$102(I)I

    .line 207
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    const/4 v3, 0x2

    aget v0, v0, v3

    # setter for: Ldev/flexy/controlcenter/PageTick;->strength:I
    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$202(I)I

    .line 208
    iget-object v0, p0, Ldev/flexy/controlcenter/PageTick$3$1;->val$got:[I

    const/4 v3, 0x3

    aget v0, v0, v3

    if-eqz v0, :cond_25

    move v1, v2

    :cond_25
    # setter for: Ldev/flexy/controlcenter/PageTick;->touchToo:Z
    invoke-static {v1}, Ldev/flexy/controlcenter/PageTick;->access$602(Z)Z

    .line 209
    # getter for: Ldev/flexy/controlcenter/PageTick;->style:I
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$100()I

    move-result v0

    # getter for: Ldev/flexy/controlcenter/PageTick;->strength:I
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$200()I

    move-result v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/PageTick;->make(II)Landroid/os/VibrationEffect;

    move-result-object v0

    # setter for: Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;
    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->access$702(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect;

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page tick: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Ldev/flexy/controlcenter/PageTick;->on:Z
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$500()Z

    move-result v1

    const-string v2, "on"

    const-string v3, "off"

    if-eqz v1, :cond_4e

    move-object v1, v2

    goto :goto_4f

    :cond_4e
    move-object v1, v3

    :goto_4f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", feel "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Ldev/flexy/controlcenter/PageTick;->style:I
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$100()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 211
    # getter for: Ldev/flexy/controlcenter/PageTick;->strength:I
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$200()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " %, touch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Ldev/flexy/controlcenter/PageTick;->touchToo:Z
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$600()Z

    move-result v1

    if-eqz v1, :cond_7c

    goto :goto_7d

    :cond_7c
    move-object v2, v3

    :goto_7d
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 212
    return-void
.end method
