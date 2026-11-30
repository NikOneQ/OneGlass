.class final synthetic Ldev/flexy/squarewidgets/Entry$$Lambda$4;
.super Ljava/lang/Object;
.source "Entry.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final arg$1:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/squarewidgets/Entry$$Lambda$4;->arg$1:Landroid/view/View;

    return-void
.end method

.method public static lambdaFactory$(Landroid/view/View;)Ljava/lang/Runnable;
    .registers 2

    new-instance v0, Ldev/flexy/squarewidgets/Entry$$Lambda$4;

    invoke-direct {v0, p0}, Ldev/flexy/squarewidgets/Entry$$Lambda$4;-><init>(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Ldev/flexy/squarewidgets/Entry$$Lambda$4;->arg$1:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
