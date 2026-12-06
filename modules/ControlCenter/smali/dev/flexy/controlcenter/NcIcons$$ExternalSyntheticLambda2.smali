.class public final synthetic Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Ldev/flexy/controlcenter/NcIcons$PackData;

.field public final synthetic f$4:Ldev/flexy/controlcenter/NcIcons$App;

.field public final synthetic f$5:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Landroid/app/AlertDialog;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$3:Ldev/flexy/controlcenter/NcIcons$PackData;

    iput-object p5, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$4:Ldev/flexy/controlcenter/NcIcons$App;

    iput-object p6, p0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$5:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 17

    .line 0
    move-object v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object v2, v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$1:Landroid/app/AlertDialog;

    iget-object v3, v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    iget-object v4, v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$3:Ldev/flexy/controlcenter/NcIcons$PackData;

    iget-object v5, v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$4:Ldev/flexy/controlcenter/NcIcons$App;

    iget-object v6, v0, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda2;->f$5:Landroid/widget/ImageView;

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-wide v9, p4

    invoke-static/range {v0 .. v10}, Ldev/flexy/controlcenter/NcIcons;->lambda$showGrid$2(Ljava/util/List;Landroid/app/AlertDialog;Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$PackData;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
