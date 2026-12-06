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
.field autoCancel:Z

.field body:Landroid/text/StaticLayout;

.field clearable:Z

.field group:I

.field h:F

.field icon:Landroid/graphics/Bitmap;

.field intent:Landroid/app/PendingIntent;

.field key:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field text:Ljava/lang/String;

.field title:Ljava/lang/String;

.field titleShown:Ljava/lang/String;

.field when:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
