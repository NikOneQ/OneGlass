.class final Ldev/flexy/controlcenter/CtlApps;
.super Ljava/lang/Object;
.source "CtlApps.java"


# static fields
.field static final KINDS:[Ljava/lang/String;

.field static final PREF_PREFIX:Ljava/lang/String; = "app."

.field static final TITLES:[[Ljava/lang/String;

.field private static volatile chosen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field private static loaded:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v3, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 30
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "translate"

    aput-object v1, v0, v4

    const-string v1, "home"

    aput-object v1, v0, v5

    const-string v1, "recognizemusic"

    aput-object v1, v0, v6

    const-string v1, "voicememo"

    aput-object v1, v0, v3

    const-string v1, "magnifier"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "quicknote"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "googlewallet"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/CtlApps;->KINDS:[Ljava/lang/String;

    .line 41
    const/4 v0, 0x7

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0447\u0438\u043a\u0430"

    aput-object v2, v1, v4

    const-string v2, "Translator app"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u00ab\u0414\u043e\u043c\u00bb"

    aput-object v2, v1, v4

    const-string v2, "Home app"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0440\u0430\u0441\u043f\u043e\u0437\u043d\u0430\u0432\u0430\u043d\u0438\u044f \u043c\u0443\u0437\u044b\u043a\u0438"

    aput-object v2, v1, v4

    const-string v2, "Recognize Music app"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u0438\u043a\u0442\u043e\u0444\u043e\u043d\u0430"

    aput-object v2, v1, v4

    const-string v2, "Voice Memo app"

    aput-object v2, v1, v5

    aput-object v1, v0, v3

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043b\u0443\u043f\u044b"

    aput-object v2, v1, v4

    const-string v2, "Magnifier app"

    aput-object v2, v1, v5

    aput-object v1, v0, v7

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u043b\u044f \u0437\u0430\u043c\u0435\u0442\u043e\u043a"

    aput-object v3, v2, v4

    const-string v3, "Quick Note app"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043a\u043e\u0448\u0435\u043b\u044c\u043a\u0430"

    aput-object v3, v2, v4

    const-string v3, "Wallet app"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/CtlApps;->TITLES:[[Ljava/lang/String;

    .line 52
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CtlApps;->chosen:Ljava/util/Map;

    .line 54
    const-string v0, ""

    sput-object v0, Ldev/flexy/controlcenter/CtlApps;->loaded:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    return-void
.end method

.method static encode(Ljava/util/Map;)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/16 v8, 0x3d

    const/16 v7, 0x3b

    .line 64
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    if-nez p0, :cond_e

    const-string v0, ""

    .line 74
    :goto_d
    return-object v0

    .line 66
    :cond_e
    sget-object v3, Ldev/flexy/controlcenter/CtlApps;->KINDS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v0, 0x0

    move v1, v0

    :goto_13
    if-ge v1, v4, :cond_63

    aget-object v5, v3, v1

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "app."

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 68
    instance-of v6, v0, Ljava/lang/String;

    if-nez v6, :cond_36

    .line 66
    :cond_32
    :goto_32
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_13

    .line 69
    :cond_36
    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_32

    invoke-virtual {v0, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gez v6, :cond_32

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gez v6, :cond_32

    .line 71
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_57

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 72
    :cond_57
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_32

    .line 74
    :cond_63
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d
.end method

.method static set(Ljava/lang/String;)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 82
    if-nez p0, :cond_5

    const-string p0, ""

    .line 83
    :cond_5
    sget-object v0, Ldev/flexy/controlcenter/CtlApps;->loaded:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 103
    :goto_d
    return-void

    .line 84
    :cond_e
    sput-object p0, Ldev/flexy/controlcenter/CtlApps;->loaded:Ljava/lang/String;

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 87
    :try_start_15
    const-string v2, ";"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v4, v1

    :goto_1d
    if-ge v4, v6, :cond_63

    aget-object v1, v5, v4

    .line 88
    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 89
    if-gtz v2, :cond_2d

    .line 87
    :cond_29
    :goto_29
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_1d

    .line 90
    :cond_2d
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 91
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 92
    const/16 v1, 0x2f

    invoke-virtual {v3, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 93
    if-ltz v8, :cond_70

    const/4 v1, 0x0

    invoke-virtual {v3, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .line 94
    :goto_46
    if-ltz v8, :cond_72

    add-int/lit8 v1, v8, 0x1

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 95
    :goto_4e
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_29

    .line 96
    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_5c} :catch_5d

    goto :goto_29

    .line 98
    :catch_5d
    move-exception v1

    .line 99
    const-string v2, "ctl apps: parse"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    :cond_63
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6d

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    :cond_6d
    sput-object v0, Ldev/flexy/controlcenter/CtlApps;->chosen:Ljava/util/Map;

    goto :goto_d

    :cond_70
    move-object v2, v3

    .line 93
    goto :goto_46

    .line 94
    :cond_72
    :try_start_72
    const-string v1, ""
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_74} :catch_5d

    goto :goto_4e
.end method

.method static start(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 112
    :try_start_2
    sget-object v0, Ldev/flexy/controlcenter/CtlApps;->chosen:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ComponentName;

    .line 113
    if-nez v0, :cond_e

    move v0, v1

    .line 128
    :goto_d
    return v0

    .line 114
    :cond_e
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 115
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_35

    .line 116
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "android.intent.category.LAUNCHER"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 117
    invoke-virtual {v4, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 118
    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_35

    move v0, v2

    goto :goto_d

    .line 121
    :cond_35
    invoke-static {v3}, Ldev/flexy/controlcenter/Launch;->app(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 122
    if-eqz v0, :cond_43

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_43

    move v0, v2

    goto :goto_d

    .line 123
    :cond_43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ctl apps: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " cannot be started, automatic"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/LaunchActions;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_6a} :catch_6c

    :goto_6a
    move v0, v1

    .line 128
    goto :goto_d

    .line 125
    :catch_6c
    move-exception v0

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ctl apps: start "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6a
.end method
