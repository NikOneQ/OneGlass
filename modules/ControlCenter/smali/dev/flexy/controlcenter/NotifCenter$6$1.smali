.class Ldev/flexy/controlcenter/NotifCenter$6$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$6;

.field final synthetic val$a:Landroid/graphics/Bitmap;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$c:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$6;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 806
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$b:Landroid/graphics/Bitmap;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$c:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 809
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->val$g:I

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gen:I
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1200(Ldev/flexy/controlcenter/NotifCenter;)I

    move-result v1

    if-ne v0, v1, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_53

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$c:Landroid/graphics/Bitmap;

    if-nez v0, :cond_25

    goto :goto_53

    .line 810
    :cond_25
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$a:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1302(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 811
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$b:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1402(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 812
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->val$c:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1502(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 813
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdAt:J
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$1602(Ldev/flexy/controlcenter/NotifCenter;J)J

    .line 814
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$6$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$6;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 815
    return-void

    .line 809
    :cond_53
    :goto_53
    return-void
.end method
