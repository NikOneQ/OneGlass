.class Ldev/flexy/squarewidgets/Entry$2;
.super Ljava/lang/Object;
.source "Entry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/squarewidgets/Entry;->report(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dp:[I

.field final synthetic val$host:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;[I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 115
    iput-object p1, p0, Ldev/flexy/squarewidgets/Entry$2;->val$host:Landroid/view/View;

    iput-object p2, p0, Ldev/flexy/squarewidgets/Entry$2;->val$dp:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 119
    :try_start_0
    iget-object v0, p0, Ldev/flexy/squarewidgets/Entry$2;->val$host:Landroid/view/View;

    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v0

    .line 120
    if-gtz v0, :cond_b

    .line 128
    :goto_a
    return-void

    .line 121
    :cond_b
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 122
    const-string v2, "dev.flexy.squarewidgets.width"

    iget-object v3, p0, Ldev/flexy/squarewidgets/Entry$2;->val$dp:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 123
    const-string v2, "dev.flexy.squarewidgets.height"

    iget-object v3, p0, Ldev/flexy/squarewidgets/Entry$2;->val$dp:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 124
    iget-object v2, p0, Ldev/flexy/squarewidgets/Entry$2;->val$host:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidgetOptions(ILandroid/os/Bundle;)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_31} :catch_32

    goto :goto_a

    .line 125
    :catch_32
    move-exception v0

    .line 126
    const-string v1, "report size"

    # invokes: Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a
.end method
