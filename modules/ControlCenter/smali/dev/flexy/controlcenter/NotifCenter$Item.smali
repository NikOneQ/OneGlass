.class final Ldev/flexy/controlcenter/NotifCenter$Item;
.super Ljava/lang/Object;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/NotifCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final acts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/Notification$Action;",
            ">;"
        }
    .end annotation
.end field

.field autoCancel:Z

.field big:Ljava/lang/String;

.field body:Landroid/text/StaticLayout;

.field clearable:Z

.field forced:Z

.field group:I

.field h:F

.field icon:Landroid/graphics/Bitmap;

.field intent:Landroid/app/PendingIntent;

.field key:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field text:Ljava/lang/String;

.field textH:F

.field title:Ljava/lang/String;

.field titleShown:Ljava/lang/String;

.field when:J


# direct methods
.method constructor <init>()V
    .registers 2

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$Item;->acts:Ljava/util/List;

    return-void
.end method
