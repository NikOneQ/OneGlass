.class final Ldev/flexy/controlcenter/EditCatalog;
.super Ljava/lang/Object;
.source "EditCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/EditCatalog$Section;,
        Ldev/flexy/controlcenter/EditCatalog$Item;
    }
.end annotation


# static fields
.field static final BOTTOM:F = 60.0f

.field static final CELL:F = 58.0f

.field static final COL_PITCH:F = 93.95f

.field private static final FEATURED:[Ljava/lang/String;

.field static final FEATURED_MAX:I = 0xd

.field static final FIRST_HEADER:F = 107.3f

.field static final FIRST_TOP:F = 108.5f

.field static final GRID_LEFT:F = 26.575012f

.field static final HAIR_AFTER_ROWS:F = 17.2f

.field static final HEADER_AFTER_HAIR:F = 41.0f

.field private static final KEYWORDS:[[Ljava/lang/String;

.field private static final KIND_SECTION:[[Ljava/lang/String;

.field static final LABEL_FIRST:F = 10.5f

.field static final LABEL_LINE:F = 11.0f

.field static final LABEL_SIZE:F = 11.0f

.field static final LABEL_WIDTH_1:F = 84.0f

.field private static final MAX_ROWS:I = 0x60

.field private static final ORDER:[[Ljava/lang/String;

.field static final PITCH:F = 93.4f

.field static final ROWS_AFTER_HAIR:F = 77.0f


# instance fields
.field private final grid:[Z

.field height:F

.field private labelCap:F

.field private final labelPaint:Landroid/text/TextPaint;

.field nothing:Z

.field nothingY:F

.field final sections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/EditCatalog$Section;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 175
    const/16 v0, 0xd

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v2, v1, v4

    const-string v2, "antenna"

    aput-object v2, v1, v5

    const-string v2, "FF34C759"

    aput-object v2, v1, v6

    aput-object v1, v0, v4

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v2, v1, v4

    const-string v2, "sun.max"

    aput-object v2, v1, v5

    const-string v2, "FF0A84FF"

    aput-object v2, v1, v6

    aput-object v1, v0, v5

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u0417\u0432\u0443\u043a"

    aput-object v2, v1, v4

    const-string v2, "speaker.wave.3"

    aput-object v2, v1, v5

    const-string v2, "FFFF375F"

    aput-object v2, v1, v6

    aput-object v1, v0, v6

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u041c\u0435\u0434\u0438\u0430"

    aput-object v2, v1, v4

    const-string v2, "music.notes"

    aput-object v2, v1, v5

    const-string v2, "FFFF3B30"

    aput-object v2, v1, v6

    aput-object v1, v0, v7

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v2, v1, v4

    const-string v2, "camera"

    aput-object v2, v1, v5

    const-string v2, "FF636366"

    aput-object v2, v1, v6

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u0427\u0430\u0441\u044b"

    aput-object v3, v2, v4

    const-string v3, "alarm"

    aput-object v3, v2, v5

    const-string v3, "FF1C1C1E"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    aput-object v3, v2, v4

    const-string v3, "flashlight.on"

    aput-object v3, v2, v5

    const-string v3, "FF636366"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u0420\u0435\u0436\u0438\u043c\u044b"

    aput-object v3, v2, v4

    const-string v3, "moon"

    aput-object v3, v2, v5

    const-string v3, "FF5E5CE6"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v7, [Ljava/lang/String;

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->SEC_ACCESSIBILITY:[Ljava/lang/String;

    aget-object v3, v3, v4

    aput-object v3, v2, v4

    const-string v3, "accessibility"

    aput-object v3, v2, v5

    const-string v3, "FF0A84FF"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v7, [Ljava/lang/String;

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->SEC_SECURITY:[Ljava/lang/String;

    aget-object v3, v3, v4

    aput-object v3, v2, v4

    const-string v3, "lock"

    aput-object v3, v2, v5

    const-string v3, "FF30B0C7"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v7, [Ljava/lang/String;

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->SEC_SAMSUNG:[Ljava/lang/String;

    aget-object v3, v3, v4

    aput-object v3, v2, v4

    const-string v3, "gear"

    aput-object v3, v2, v5

    const-string v3, "FF3E91FF"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v7, [Ljava/lang/String;

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->AMBIENT:[Ljava/lang/String;

    aget-object v3, v3, v4

    aput-object v3, v2, v4

    const-string v3, "music.notes"

    aput-object v3, v2, v5

    const-string v3, "FF8E5CF7"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v7, [Ljava/lang/String;

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->SEC_APPS:[Ljava/lang/String;

    aget-object v3, v3, v4

    aput-object v3, v2, v4

    const-string v3, "ellipsis"

    aput-object v3, v2, v5

    const-string v3, "FF636366"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/EditCatalog;->ORDER:[[Ljava/lang/String;

    .line 192
    const/16 v0, 0xe

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "connectivity"

    aput-object v2, v1, v4

    const-string v2, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "nowplaying"

    aput-object v2, v1, v4

    const-string v2, "\u041c\u0435\u0434\u0438\u0430"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "rotation"

    aput-object v2, v1, v4

    const-string v2, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "brightness"

    aput-object v2, v1, v4

    const-string v2, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "darkmode"

    aput-object v2, v1, v4

    const-string v2, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v2, v1, v5

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "silent"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "volume"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "focus"

    aput-object v3, v2, v4

    const-string v3, "\u0420\u0435\u0436\u0438\u043c\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "flashlight"

    aput-object v3, v2, v4

    const-string v3, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "timer"

    aput-object v3, v2, v4

    const-string v3, "\u0427\u0430\u0441\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "calculator"

    aput-object v3, v2, v4

    const-string v3, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "camera"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "mirroring"

    aput-object v3, v2, v4

    const-string v3, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "scanner"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/EditCatalog;->KIND_SECTION:[[Ljava/lang/String;

    .line 210
    const/16 v0, 0x26

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "alarm"

    aput-object v2, v1, v4

    const-string v2, "\u0427\u0430\u0441\u044b"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "stopwatch"

    aput-object v2, v1, v4

    const-string v2, "\u0427\u0430\u0441\u044b"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "timer"

    aput-object v2, v1, v4

    const-string v2, "\u0427\u0430\u0441\u044b"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "clock"

    aput-object v2, v1, v4

    const-string v2, "\u0427\u0430\u0441\u044b"

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "record"

    aput-object v2, v1, v4

    const-string v2, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v2, v1, v5

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "camera"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "video"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "selfie"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "scan"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "qr"

    aput-object v3, v2, v4

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "wifi"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "bluetooth"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "airplane"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "hotspot"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "vpn"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "nfc"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x10

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "share"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "airdrop"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "cellular"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "data"

    aput-object v3, v2, v4

    const-string v3, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x14

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "dark"

    aput-object v3, v2, v4

    const-string v3, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "night"

    aput-object v3, v2, v4

    const-string v3, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x16

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "eye"

    aput-object v3, v2, v4

    const-string v3, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "bright"

    aput-object v3, v2, v4

    const-string v3, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x18

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "text"

    aput-object v3, v2, v4

    const-string v3, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "display"

    aput-object v3, v2, v4

    const-string v3, "\u042d\u043a\u0440\u0430\u043d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sound"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "volume"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "silent"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "ring"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "hearing"

    aput-object v3, v2, v4

    const-string v3, "\u0417\u0432\u0443\u043a"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "music"

    aput-object v3, v2, v4

    const-string v3, "\u041c\u0435\u0434\u0438\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x20

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "media"

    aput-object v3, v2, v4

    const-string v3, "\u041c\u0435\u0434\u0438\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "play"

    aput-object v3, v2, v4

    const-string v3, "\u041c\u0435\u0434\u0438\u0430"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "focus"

    aput-object v3, v2, v4

    const-string v3, "\u0420\u0435\u0436\u0438\u043c\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "dnd"

    aput-object v3, v2, v4

    const-string v3, "\u0420\u0435\u0436\u0438\u043c\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x24

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "mode"

    aput-object v3, v2, v4

    const-string v3, "\u0420\u0435\u0436\u0438\u043c\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "sleep"

    aput-object v3, v2, v4

    const-string v3, "\u0420\u0435\u0436\u0438\u043c\u044b"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/EditCatalog;->KEYWORDS:[[Ljava/lang/String;

    .line 239
    const/16 v0, 0x13

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "alarm"

    aput-object v1, v0, v4

    const-string v1, "timer"

    aput-object v1, v0, v5

    const-string v1, "textsize"

    aput-object v1, v0, v6

    const-string v1, "voicememo"

    aput-object v1, v0, v7

    const-string v1, "darkmode"

    aput-object v1, v0, v8

    const/4 v1, 0x5

    const-string v2, "flashlight"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "screenrecord"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "stopwatch"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "quicknote"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "lowpower"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "scanner"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "mirroring"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "recognizemusic"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "calculator"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "camera"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "nowplaying"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "home"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "@WifiTile"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "@SBluetoothTile"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/EditCatalog;->FEATURED:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .prologue
    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    .line 169
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->labelPaint:Landroid/text/TextPaint;

    .line 172
    const/16 v0, 0x180

    new-array v0, v0, [Z

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->grid:[Z

    .line 250
    return-void
.end method

.method static build(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/EditCatalog;
    .registers 15

    .prologue
    .line 254
    new-instance v9, Ldev/flexy/controlcenter/EditCatalog;

    invoke-direct {v9}, Ldev/flexy/controlcenter/EditCatalog;-><init>()V

    .line 255
    new-instance v10, Ldev/flexy/controlcenter/EditCatalog$Section;

    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v10, v0, v1, v2}, Ldev/flexy/controlcenter/EditCatalog$Section;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 256
    iget-object v0, v9, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    sget-object v1, Ldev/flexy/controlcenter/EditCatalog;->ORDER:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_17
    if-ge v0, v2, :cond_38

    aget-object v3, v1, v0

    .line 258
    iget-object v4, v9, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    new-instance v5, Ldev/flexy/controlcenter/EditCatalog$Section;

    const/4 v6, 0x0

    aget-object v6, v3, v6

    const/4 v7, 0x1

    aget-object v7, v3, v7

    const/4 v8, 0x2

    aget-object v3, v3, v8

    const/16 v8, 0x10

    invoke-static {v3, v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v12

    long-to-int v3, v12

    invoke-direct {v5, v6, v7, v3}, Ldev/flexy/controlcenter/EditCatalog$Section;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 260
    :cond_38
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 261
    invoke-static {}, Ldev/flexy/controlcenter/Modules;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_45
    :goto_45
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ldev/flexy/controlcenter/Modules$Info;

    .line 263
    if-eqz v8, :cond_45

    :try_start_54
    iget-object v0, v8, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->isTileKind(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 264
    iget-object v0, v8, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    if-eqz v0, :cond_d8

    iget-object v0, v8, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    array-length v0, v0

    if-lez v0, :cond_d8

    iget-object v0, v8, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    const/4 v1, 0x0

    aget-object v0, v0, v1

    move-object v6, v0

    .line 266
    :goto_6b
    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    iget-object v1, v8, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    iget-object v2, v8, Ldev/flexy/controlcenter/Modules$Info;->title:Ljava/lang/String;

    invoke-static {v8}, Ldev/flexy/controlcenter/EditCatalog;->glyphOf(Ldev/flexy/controlcenter/Modules$Info;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    aget v5, v6, v5

    const/4 v7, 0x1

    aget v6, v6, v7

    .line 267
    invoke-static {v8}, Ldev/flexy/controlcenter/EditCatalog;->sectionOf(Ldev/flexy/controlcenter/Modules$Info;)Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/EditCatalog$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Mirror;IILjava/lang/String;)V

    .line 268
    const-string v1, "brightness"

    iget-object v2, v8, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e0

    .line 269
    const-string v1, "sun.max"

    iput-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    .line 270
    const/16 v1, -0x37ff

    iput v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I

    .line 278
    :cond_95
    :goto_95
    const-string v1, "textsize"

    iget-object v2, v8, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ab

    .line 280
    const/4 v1, 0x0

    sget-object v2, Ldev/flexy/controlcenter/CtlTextSizeModule;->STEPS:[F

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->steps:I

    .line 282
    :cond_ab
    iget-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->section:Ljava/lang/String;

    invoke-direct {v9, v1}, Ldev/flexy/controlcenter/EditCatalog;->section(Ljava/lang/String;)Ldev/flexy/controlcenter/EditCatalog$Section;

    move-result-object v1

    iget-object v1, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_54 .. :try_end_b9} :catch_ba

    goto :goto_45

    .line 284
    :catch_ba
    move-exception v0

    move-object v1, v0

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gallery kind "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v8, :cond_108

    iget-object v0, v8, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    :goto_cb
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_45

    .line 265
    :cond_d8
    const/4 v0, 0x2

    :try_start_d9
    new-array v0, v0, [I

    fill-array-data v0, :array_1f0

    move-object v6, v0

    goto :goto_6b

    .line 271
    :cond_e0
    const-string v1, "volume"

    iget-object v2, v8, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f4

    .line 272
    const-string v1, "speaker.wave.3"

    iput-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    .line 273
    const v1, -0xff3f19

    iput v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I

    goto :goto_95

    .line 274
    :cond_f4
    iget v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_95

    iget v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_95

    .line 275
    iget-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->glyph:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    .line 276
    const v1, -0xff7701

    iput v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I
    :try_end_107
    .catch Ljava/lang/Throwable; {:try_start_d9 .. :try_end_107} :catch_ba

    goto :goto_95

    .line 285
    :cond_108
    const/4 v0, 0x0

    goto :goto_cb

    .line 288
    :cond_10a
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 290
    :try_start_10f
    invoke-static {}, Ldev/flexy/controlcenter/EditTiles;->offered()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_117
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_160

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/EditTiles$Mirror;

    .line 291
    invoke-virtual {v4}, Ldev/flexy/controlcenter/EditTiles$Mirror;->kind()Ldev/flexy/controlcenter/EditTiles$Kind;

    move-result-object v0

    iget-object v7, v0, Ldev/flexy/controlcenter/EditTiles$Kind;->section:Ljava/lang/String;

    .line 293
    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tile:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Ldev/flexy/controlcenter/EditTiles$Mirror;->spec:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Ldev/flexy/controlcenter/EditTiles$Mirror;->title()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Ldev/flexy/controlcenter/EditTiles$Mirror;->glyphOn()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/EditCatalog$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Mirror;IILjava/lang/String;)V

    .line 295
    invoke-direct {v9, v7}, Ldev/flexy/controlcenter/EditCatalog;->section(Ljava/lang/String;)Ldev/flexy/controlcenter/EditCatalog$Section;

    move-result-object v1

    iget-object v1, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_159
    .catch Ljava/lang/Throwable; {:try_start_10f .. :try_end_159} :catch_15a

    goto :goto_117

    .line 298
    :catch_15a
    move-exception v0

    .line 299
    const-string v1, "gallery tiles"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 301
    :cond_160
    sget-object v3, Ldev/flexy/controlcenter/EditCatalog;->FEATURED:[Ljava/lang/String;

    array-length v4, v3

    const/4 v0, 0x0

    move v2, v0

    :goto_165
    if-ge v2, v4, :cond_173

    aget-object v5, v3, v2

    .line 302
    iget-object v0, v10, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xd

    if-lt v0, v1, :cond_197

    .line 322
    :cond_173
    iget-object v0, v9, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_17c
    if-ltz v1, :cond_1e7

    .line 323
    iget-object v0, v9, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_193

    iget-object v0, v9, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 322
    :cond_193
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_17c

    .line 303
    :cond_197
    const/4 v1, 0x0

    .line 304
    const-string v0, "@"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1ce

    .line 305
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 306
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1a9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ee

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 307
    iget-object v7, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget-object v7, v7, Ldev/flexy/controlcenter/EditTiles$Mirror;->cls:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1a9

    .line 320
    :goto_1bf
    if-eqz v0, :cond_1ca

    iget-object v1, v10, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/EditCatalog$Item;->copy()Ldev/flexy/controlcenter/EditCatalog$Item;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    :cond_1ca
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_165

    .line 313
    :cond_1ce
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1d2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ee

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 314
    iget-object v7, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->kind:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1d2

    goto :goto_1bf

    .line 325
    :cond_1e7
    invoke-direct {v9}, Ldev/flexy/controlcenter/EditCatalog;->sortSections()V

    .line 326
    invoke-direct {v9, p0}, Ldev/flexy/controlcenter/EditCatalog;->buildLabels(Ldev/flexy/controlcenter/CCView;)V

    .line 327
    return-object v9

    :cond_1ee
    move-object v0, v1

    goto :goto_1bf

    .line 265
    :array_1f0
    .array-data 4
        0x1
        0x1
    .end array-data
.end method

.method private buildLabels(Ldev/flexy/controlcenter/CCView;)V
    .registers 13

    .prologue
    const/4 v6, 0x0

    const/4 v10, 0x1

    const/high16 v5, 0x41300000    # 11.0f

    .line 409
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    .line 410
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->labelPaint:Landroid/text/TextPaint;

    mul-float v1, v5, v3

    const/16 v2, 0x190

    const/4 v4, -0x1

    invoke-static {v0, v1, v5, v2, v4}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 411
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontSpacing()F

    move-result v0

    .line 412
    cmpl-float v1, v0, v6

    if-lez v1, :cond_9e

    mul-float v1, v5, v3

    div-float v0, v1, v0

    move v1, v0

    .line 414
    :goto_21
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->ascent()F

    move-result v0

    neg-float v0, v0

    const v2, 0x4079eb85    # 3.905f

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog;->labelCap:F

    .line 415
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_35
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_af

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 416
    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_47
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 418
    :try_start_53
    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    if-ne v2, v10, :cond_a2

    const/high16 v2, 0x42a80000    # 84.0f

    .line 419
    :goto_59
    const/4 v6, 0x1

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 420
    iget-object v6, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    const/4 v7, 0x0

    iget-object v8, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    iget-object v9, p0, Ldev/flexy/controlcenter/EditCatalog;->labelPaint:Landroid/text/TextPaint;

    invoke-static {v6, v7, v8, v9, v2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 422
    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v6, 0x2

    .line 423
    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 424
    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v6, 0x0

    .line 425
    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v6, 0x0

    .line 426
    invoke-virtual {v2, v6, v1}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v6, 0x1

    .line 427
    invoke-virtual {v2, v6}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 428
    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    iput-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;
    :try_end_98
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_98} :catch_99

    goto :goto_47

    .line 429
    :catch_99
    move-exception v2

    .line 430
    const/4 v2, 0x0

    iput-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;

    goto :goto_47

    .line 412
    :cond_9e
    const/high16 v0, 0x3f800000    # 1.0f

    move v1, v0

    goto :goto_21

    .line 418
    :cond_a2
    :try_start_a2
    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I
    :try_end_a4
    .catch Ljava/lang/Throwable; {:try_start_a2 .. :try_end_a4} :catch_99

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    const v6, 0x42bbe666    # 93.95f

    mul-float/2addr v2, v6

    const/high16 v6, 0x42680000    # 58.0f

    add-float/2addr v2, v6

    goto :goto_59

    .line 434
    :cond_af
    return-void
.end method

.method private free(IIII)Z
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 542
    move v2, p2

    :goto_2
    add-int v1, p2, p4

    if-ge v2, v1, :cond_20

    .line 543
    const/16 v1, 0x60

    if-lt v2, v1, :cond_b

    .line 548
    :cond_a
    :goto_a
    return v0

    :cond_b
    move v1, p1

    .line 544
    :goto_c
    add-int v3, p1, p3

    if-ge v1, v3, :cond_1c

    .line 545
    iget-object v3, p0, Ldev/flexy/controlcenter/EditCatalog;->grid:[Z

    mul-int/lit8 v4, v2, 0x4

    add-int/2addr v4, v1

    aget-boolean v3, v3, v4

    if-nez v3, :cond_a

    .line 544
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 542
    :cond_1c
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2

    .line 548
    :cond_20
    const/4 v0, 0x1

    goto :goto_a
.end method

.method private static glyphOf(Ldev/flexy/controlcenter/Modules$Info;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 331
    iget-object v0, p0, Ldev/flexy/controlcenter/Modules$Info;->glyph:Ljava/lang/String;

    .line 332
    const-string v1, "connectivity"

    iget-object v2, p0, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v0, "antenna"

    .line 334
    :cond_e
    :goto_e
    return-object v0

    .line 333
    :cond_f
    const-string v1, "nowplaying"

    iget-object v2, p0, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string v0, "music.notes"

    goto :goto_e

    .line 334
    :cond_1c
    if-nez v0, :cond_e

    const-string v0, "circle.fill"

    goto :goto_e
.end method

.method static synthetic lambda$sortSections$0(Ljava/text/Collator;Ldev/flexy/controlcenter/EditCatalog$Section;Ldev/flexy/controlcenter/EditCatalog$Section;)I
    .registers 5

    .prologue
    .line 397
    iget-object v0, p1, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    iget-object v1, p2, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static norm(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 553
    if-nez p0, :cond_5

    const-string v0, ""

    .line 554
    :goto_4
    return-object v0

    :cond_5
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x451

    const/16 v2, 0x435

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_4
.end method

.method private pack(Ldev/flexy/controlcenter/EditCatalog$Section;FFF)I
    .registers 19

    .prologue
    .line 501
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->grid:[Z

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 502
    const/4 v0, 0x0

    .line 503
    const v1, 0x42bacccd    # 93.4f

    mul-float v6, v1, p4

    .line 504
    const v1, 0x42bbe666    # 93.95f

    mul-float v7, v1, p4

    .line 505
    const/high16 v1, 0x42680000    # 58.0f

    mul-float v8, v1, p4

    .line 506
    iget-object v1, p1, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v1, v0

    :cond_1c
    :goto_1c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ff

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 507
    iget-boolean v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    if-eqz v2, :cond_1c

    .line 508
    const/4 v3, -0x1

    .line 509
    const/4 v2, 0x0

    :goto_2e
    iget v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    add-int/2addr v4, v2

    const/16 v5, 0x60

    if-gt v4, v5, :cond_51

    if-gez v3, :cond_51

    .line 510
    const/4 v4, 0x0

    :goto_38
    iget v5, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    add-int/2addr v5, v4

    const/4 v10, 0x4

    if-gt v5, v10, :cond_4b

    .line 511
    iget v5, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    iget v10, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    invoke-direct {p0, v4, v2, v5, v10}, Ldev/flexy/controlcenter/EditCatalog;->free(IIII)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 512
    mul-int/lit8 v3, v2, 0x4

    add-int/2addr v3, v4

    .line 509
    :cond_4b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 510
    :cond_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 517
    :cond_51
    if-gez v3, :cond_57

    .line 518
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    goto :goto_1c

    .line 521
    :cond_57
    rem-int/lit8 v5, v3, 0x4

    .line 522
    div-int/lit8 v3, v3, 0x4

    move v2, v3

    .line 523
    :goto_5c
    iget v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    add-int/2addr v4, v3

    if-ge v2, v4, :cond_75

    move v4, v5

    .line 524
    :goto_62
    iget v10, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    add-int/2addr v10, v5

    if-ge v4, v10, :cond_72

    iget-object v10, p0, Ldev/flexy/controlcenter/EditCatalog;->grid:[Z

    mul-int/lit8 v11, v2, 0x4

    add-int/2addr v11, v4

    const/4 v12, 0x1

    aput-boolean v12, v10, v11

    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    .line 523
    :cond_72
    add-int/lit8 v2, v2, 0x1

    goto :goto_5c

    .line 526
    :cond_75
    iget v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 527
    int-to-float v2, v5

    mul-float/2addr v2, v7

    add-float v2, v2, p2

    .line 528
    int-to-float v3, v3

    mul-float/2addr v3, v6

    add-float v3, v3, p3

    .line 529
    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v5, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v5, v7

    add-float/2addr v5, v2

    add-float/2addr v5, v8

    iget v10, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    add-int/lit8 v10, v10, -0x1

    int-to-float v10, v10

    mul-float/2addr v10, v6

    add-float/2addr v10, v3

    add-float/2addr v10, v8

    invoke-virtual {v4, v2, v3, v5, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 530
    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x41280000    # 10.5f

    mul-float v3, v3, p4

    add-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/EditCatalog;->labelCap:F

    sub-float/2addr v2, v3

    iput v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->labelTop:F

    .line 531
    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;

    if-eqz v2, :cond_f3

    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 532
    :goto_b2
    iget-object v3, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;

    if-eqz v3, :cond_fa

    iget-object v3, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->label:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 533
    :goto_bd
    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    .line 534
    iget-object v5, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->hit:Landroid/graphics/RectF;

    iget-object v10, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    const/high16 v11, 0x40000000    # 2.0f

    div-float v11, v2, v11

    sub-float v11, v4, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    iget-object v11, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget-object v12, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->right:F

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v2, v13

    add-float/2addr v2, v4

    .line 535
    invoke-static {v12, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v4, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget v0, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->labelTop:F

    add-float/2addr v0, v3

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 534
    invoke-virtual {v5, v10, v11, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    goto/16 :goto_1c

    .line 531
    :cond_f3
    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    goto :goto_b2

    .line 532
    :cond_fa
    const/high16 v3, 0x41300000    # 11.0f

    mul-float v3, v3, p4

    goto :goto_bd

    .line 538
    :cond_ff
    return v1
.end method

.method private section(Ljava/lang/String;)Ldev/flexy/controlcenter/EditCatalog$Section;
    .registers 7

    .prologue
    const v3, -0x9c9c9a

    .line 354
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_b
    const-string p1, "\u0414\u0440\u0443\u0433\u0438\u0435"

    .line 355
    :cond_d
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 356
    iget-object v2, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->key:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 376
    :goto_27
    return-object v0

    .line 359
    :cond_28
    const-string v0, "\u0411\u044b\u0441\u0442\u0440\u044b\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 One UI"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 360
    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    const-string v1, "gear"

    const v2, -0xc16e01

    invoke-direct {v0, p1, v1, v2}, Ldev/flexy/controlcenter/EditCatalog$Section;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v1, v0

    .line 366
    :goto_3b
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 367
    const/4 v0, 0x0

    move v2, v0

    :goto_43
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_92

    .line 368
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->key:Ljava/lang/String;

    .line 369
    const-string v4, "\u0414\u0440\u0443\u0433\u0438\u0435"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6d

    const-string v4, "\u0411\u044b\u0441\u0442\u0440\u044b\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 One UI"

    .line 370
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    const-string v0, "\u0414\u0440\u0443\u0433\u0438\u0435"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8e

    .line 375
    :cond_6d
    :goto_6d
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move-object v0, v1

    .line 376
    goto :goto_27

    .line 361
    :cond_74
    const-string v0, "\u0414\u0440\u0443\u0433\u0438\u0435"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 362
    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    const-string v1, "ellipsis"

    invoke-direct {v0, p1, v1, v3}, Ldev/flexy/controlcenter/EditCatalog$Section;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v1, v0

    goto :goto_3b

    .line 364
    :cond_85
    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    const-string v1, "circle.fill"

    invoke-direct {v0, p1, v1, v3}, Ldev/flexy/controlcenter/EditCatalog$Section;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v1, v0

    goto :goto_3b

    .line 367
    :cond_8e
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_43

    :cond_92
    move v2, v3

    goto :goto_6d
.end method

.method static sectionOf(Ldev/flexy/controlcenter/Modules$Info;)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v7, 0x1

    const/4 v1, 0x0

    .line 339
    sget-object v2, Ldev/flexy/controlcenter/EditCatalog;->KIND_SECTION:[[Ljava/lang/String;

    array-length v3, v2

    move v0, v1

    :goto_6
    if-ge v0, v3, :cond_1a

    aget-object v4, v2, v0

    .line 340
    aget-object v5, v4, v1

    iget-object v6, p0, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    aget-object v0, v4, v7

    .line 349
    :goto_16
    return-object v0

    .line 339
    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 342
    :cond_1a
    iget-object v0, p0, Ldev/flexy/controlcenter/Modules$Info;->section:Ljava/lang/String;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Ldev/flexy/controlcenter/Modules$Info;->section:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 343
    iget-object v0, p0, Ldev/flexy/controlcenter/Modules$Info;->section:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/FeatureEdit$T;->secKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 345
    :cond_2d
    iget-object v0, p0, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 346
    sget-object v3, Ldev/flexy/controlcenter/EditCatalog;->KEYWORDS:[[Ljava/lang/String;

    array-length v4, v3

    move v0, v1

    :goto_39
    if-ge v0, v4, :cond_4b

    aget-object v5, v3, v0

    .line 347
    aget-object v6, v5, v1

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_48

    aget-object v0, v5, v7

    goto :goto_16

    .line 346
    :cond_48
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 349
    :cond_4b
    const-string v0, "\u0414\u0440\u0443\u0433\u0438\u0435"

    goto :goto_16
.end method

.method private sortSections()V
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 386
    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_b

    .line 405
    :cond_a
    :goto_a
    return-void

    .line 387
    :cond_b
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->locale()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v3

    .line 388
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Ljava/text/Collator;->setStrength(I)V

    .line 389
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 392
    iget-object v1, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v1, v0

    move-object v2, v0

    :goto_24
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 393
    iget-object v6, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3c

    if-nez v1, :cond_3c

    move-object v1, v0

    goto :goto_24

    .line 394
    :cond_3c
    const-string v6, "\u0414\u0440\u0443\u0433\u0438\u0435"

    iget-object v7, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->key:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_48

    move-object v2, v0

    goto :goto_24

    .line 395
    :cond_48
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4b} :catch_4c

    goto :goto_24

    .line 402
    :catch_4c
    move-exception v0

    .line 403
    const-string v1, "gallery: section order"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a

    .line 397
    :cond_53
    :try_start_53
    invoke-static {v3}, Ldev/flexy/controlcenter/EditCatalog$$Lambda$1;->lambdaFactory$(Ljava/text/Collator;)Ljava/util/Comparator;

    move-result-object v0

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 398
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 399
    if-eqz v1, :cond_66

    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 400
    :cond_66
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 401
    if-eqz v2, :cond_a

    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_72
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_72} :catch_4c

    goto :goto_a
.end method


# virtual methods
.method labelPaint()Landroid/text/TextPaint;
    .registers 2

    .prologue
    .line 438
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->labelPaint:Landroid/text/TextPaint;

    return-object v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 18

    .prologue
    .line 447
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 448
    if-eqz p2, :cond_5c

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/EditCatalog;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    .line 449
    :goto_f
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    if-eqz p3, :cond_60

    :cond_17
    const/4 v1, 0x1

    move v4, v1

    .line 450
    :goto_19
    const v1, 0x41d499a0

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v10

    .line 451
    const/4 v2, 0x0

    .line 452
    const/4 v1, 0x1

    .line 453
    const/4 v5, 0x1

    iput-boolean v5, p0, Ldev/flexy/controlcenter/EditCatalog;->nothing:Z

    .line 454
    iget-object v5, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v5, v1

    move v6, v2

    :cond_2d
    :goto_2d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_105

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 455
    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->shown:Z

    .line 456
    iget-object v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    .line 457
    if-eqz v12, :cond_63

    if-eqz v4, :cond_63

    .line 458
    iget-object v1, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/EditCatalog$Item;

    const/4 v7, 0x0

    iput-boolean v7, v1, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    goto :goto_4c

    .line 448
    :cond_5c
    const-string v1, ""

    move-object v3, v1

    goto :goto_f

    .line 449
    :cond_60
    const/4 v1, 0x0

    move v4, v1

    goto :goto_19

    .line 461
    :cond_63
    if-eqz p3, :cond_85

    iget-object v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_85

    .line 462
    iget-object v1, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_75
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/EditCatalog$Item;

    const/4 v7, 0x0

    iput-boolean v7, v1, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    goto :goto_75

    .line 465
    :cond_85
    const/4 v2, 0x0

    .line 466
    iget-object v7, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->items:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move v7, v2

    :goto_8d
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/EditCatalog$Item;

    .line 467
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a7

    iget-object v8, v2, Ldev/flexy/controlcenter/EditCatalog$Item;->key:Ljava/lang/String;

    invoke-virtual {v8, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_b2

    :cond_a7
    const/4 v8, 0x1

    :goto_a8
    iput-boolean v8, v2, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    .line 468
    iget-boolean v2, v2, Ldev/flexy/controlcenter/EditCatalog$Item;->shown:Z

    if-eqz v2, :cond_120

    add-int/lit8 v2, v7, 0x1

    :goto_b0
    move v7, v2

    .line 469
    goto :goto_8d

    .line 467
    :cond_b2
    const/4 v8, 0x0

    goto :goto_a8

    .line 470
    :cond_b4
    if-eqz v7, :cond_2d

    .line 471
    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->shown:Z

    .line 472
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/EditCatalog;->nothing:Z

    .line 474
    if-eqz v5, :cond_eb

    .line 475
    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->hairline:Z

    .line 476
    if-eqz v12, :cond_dd

    .line 477
    const/high16 v2, 0x42d90000    # 108.5f

    mul-float/2addr v2, v9

    .line 478
    const/4 v5, 0x0

    iput v5, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    move v5, v2

    .line 489
    :goto_ca
    const/4 v2, 0x0

    .line 490
    iput v5, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->top:F

    .line 491
    invoke-direct {p0, v1, v10, v5, v9}, Ldev/flexy/controlcenter/EditCatalog;->pack(Ldev/flexy/controlcenter/EditCatalog$Section;FFF)I

    move-result v6

    .line 492
    int-to-float v6, v6

    const v7, 0x42bacccd    # 93.4f

    mul-float/2addr v6, v7

    mul-float/2addr v6, v9

    add-float/2addr v6, v5

    .line 493
    iput v6, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->bottom:F

    move v5, v2

    .line 494
    goto/16 :goto_2d

    .line 480
    :cond_dd
    const v2, 0x42d6999a    # 107.3f

    mul-float/2addr v2, v9

    iput v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    .line 481
    iget v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    const/high16 v5, 0x42100000    # 36.0f

    mul-float/2addr v5, v9

    add-float/2addr v2, v5

    move v5, v2

    goto :goto_ca

    .line 484
    :cond_eb
    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->hairline:Z

    .line 485
    const v2, 0x4189999a    # 17.2f

    mul-float/2addr v2, v9

    add-float/2addr v2, v6

    iput v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->hairY:F

    .line 486
    iget v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->hairY:F

    const/high16 v5, 0x42240000    # 41.0f

    mul-float/2addr v5, v9

    add-float/2addr v2, v5

    iput v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->headerY:F

    .line 487
    iget v2, v1, Ldev/flexy/controlcenter/EditCatalog$Section;->hairY:F

    const/high16 v5, 0x429a0000    # 77.0f

    mul-float/2addr v5, v9

    add-float/2addr v2, v5

    move v5, v2

    goto :goto_ca

    .line 495
    :cond_105
    const/high16 v1, 0x42d90000    # 108.5f

    mul-float/2addr v1, v9

    const/high16 v2, 0x42200000    # 40.0f

    mul-float/2addr v2, v9

    add-float/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/EditCatalog;->nothingY:F

    .line 496
    iget-boolean v1, p0, Ldev/flexy/controlcenter/EditCatalog;->nothing:Z

    if-eqz v1, :cond_11b

    iget v1, p0, Ldev/flexy/controlcenter/EditCatalog;->nothingY:F

    const/high16 v2, 0x42200000    # 40.0f

    mul-float/2addr v2, v9

    add-float/2addr v1, v2

    :goto_118
    iput v1, p0, Ldev/flexy/controlcenter/EditCatalog;->height:F

    .line 497
    return-void

    .line 496
    :cond_11b
    const/high16 v1, 0x42700000    # 60.0f

    mul-float/2addr v1, v9

    add-float/2addr v1, v6

    goto :goto_118

    :cond_120
    move v2, v7

    goto :goto_b0
.end method

.method sectionTitles()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 559
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 560
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog;->sections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditCatalog$Section;

    .line 561
    iget-object v3, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    iget-object v0, v0, Ldev/flexy/controlcenter/EditCatalog$Section;->title:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 563
    :cond_25
    return-object v1
.end method
