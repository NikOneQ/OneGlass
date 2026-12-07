.class Ldev/flexy/controlcenter/NcIcons$7;
.super Ljava/lang/Object;
.source "NcIcons.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcIcons;->onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 446
    iput-object p1, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    iput-object p2, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 449
    iget-object v0, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    iget-object v1, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$uri:Landroid/net/Uri;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->square(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NcIcons;->access$500(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 450
    nop

    .line 451
    const/4 v1, 0x0

    if-eqz v0, :cond_77

    .line 452
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v3}, Ldev/flexy/controlcenter/NcIcons;->access$600(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 453
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v4}, Ldev/flexy/controlcenter/NcIcons;->access$600(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pkg:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 454
    :try_start_4c
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_51
    .catchall {:try_start_4c .. :try_end_51} :catchall_67

    .line 455
    :try_start_51
    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x64

    invoke-virtual {v0, v5, v6, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v5
    :try_end_59
    .catchall {:try_start_51 .. :try_end_59} :catchall_5d

    .line 456
    :try_start_59
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_67

    .line 458
    goto :goto_69

    .line 454
    :catchall_5d
    move-exception v5

    :try_start_5e
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_62

    goto :goto_66

    :catchall_62
    move-exception v4

    :try_start_63
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_66
    throw v5
    :try_end_67
    .catchall {:try_start_63 .. :try_end_67} :catchall_67

    .line 456
    :catchall_67
    move-exception v4

    .line 457
    move v5, v1

    .line 459
    :goto_69
    if-eqz v5, :cond_72

    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_72

    const/4 v1, 0x1

    .line 460
    :cond_72
    if-nez v1, :cond_77

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 462
    :cond_77
    nop

    .line 463
    if-eqz v1, :cond_81

    iget-object v2, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$app:Landroid/content/Context;

    iget-object v3, p0, Ldev/flexy/controlcenter/NcIcons$7;->val$pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NcIcons;->unpack(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NcIcons;->access$700(Landroid/content/Context;Ljava/lang/String;)V

    .line 464
    :cond_81
    # getter for: Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NcIcons;->access$1000()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Ldev/flexy/controlcenter/NcIcons$7$1;

    invoke-direct {v3, p0, v1, v0}, Ldev/flexy/controlcenter/NcIcons$7$1;-><init>(Ldev/flexy/controlcenter/NcIcons$7;ZLandroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 475
    return-void
.end method
