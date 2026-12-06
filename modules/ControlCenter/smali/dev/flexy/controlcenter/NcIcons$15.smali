.class Ldev/flexy/controlcenter/NcIcons$15;
.super Landroid/widget/BaseAdapter;
.source "NcIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->showGrid(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$Pack;Ldev/flexy/controlcenter/NcIcons$PackData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$cache:Landroid/util/LruCache;

.field final synthetic val$cell:I

.field final synthetic val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

.field final synthetic val$dp:F

.field final synthetic val$loader:Landroid/os/Handler;

.field final synthetic val$shown:Ljava/util/List;

.field final synthetic val$thumb:I


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/app/Activity;IFLandroid/util/LruCache;Landroid/os/Handler;Ldev/flexy/controlcenter/NcIcons$PackData;I)V
    .registers 9

    .line 858
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$shown:Ljava/util/List;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$activity:Landroid/app/Activity;

    iput p3, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$cell:I

    iput p4, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$dp:F

    iput-object p5, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$cache:Landroid/util/LruCache;

    iput-object p6, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$loader:Landroid/os/Handler;

    iput-object p7, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$d:Ldev/flexy/controlcenter/NcIcons$PackData;

    iput p8, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$thumb:I

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 861
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 866
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$shown:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    .line 871
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .line 876
    instance-of p3, p2, Landroid/widget/ImageView;

    if-eqz p3, :cond_8

    move-object p3, p2

    check-cast p3, Landroid/widget/ImageView;

    goto :goto_f

    .line 877
    :cond_8
    new-instance p3, Landroid/widget/ImageView;

    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$activity:Landroid/app/Activity;

    invoke-direct {p3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 878
    :goto_f
    if-nez p2, :cond_2e

    .line 879
    new-instance p2, Landroid/widget/AbsListView$LayoutParams;

    iget v0, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$cell:I

    iget v1, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$cell:I

    invoke-direct {p2, v0, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 880
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 881
    const/high16 p2, 0x40800000    # 4.0f

    iget v0, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$dp:F

    mul-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 882
    invoke-virtual {p3, p2, p2, p2, p2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 884
    :cond_2e
    iget-object p2, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$shown:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 885
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 886
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 887
    iget-object p2, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$cache:Landroid/util/LruCache;

    invoke-virtual {p2, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    .line 888
    if-eqz p2, :cond_4a

    .line 889
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_58

    .line 891
    :cond_4a
    const/4 p2, 0x0

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 892
    iget-object p2, p0, Ldev/flexy/controlcenter/NcIcons$15;->val$loader:Landroid/os/Handler;

    new-instance v0, Ldev/flexy/controlcenter/NcIcons$15$1;

    invoke-direct {v0, p0, p1, p3}, Ldev/flexy/controlcenter/NcIcons$15$1;-><init>(Ldev/flexy/controlcenter/NcIcons$15;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 908
    :goto_58
    return-object p3
.end method
