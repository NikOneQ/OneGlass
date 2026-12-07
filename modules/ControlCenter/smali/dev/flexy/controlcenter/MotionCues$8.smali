.class Ldev/flexy/controlcenter/MotionCues$8;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 136
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/MotionCues;->set(I)V

    .line 137
    return-void
.end method
