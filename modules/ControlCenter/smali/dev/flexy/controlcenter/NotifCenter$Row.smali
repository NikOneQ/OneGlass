.class final Ldev/flexy/controlcenter/NotifCenter$Row;
.super Ljava/lang/Object;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/NotifCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Row"
.end annotation


# instance fields
.field foldTitle:Ljava/lang/String;

.field h:F

.field item:Ldev/flexy/controlcenter/NotifCenter$Item;

.field key:Ljava/lang/String;

.field order:I

.field stackId:Ljava/lang/String;

.field stackItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NotifCenter$Item;",
            ">;"
        }
    .end annotation
.end field

.field type:I

.field y:F


# direct methods
.method constructor <init>()V
    .registers 1

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
