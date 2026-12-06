.class Ldev/flexy/controlcenter/NcIcons$16$1;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons$16;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NcIcons$16;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$v:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$16;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1035
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->this$0:Ldev/flexy/controlcenter/NcIcons$16;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$name:Ljava/lang/String;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$v:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1038
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$name:Ljava/lang/String;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$v:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 1039
    :cond_f
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->this$0:Ldev/flexy/controlcenter/NcIcons$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$16;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->val$name:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$16$1;->this$0:Ldev/flexy/controlcenter/NcIcons$16;

    iget v2, v2, Ldev/flexy/controlcenter/NcIcons$16;->val$thumb:I

    # invokes: Ldev/flexy/controlcenter/NcIcons;->render(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NcIcons;->access$2200(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1040
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$16$1$1;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/NcIcons$16$1$1;-><init>(Ldev/flexy/controlcenter/NcIcons$16$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1048
    return-void
.end method
