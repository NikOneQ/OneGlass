.class final Ldev/flexy/squarewidgets/Grid$Relayout;
.super Ljava/lang/Object;
.source "Grid.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/squarewidgets/Grid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Relayout"
.end annotation


# instance fields
.field private final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    iput-object p1, p0, Ldev/flexy/squarewidgets/Grid$Relayout;->view:Landroid/view/View;

    .line 195
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 199
    iget-object v0, p0, Ldev/flexy/squarewidgets/Grid$Relayout;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 200
    return-void
.end method
