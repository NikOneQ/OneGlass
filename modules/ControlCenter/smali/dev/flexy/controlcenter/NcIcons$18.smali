.class Ldev/flexy/controlcenter/NcIcons$18;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->showGrid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Ldev/flexy/controlcenter/NcIcons$App;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;Landroid/content/Context;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1114
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$name:Ljava/lang/String;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$c:Landroid/content/Context;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iput-object p5, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1117
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$name:Ljava/lang/String;

    const/16 v2, 0xc0

    # invokes: Ldev/flexy/controlcenter/NcIcons;->render(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NcIcons;->access$2200(Ldev/flexy/controlcenter/NcIcons$PackData;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1118
    if-eqz v0, :cond_1a

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$c:Landroid/content/Context;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v2, v2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->save(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z
    invoke-static {v1, v2, v0}, Ldev/flexy/controlcenter/NcIcons;->access$2000(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const/4 v1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 1119
    :goto_1b
    if-eqz v1, :cond_26

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$c:Landroid/content/Context;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$18;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v3, v3, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->unpack(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NcIcons;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    .line 1120
    :cond_26
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Ldev/flexy/controlcenter/NcIcons$18$1;

    invoke-direct {v3, p0, v1, v0}, Ldev/flexy/controlcenter/NcIcons$18$1;-><init>(Ldev/flexy/controlcenter/NcIcons$18;ZLandroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1128
    return-void
.end method
