.class Ldev/flexy/controlcenter/NotifCenter$11$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$11;

.field final synthetic val$a:Landroid/graphics/Bitmap;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$c:Landroid/graphics/Bitmap;

.field final synthetic val$g:I


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$11;ILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1685
    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$g:I

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$a:Landroid/graphics/Bitmap;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$b:Landroid/graphics/Bitmap;

    iput-object p5, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$c:Landroid/graphics/Bitmap;

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1688
    iget v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$g:I

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gen:I
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1800(Ldev/flexy/controlcenter/NotifCenter;)I

    move-result v1

    if-ne v0, v1, :cond_88

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_88

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_88

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$c:Landroid/graphics/Bitmap;

    if-nez v0, :cond_23

    goto :goto_88

    .line 1689
    :cond_23
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$a:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1902(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1690
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$b:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2002(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1691
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->val$c:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2102(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1692
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdAt:J
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$2202(Ldev/flexy/controlcenter/NotifCenter;J)J

    .line 1693
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$2300()Z

    move-result v0

    if-nez v0, :cond_80

    .line 1694
    const/4 v0, 0x1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2302(Z)Z

    .line 1695
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification center: backdrop captured in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    .line 1696
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->bdAt:J
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2200(Ldev/flexy/controlcenter/NotifCenter;)J

    move-result-wide v1

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shownAt:J
    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->access$2400(Ldev/flexy/controlcenter/NotifCenter;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1695
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 1698
    :cond_80
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$11$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$11;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1699
    return-void

    .line 1688
    :cond_88
    :goto_88
    return-void
.end method
