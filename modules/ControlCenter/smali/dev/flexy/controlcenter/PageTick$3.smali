.class Ldev/flexy/controlcenter/PageTick$3;
.super Ljava/lang/Object;
.source "PageTick.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PageTick;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Ldev/flexy/controlcenter/PageTick$3;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 192
    nop

    .line 193
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Ldev/flexy/controlcenter/PageTick$3;->val$c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    # getter for: Ldev/flexy/controlcenter/PageTick;->VALUES:Landroid/net/Uri;
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$400()Landroid/net/Uri;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_4e

    .line 194
    if-eqz v1, :cond_48

    :try_start_16
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Landroid/database/Cursor;->getColumnCount()I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_48

    .line 195
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    const/4 v4, 0x2

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/4 v5, 0x3

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    filled-new-array {v2, v3, v4, v5}, [I

    move-result-object v0
    :try_end_3b
    .catchall {:try_start_16 .. :try_end_3b} :catchall_3c

    goto :goto_48

    .line 193
    :catchall_3c
    move-exception v2

    if-eqz v1, :cond_47

    :try_start_3f
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_47

    :catchall_43
    move-exception v1

    :try_start_44
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_47
    :goto_47
    throw v2

    .line 197
    :cond_48
    :goto_48
    if-eqz v1, :cond_4d

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4d
    .catchall {:try_start_44 .. :try_end_4d} :catchall_4e

    .line 199
    :cond_4d
    goto :goto_54

    .line 197
    :catchall_4e
    move-exception v1

    .line 198
    const-string v2, "page tick: settings not readable"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 200
    :goto_54
    nop

    .line 201
    if-nez v0, :cond_58

    return-void

    .line 202
    :cond_58
    # getter for: Ldev/flexy/controlcenter/PageTick;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->access$800()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/PageTick$3$1;

    invoke-direct {v2, p0, v0}, Ldev/flexy/controlcenter/PageTick$3$1;-><init>(Ldev/flexy/controlcenter/PageTick$3;[I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 214
    return-void
.end method
