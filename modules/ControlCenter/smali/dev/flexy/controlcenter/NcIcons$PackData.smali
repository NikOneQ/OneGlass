.class final Ldev/flexy/controlcenter/NcIcons$PackData;
.super Ljava/lang/Object;
.source "NcIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/NcIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PackData"
.end annotation


# instance fields
.field final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final byComponent:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final byPkg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field pkg:Ljava/lang/String;

.field res:Landroid/content/res/Resources;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 493
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 496
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->byComponent:Ljava/util/Map;

    .line 497
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->byPkg:Ljava/util/Map;

    .line 498
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NcIcons$PackData;->all:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/NcIcons$1;)V
    .registers 2

    .line 493
    invoke-direct {p0}, Ldev/flexy/controlcenter/NcIcons$PackData;-><init>()V

    return-void
.end method
