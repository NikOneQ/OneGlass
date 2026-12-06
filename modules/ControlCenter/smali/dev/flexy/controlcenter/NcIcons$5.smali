.class Ldev/flexy/controlcenter/NcIcons$5;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Ldev/flexy/controlcenter/SettingsActivity;

.field final synthetic val$filter:Ljava/lang/Runnable;

.field final synthetic val$list:Ldev/flexy/controlcenter/Rows$Section;

.field final synthetic val$loading:Ldev/flexy/controlcenter/Rows$Row;

.field final synthetic val$made:Ljava/util/List;

.field final synthetic val$rows:Ldev/flexy/controlcenter/Rows;

.field final synthetic val$t:Ldev/flexy/controlcenter/NcIcons$Text;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Section;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ljava/lang/Runnable;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$list:Ldev/flexy/controlcenter/Rows$Section;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$loading:Ldev/flexy/controlcenter/Rows$Row;

    iput-object p4, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$rows:Ldev/flexy/controlcenter/Rows;

    iput-object p5, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$t:Ldev/flexy/controlcenter/NcIcons$Text;

    iput-object p6, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$made:Ljava/util/List;

    iput-object p7, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$filter:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 257
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 258
    :cond_9
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$list:Ldev/flexy/controlcenter/Rows$Section;

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$loading:Ldev/flexy/controlcenter/Rows$Row;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Rows$Card;->removeView(Landroid/view/View;)V

    .line 259
    # getter for: Ldev/flexy/controlcenter/NcIcons;->icons:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$100()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 260
    # getter for: Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$200()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NcIcons$App;

    .line 261
    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$rows:Ldev/flexy/controlcenter/Rows;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$list:Ldev/flexy/controlcenter/Rows$Section;

    iget-object v3, v3, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v4, v1, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ldev/flexy/controlcenter/Rows;->row(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v2

    .line 262
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 263
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 264
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    .line 265
    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$activity:Ldev/flexy/controlcenter/SettingsActivity;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->show(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V
    invoke-static {v4, v3, v1}, Ldev/flexy/controlcenter/NcIcons;->access$300(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V

    .line 266
    # getter for: Ldev/flexy/controlcenter/NcIcons;->icons:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$100()Ljava/util/Map;

    move-result-object v4

    iget-object v5, v1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$rows:Ldev/flexy/controlcenter/Rows;

    iget-object v5, v5, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    .line 268
    const/high16 v6, 0x41f00000    # 30.0f

    invoke-virtual {v5, v6}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v5

    iget-object v7, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$rows:Ldev/flexy/controlcenter/Rows;

    iget-object v7, v7, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v7, v6}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 269
    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$rows:Ldev/flexy/controlcenter/Rows;

    iget-object v5, v5, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v5, v6}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 270
    invoke-virtual {v2, v3, v4}, Ldev/flexy/controlcenter/Rows$Row;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    iput-object v3, v2, Ldev/flexy/controlcenter/Rows$Row;->icon:Landroid/view/View;

    .line 272
    invoke-virtual {v2, v1}, Ldev/flexy/controlcenter/Rows$Row;->setTag(Ljava/lang/Object;)V

    .line 273
    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$rows:Ldev/flexy/controlcenter/Rows;

    new-instance v5, Ldev/flexy/controlcenter/NcIcons$5$1;

    invoke-direct {v5, p0, v1, v3}, Ldev/flexy/controlcenter/NcIcons$5$1;-><init>(Ldev/flexy/controlcenter/NcIcons$5;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    invoke-virtual {v4, v2, v5}, Ldev/flexy/controlcenter/Rows;->tappable(Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/Runnable;)V

    .line 279
    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$made:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    goto :goto_21

    .line 281
    :cond_98
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$5;->val$filter:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 282
    return-void
.end method
