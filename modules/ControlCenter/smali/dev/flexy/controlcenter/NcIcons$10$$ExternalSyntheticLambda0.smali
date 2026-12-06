.class public final synthetic Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ldev/flexy/controlcenter/NcIcons$Text;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ldev/flexy/controlcenter/Rows$Row;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$1:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$3:Ldev/flexy/controlcenter/Rows$Row;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 0
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$1:Ldev/flexy/controlcenter/NcIcons$Text;

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$10$$ExternalSyntheticLambda0;->f$3:Ldev/flexy/controlcenter/Rows$Row;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/NcIcons$10;->lambda$run$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Row;Landroid/content/DialogInterface;I)V

    return-void
.end method
