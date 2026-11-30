.class final Ldev/flexy/controlcenter/FocusModes$NameWords;
.super Ljava/lang/Object;
.source "FocusModes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/FocusModes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NameWords"
.end annotation


# static fields
.field static final FOLDED:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 1274
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes$NameWords;->folded()[[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FocusModes$NameWords;->FOLDED:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 1273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static folded()[[Ljava/lang/String;
    .registers 10

    .prologue
    const/16 v6, 0x2a

    const/16 v5, 0x7e

    const/4 v1, 0x0

    .line 1277
    # getter for: Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->access$100()[[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    new-array v7, v0, [[Ljava/lang/String;

    move v0, v1

    .line 1278
    :goto_d
    # getter for: Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->access$100()[[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v0, v2, :cond_78

    .line 1279
    # getter for: Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->access$100()[[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v0

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/String;

    aput-object v2, v7, v0

    move v2, v1

    .line 1280
    :goto_20
    # getter for: Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->access$100()[[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v0

    array-length v3, v3

    if-ge v2, v3, :cond_75

    .line 1281
    # getter for: Ldev/flexy/controlcenter/FocusModes;->NAME_WORDS:[[Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->access$100()[[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v0

    aget-object v3, v3, v2

    .line 1282
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v5, :cond_5b

    move v4, v5

    .line 1283
    :goto_38
    if-ne v4, v5, :cond_68

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 1285
    :cond_3f
    :goto_3f
    aget-object v8, v7, v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ldev/flexy/controlcenter/FocusModes;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v2

    .line 1280
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 1282
    :cond_5b
    const-string v4, "*"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_65

    move v4, v6

    goto :goto_38

    :cond_65
    const/16 v4, 0x20

    goto :goto_38

    .line 1284
    :cond_68
    if-ne v4, v6, :cond_3f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v3, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_3f

    .line 1278
    :cond_75
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 1288
    :cond_78
    return-object v7
.end method
