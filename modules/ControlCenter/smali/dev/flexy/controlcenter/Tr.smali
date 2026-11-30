.class final Ldev/flexy/controlcenter/Tr;
.super Ljava/lang/Object;
.source "Tr.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Tr$Holder;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method static get(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 24
    add-int/lit8 v1, p1, -0x3

    .line 25
    if-ltz v1, :cond_7

    const/4 v0, 0x3

    if-le v1, v0, :cond_8

    .line 28
    :cond_7
    :goto_7
    return-object p0

    .line 26
    :cond_8
    sget-object v0, Ldev/flexy/controlcenter/Tr$Holder;->MAP:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 27
    if-eqz v0, :cond_18

    aget-object v0, v0, v1

    .line 28
    :goto_14
    if-eqz v0, :cond_7

    move-object p0, v0

    goto :goto_7

    .line 27
    :cond_18
    const/4 v0, 0x0

    goto :goto_14
.end method

.method static isTranslation(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 33
    sget-object v0, Ldev/flexy/controlcenter/Tr$Holder;->MAP:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 34
    if-nez v0, :cond_d

    move v0, v1

    .line 38
    :goto_c
    return v0

    .line 35
    :cond_d
    array-length v3, v0

    move v2, v1

    :goto_f
    if-ge v2, v3, :cond_1e

    aget-object v4, v0, v2

    .line 36
    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    const/4 v0, 0x1

    goto :goto_c

    .line 35
    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_1e
    move v0, v1

    .line 38
    goto :goto_c
.end method

.method static size()I
    .registers 1

    .prologue
    .line 43
    sget-object v0, Ldev/flexy/controlcenter/Tr$Holder;->MAP:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method
