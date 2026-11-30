.class final Ldev/flexy/controlcenter/MediaRoute$Result;
.super Ljava/lang/Object;
.source "MediaRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/MediaRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Result"
.end annotation


# instance fields
.field cast:Z

.field glyph:Ljava/lang/String;

.field info:Landroid/media/session/MediaController$PlaybackInfo;

.field label:Ljava/lang/String;

.field name:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field session:Landroid/media/session/MediaController;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/MediaRoute$1;)V
    .registers 2

    .prologue
    .line 245
    invoke-direct {p0}, Ldev/flexy/controlcenter/MediaRoute$Result;-><init>()V

    return-void
.end method
