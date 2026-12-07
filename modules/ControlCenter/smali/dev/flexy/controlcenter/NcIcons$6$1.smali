.class Ldev/flexy/controlcenter/NcIcons$6$1;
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

.field final synthetic val$a:Ldev/flexy/controlcenter/NcIcons$App;

.field final synthetic val$iv:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NcIcons$6;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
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

    .line 375
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->this$0:Ldev/flexy/controlcenter/NcIcons$6;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 378
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->this$0:Ldev/flexy/controlcenter/NcIcons$6;

    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$6;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->this$0:Ldev/flexy/controlcenter/NcIcons$6;

    iget-object v1, v1, Ldev/flexy/controlcenter/NcIcons$6;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->val$a:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$6$1;->val$iv:Landroid/widget/ImageView;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->choose(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/NcIcons;->access$400(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    .line 379
    return-void
.end method
