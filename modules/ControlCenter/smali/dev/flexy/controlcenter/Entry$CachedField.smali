.class final Ldev/flexy/controlcenter/Entry$CachedField;
.super Ljava/lang/Object;
.source "Entry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CachedField"
.end annotation


# instance fields
.field private field:Ljava/lang/reflect/Field;

.field private forClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private missingLogged:Z

.field private final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 295
    iput-object p1, p0, Ldev/flexy/controlcenter/Entry$CachedField;->name:Ljava/lang/String;

    .line 296
    return-void
.end method

.method private find(Ljava/lang/Object;)Ljava/lang/reflect/Field;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 350
    if-nez p1, :cond_4

    .line 366
    :goto_3
    return-object v0

    .line 351
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 352
    iget-object v2, p0, Ldev/flexy/controlcenter/Entry$CachedField;->forClass:Ljava/lang/Class;

    if-eq v1, v2, :cond_29

    .line 353
    iput-object v1, p0, Ldev/flexy/controlcenter/Entry$CachedField;->forClass:Ljava/lang/Class;

    .line 354
    iput-object v0, p0, Ldev/flexy/controlcenter/Entry$CachedField;->field:Ljava/lang/reflect/Field;

    move-object v0, v1

    .line 355
    :goto_11
    if-eqz v0, :cond_29

    iget-object v1, p0, Ldev/flexy/controlcenter/Entry$CachedField;->field:Ljava/lang/reflect/Field;

    if-nez v1, :cond_29

    .line 357
    :try_start_17
    iget-object v1, p0, Ldev/flexy/controlcenter/Entry$CachedField;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 358
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 359
    iput-object v1, p0, Ldev/flexy/controlcenter/Entry$CachedField;->field:Ljava/lang/reflect/Field;
    :try_end_23
    .catch Ljava/lang/NoSuchFieldException; {:try_start_17 .. :try_end_23} :catch_2c
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_23} :catch_28

    .line 355
    :goto_23
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_11

    .line 361
    :catch_28
    move-exception v0

    .line 366
    :cond_29
    iget-object v0, p0, Ldev/flexy/controlcenter/Entry$CachedField;->field:Ljava/lang/reflect/Field;

    goto :goto_3

    .line 360
    :catch_2c
    move-exception v1

    goto :goto_23
.end method


# virtual methods
.method get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 299
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Entry$CachedField;->find(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 300
    if-nez v1, :cond_8

    .line 304
    :goto_7
    return-object v0

    .line 302
    :cond_8
    :try_start_8
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_b} :catch_d

    move-result-object v0

    goto :goto_7

    .line 303
    :catch_d
    move-exception v1

    goto :goto_7
.end method

.method getBoolean(Ljava/lang/Object;Z)Z
    .registers 5

    .prologue
    .line 321
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Entry$CachedField;->find(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 322
    if-nez v0, :cond_44

    .line 323
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Entry$CachedField;->missingLogged:Z

    if-nez v0, :cond_43

    if-eqz p1, :cond_43

    .line 324
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Entry$CachedField;->missingLogged:Z

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no field "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/Entry$CachedField;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 333
    :cond_43
    :goto_43
    return p2

    .line 331
    :cond_44
    :try_start_44
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_44 .. :try_end_47} :catch_49

    move-result p2

    goto :goto_43

    .line 332
    :catch_49
    move-exception v0

    goto :goto_43
.end method

.method getFloat(Ljava/lang/Object;F)F
    .registers 4

    .prologue
    .line 310
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Entry$CachedField;->find(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 311
    if-nez v0, :cond_7

    .line 315
    :goto_6
    return p2

    .line 313
    :cond_7
    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_a} :catch_c

    move-result p2

    goto :goto_6

    .line 314
    :catch_c
    move-exception v0

    goto :goto_6
.end method

.method getInt(Ljava/lang/Object;I)I
    .registers 6

    .prologue
    .line 340
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Entry$CachedField;->find(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 341
    if-nez v0, :cond_7

    .line 345
    :goto_6
    return p2

    .line 343
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_15

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    :goto_13
    move p2, v0

    goto :goto_6

    :cond_15
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_1c} :catch_1e

    move-result v0

    goto :goto_13

    .line 344
    :catch_1e
    move-exception v0

    goto :goto_6
.end method
