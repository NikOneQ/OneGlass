.class public final synthetic Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ldev/flexy/controlcenter/NcIcons$Text;

.field public final synthetic f$2:Ldev/flexy/controlcenter/NcIcons$App;

.field public final synthetic f$3:Landroid/widget/ImageView;

.field public final synthetic f$4:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/util/List;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$1:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$2:Ldev/flexy/controlcenter/NcIcons$App;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$3:Landroid/widget/ImageView;

    iput-object p5, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$4:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 0
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$1:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$2:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$3:Landroid/widget/ImageView;

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$12$$ExternalSyntheticLambda0;->f$4:Ljava/util/List;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/NcIcons$12;->lambda$run$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
