.class final Ldev/flexy/controlcenter/NcIcons;
.super Ljava/lang/Object;
.source "NcIcons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/NcIcons$Text;,
        Ldev/flexy/controlcenter/NcIcons$App;
    }
.end annotation


# static fields
.field private static final DIR:Ljava/lang/String; = "nc_icons"

.field static final LIST:Ljava/lang/String; = "/nc_icons"

.field private static final MAIN:Landroid/os/Handler;

.field static final ONE:Ljava/lang/String; = "/nc_icon"

.field static final PAGE:Ljava/lang/String; = "nc_icons"

.field private static final REQUEST:I = 0x4e43

.field private static final ROW_COLOR:I = -0xc4d0

.field static final SETTINGS:Landroid/net/Uri;

.field private static final SIZE:I = 0xc0

.field private static apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/NcIcons$App;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingPkg:Ljava/lang/String;

.field private static pendingView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 58
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;

    .line 67
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .registers 1

    .line 54
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$002(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 54
    sput-object p0, Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V
    .registers 3

    .line 54
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->show(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 4

    .line 54
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->choose(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 2

    .line 54
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcIcons;->square(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/content/Context;)Ljava/io/File;
    .registers 1

    .line 54
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 54
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$600(Landroid/content/Context;)V
    .registers 1

    .line 54
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .registers 1

    .line 54
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z
    .registers 12

    .line 187
    if-eqz p2, :cond_50

    const-string v0, "nc_icons"

    iget-object v1, p2, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_50

    .line 188
    :cond_d
    invoke-static {p1}, Ldev/flexy/controlcenter/NcIcons;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;

    move-result-object v6

    .line 189
    iget-object p2, p2, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    .line 190
    invoke-static {p0, p2}, Ldev/flexy/controlcenter/SettingsActivity;->access$9002(Ldev/flexy/controlcenter/SettingsActivity;Landroid/widget/LinearLayout;)Landroid/widget/EditText;

    move-result-object v0

    .line 191
    iget-object v1, v6, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v1}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v3

    .line 192
    iget-object v1, v3, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v4, v6, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    invoke-virtual {p1, v1, v4, v2}, Ldev/flexy/controlcenter/Rows;->row(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v4

    .line 193
    iget-object v1, v6, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Ldev/flexy/controlcenter/Rows;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    .line 194
    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 195
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 196
    new-instance v8, Ldev/flexy/controlcenter/NcIcons$2;

    invoke-direct {v8, v0, v7, v3, p2}, Ldev/flexy/controlcenter/NcIcons$2;-><init>(Landroid/widget/EditText;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Section;Landroid/widget/TextView;)V

    .line 212
    new-instance p2, Ldev/flexy/controlcenter/NcIcons$3;

    invoke-direct {p2, v8}, Ldev/flexy/controlcenter/NcIcons$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 226
    new-instance p2, Ldev/flexy/controlcenter/NcIcons$4;

    move-object v1, p2

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/NcIcons$4;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Section;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/NcIcons$Text;Ljava/util/List;Ljava/lang/Runnable;)V

    invoke-static {p0, p2}, Ldev/flexy/controlcenter/NcIcons;->withApps(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 254
    const/4 p0, 0x1

    return p0

    .line 187
    :cond_50
    :goto_50
    const/4 p0, 0x0

    return p0
.end method

.method private static changed(Landroid/content/Context;)V
    .registers 3

    .line 378
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 381
    goto :goto_c

    .line 379
    :catchall_b
    move-exception p0

    .line 382
    :goto_c
    return-void
.end method

.method private static choose(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$Text;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;)V
    .registers 8

    .line 266
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 267
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_2a

    .line 268
    iget-object p1, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-static {p0, p1, p3}, Ldev/flexy/controlcenter/NcIcons;->pick(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 269
    return-void

    .line 271
    :cond_2a
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p2, Ldev/flexy/controlcenter/NcIcons$App;->label:Ljava/lang/String;

    .line 272
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    filled-new-array {v2, p1}, [Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2, p3, v0}, Ldev/flexy/controlcenter/NcIcons$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/io/File;)V

    .line 273
    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 282
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 283
    return-void
.end method

.method private static dir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 114
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "nc_icons"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 116
    :cond_14
    return-object v0
.end method

.method static synthetic lambda$choose$0(Landroid/app/Activity;Ldev/flexy/controlcenter/NcIcons$App;Landroid/widget/ImageView;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 274
    if-nez p5, :cond_8

    .line 275
    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->pick(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;)V

    goto :goto_13

    .line 277
    :cond_8
    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    .line 278
    iget-object p1, p1, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 279
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->changed(Landroid/content/Context;)V

    .line 281
    :goto_13
    return-void
.end method

.method static load(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 136
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 137
    :try_start_9
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    const-string v1, "/nc_icons"

    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 139
    if-nez v8, :cond_27

    .line 159
    if-eqz v8, :cond_26

    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_c8

    .line 139
    :cond_26
    return-void

    .line 140
    :cond_27
    :goto_27
    :try_start_27
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 141
    const/4 v9, 0x0

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 142
    invoke-interface {v8, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 143
    invoke-virtual {v6, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 144
    invoke-interface {p2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 145
    if-eqz v0, :cond_50

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, v11

    if-nez v0, :cond_50

    invoke-interface {p1, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    goto :goto_27

    .line 146
    :cond_50
    nop

    .line 147
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->SETTINGS:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "/nc_icon"

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "p"

    .line 148
    invoke-virtual {v0, v1, v10}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 147
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_74
    .catchall {:try_start_27 .. :try_end_74} :catchall_bc

    .line 149
    if-eqz v0, :cond_94

    :try_start_76
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_94

    .line 150
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    .line 151
    if-eqz v1, :cond_94

    array-length v2, v1

    invoke-static {v1, v9, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_87
    .catchall {:try_start_76 .. :try_end_87} :catchall_88

    goto :goto_95

    .line 147
    :catchall_88
    move-exception p0

    if-eqz v0, :cond_93

    :try_start_8b
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p1

    :try_start_90
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p0

    .line 153
    :cond_94
    const/4 v1, 0x0

    :goto_95
    if-eqz v0, :cond_9a

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 154
    :cond_9a
    if-eqz v1, :cond_a6

    .line 155
    invoke-interface {p1, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a6
    .catchall {:try_start_90 .. :try_end_a6} :catchall_bc

    .line 158
    :cond_a6
    goto :goto_27

    .line 159
    :cond_a7
    if-eqz v8, :cond_ac

    :try_start_a9
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_c8

    .line 161
    :cond_ac
    nop

    .line 162
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, v6}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 163
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, v6}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 164
    return-void

    .line 137
    :catchall_bc
    move-exception p0

    if-eqz v8, :cond_c7

    :try_start_bf
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_c3

    goto :goto_c7

    :catchall_c3
    move-exception p1

    :try_start_c4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c7
    :goto_c7
    throw p0
    :try_end_c8
    .catchall {:try_start_c4 .. :try_end_c8} :catchall_c8

    .line 159
    :catchall_c8
    move-exception p0

    .line 160
    return-void
.end method

.method static mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Rows$Card;)V
    .registers 13

    .line 173
    invoke-static {p1}, Ldev/flexy/controlcenter/NcIcons;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;

    move-result-object v0

    .line 174
    nop

    .line 175
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 176
    const/4 v2, 0x0

    if-eqz v1, :cond_28

    array-length v3, v1

    move v4, v2

    :goto_12
    if-ge v2, v3, :cond_27

    aget-object v5, v1, v2

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    add-int/lit8 v4, v4, 0x1

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_27
    move v2, v4

    .line 177
    :cond_28
    iget-object v7, v0, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    if-lez v2, :cond_31

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :cond_31
    iget-object v0, v0, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    :goto_33
    move-object v8, v0

    new-instance v9, Ldev/flexy/controlcenter/NcIcons$1;

    invoke-direct {v9, p0}, Ldev/flexy/controlcenter/NcIcons$1;-><init>(Ldev/flexy/controlcenter/SettingsActivity;)V

    const v5, -0xc4d0

    const-string v6, "bell"

    move-object v3, p1

    move-object v4, p2

    invoke-virtual/range {v3 .. v9}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 184
    return-void
.end method

.method static onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .registers 6

    .line 305
    const/16 v0, 0x4e43

    if-eq p1, v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 306
    :cond_6
    sget-object p1, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 307
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 308
    if-eqz p3, :cond_11

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 309
    :cond_11
    const/4 p3, -0x1

    const/4 v1, 0x1

    if-ne p2, p3, :cond_2e

    if-eqz v0, :cond_2e

    if-nez p1, :cond_1a

    goto :goto_2e

    .line 310
    :cond_1a
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 311
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Ldev/flexy/controlcenter/NcIcons$5;

    invoke-direct {p3, p0, v0, p1}, Ldev/flexy/controlcenter/NcIcons$5;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    const-string p0, "nc-icon"

    invoke-direct {p2, p3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 340
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 341
    return v1

    .line 309
    :cond_2e
    :goto_2e
    return v1
.end method

.method private static pick(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 5

    .line 286
    const-string v0, "image/*"

    sput-object p1, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 287
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Ldev/flexy/controlcenter/NcIcons;->pendingView:Ljava/lang/ref/WeakReference;

    .line 289
    const/16 p1, 0x4e43

    :try_start_d
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 290
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 292
    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_20

    .line 300
    goto :goto_34

    .line 293
    :catchall_20
    move-exception p2

    .line 295
    :try_start_21
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 296
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 295
    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_30

    .line 299
    goto :goto_34

    .line 297
    :catchall_30
    move-exception p0

    .line 298
    const/4 p0, 0x0

    sput-object p0, Ldev/flexy/controlcenter/NcIcons;->pendingPkg:Ljava/lang/String;

    .line 301
    :goto_34
    return-void
.end method

.method static query(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;
    .registers 10

    .line 83
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 84
    :cond_4
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 85
    const-string v2, "/nc_icons"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, ".png"

    if-eqz v2, :cond_58

    .line 86
    new-instance p1, Landroid/database/MatrixCursor;

    const-string v0, "pkg"

    const-string v1, "stamp"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 87
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 88
    if-eqz p0, :cond_57

    .line 89
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_2c
    if-ge v2, v0, :cond_57

    aget-object v4, p0, v2

    .line 90
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 91
    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3b

    goto :goto_54

    .line 92
    :cond_3b
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 89
    :goto_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    .line 95
    :cond_57
    return-object p1

    .line 97
    :cond_58
    const-string v2, "/nc_icon"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bc

    .line 98
    const-string v0, "p"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 99
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "png"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 100
    if-eqz p1, :cond_bb

    invoke-static {p1}, Ldev/flexy/controlcenter/NcIcons;->safe(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7a

    goto :goto_bb

    .line 101
    :cond_7a
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_9b

    return-object v0

    .line 103
    :cond_9b
    :try_start_9b
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a0
    .catchall {:try_start_9b .. :try_end_a0} :catchall_b9

    .line 104
    :try_start_a0
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->read(Ljava/io/InputStream;)[B

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_ab
    .catchall {:try_start_a0 .. :try_end_ab} :catchall_af

    .line 105
    :try_start_ab
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_b9

    .line 107
    goto :goto_ba

    .line 103
    :catchall_af
    move-exception p1

    :try_start_b0
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_b4

    goto :goto_b8

    :catchall_b4
    move-exception p0

    :try_start_b5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b8
    throw p1
    :try_end_b9
    .catchall {:try_start_b5 .. :try_end_b9} :catchall_b9

    .line 105
    :catchall_b9
    move-exception p0

    .line 108
    :goto_ba
    return-object v0

    .line 100
    :cond_bb
    :goto_bb
    return-object v0

    .line 110
    :cond_bc
    return-object v0
.end method

.method private static read(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 125
    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 127
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 128
    :cond_14
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static safe(Ljava/lang/String;)Z
    .registers 2

    .line 120
    const-string v0, "[A-Za-z0-9_.]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static show(Landroid/content/Context;Landroid/widget/ImageView;Ldev/flexy/controlcenter/NcIcons$App;)V
    .registers 7

    .line 259
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p2, Ldev/flexy/controlcenter/NcIcons$App;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 260
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    .line 261
    :goto_2e
    if-eqz v0, :cond_3d

    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p2, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_42

    .line 262
    :cond_3d
    iget-object p0, p2, Ldev/flexy/controlcenter/NcIcons$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 263
    :goto_42
    return-void
.end method

.method private static square(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 11

    .line 347
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 348
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 349
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_a0

    .line 350
    :try_start_11
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_94

    .line 351
    if-eqz v3, :cond_19

    :try_start_16
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 352
    :cond_19
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 353
    if-gtz v1, :cond_24

    return-object v0

    .line 354
    :cond_24
    nop

    .line 355
    :goto_25
    mul-int/lit8 v3, v2, 0x2

    div-int v4, v1, v3

    const/16 v5, 0xc0

    if-lt v4, v5, :cond_2f

    move v2, v3

    goto :goto_25

    .line 356
    :cond_2f
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 357
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 359
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_3e
    .catchall {:try_start_16 .. :try_end_3e} :catchall_a0

    .line 360
    :try_start_3e
    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_88

    .line 361
    if-eqz p0, :cond_47

    :try_start_44
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 362
    :cond_47
    if-nez p1, :cond_4a

    return-object v0

    .line 363
    :cond_4a
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 364
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v1, p0

    const/4 v2, 0x2

    div-int/2addr v1, v2

    .line 365
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    sub-int/2addr v3, p0

    div-int/2addr v3, v2

    .line 366
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v5, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 367
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v7, Landroid/graphics/Rect;

    add-int v8, v1, p0

    add-int/2addr p0, v3

    invoke-direct {v7, v1, v3, v8, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v5, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v6, p1, v7, p0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 369
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_87
    .catchall {:try_start_44 .. :try_end_87} :catchall_a0

    .line 370
    return-object v4

    .line 359
    :catchall_88
    move-exception p1

    if-eqz p0, :cond_93

    :try_start_8b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p0

    :try_start_90
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw p1
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_a0

    .line 349
    :catchall_94
    move-exception p0

    if-eqz v3, :cond_9f

    :try_start_97
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_9b

    goto :goto_9f

    :catchall_9b
    move-exception p1

    :try_start_9c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9f
    :goto_9f
    throw p0
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_a0

    .line 371
    :catchall_a0
    move-exception p0

    .line 372
    return-object v0
.end method

.method private static text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;
    .registers 4

    .line 446
    nop

    .line 448
    const/4 v0, 0x0

    :try_start_2
    iget-object p0, p0, Ldev/flexy/controlcenter/Rows;->ui:Ldev/flexy/controlcenter/Ui;

    iget-object p0, p0, Ldev/flexy/controlcenter/Ui;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    .line 449
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1b

    .line 452
    goto :goto_1e

    .line 450
    :catchall_1b
    move-exception p0

    const-string p0, "en"

    .line 453
    :goto_1e
    new-instance v1, Ldev/flexy/controlcenter/NcIcons$Text;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/NcIcons$Text;-><init>(Ldev/flexy/controlcenter/NcIcons$1;)V

    .line 454
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_112

    :cond_2b
    goto :goto_67

    :sswitch_2c
    const-string v2, "ru"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_68

    :sswitch_35
    const-string v0, "pt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x2

    goto :goto_68

    :sswitch_3f
    const-string v0, "in"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x3

    goto :goto_68

    :sswitch_49
    const-string v0, "id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x4

    goto :goto_68

    :sswitch_53
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x1

    goto :goto_68

    :sswitch_5d
    const-string v0, "ar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v0, 0x5

    goto :goto_68

    :goto_67
    const/4 v0, -0x1

    :goto_68
    const-string p0, "One UI"

    packed-switch v0, :pswitch_data_12c

    .line 502
    const-string v0, "Notification Icons"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 503
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 504
    const-string p0, "On the right, the icon the notification center shows now. Tap an app to pick your own picture (its middle square) or go back to One UI\'s icon."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 505
    const-string p0, "Loading\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 506
    const-string p0, "No Results"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 507
    const-string p0, "Choose Picture"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 508
    const-string p0, "Use One UI\'s Icon"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    goto/16 :goto_110

    .line 493
    :pswitch_89
    const-string v0, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 494
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 495
    const-string p0, "\u0639\u0644\u0649 \u0627\u0644\u064a\u0645\u064a\u0646 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629 \u0627\u0644\u062a\u064a \u064a\u0639\u0631\u0636\u0647\u0627 \u0645\u0631\u0643\u0632 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0627\u0644\u0622\u0646. \u0627\u0646\u0642\u0631 \u0639\u0644\u0649 \u062a\u0637\u0628\u064a\u0642 \u0644\u0627\u062e\u062a\u064a\u0627\u0631 \u0635\u0648\u0631\u062a\u0643 (\u0627\u0644\u0645\u0631\u0628\u0639 \u0627\u0644\u0623\u0648\u0633\u0637) \u0623\u0648 \u0644\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0623\u064a\u0642\u0648\u0646\u0629 One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 496
    const-string p0, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u062d\u0645\u064a\u0644\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 497
    const-string p0, "\u0644\u0627 \u0646\u062a\u0627\u0626\u062c"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 498
    const-string p0, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0635\u0648\u0631\u0629"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 499
    const-string p0, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0623\u064a\u0642\u0648\u0646\u0629 One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 500
    goto :goto_110

    .line 484
    :pswitch_a4
    const-string v0, "Ikon notifikasi"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 485
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 486
    const-string p0, "Di kanan, ikon yang dipakai pusat notifikasi sekarang. Ketuk aplikasi untuk memilih gambar sendiri (persegi tengah) atau kembali ke ikon One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 487
    const-string p0, "Memuat\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 488
    const-string p0, "Tidak ada hasil"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 489
    const-string p0, "Pilih gambar"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 490
    const-string p0, "Kembali ke ikon One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 491
    goto :goto_110

    .line 474
    :pswitch_bf
    const-string v0, "\u00cdcones das notifica\u00e7\u00f5es"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 475
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 476
    const-string p0, "\u00c0 direita, o \u00edcone que a central de notifica\u00e7\u00f5es usa agora. Toque num app para escolher sua imagem (o quadrado central) ou voltar ao do One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 477
    const-string p0, "Carregando\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 478
    const-string p0, "Nenhum resultado"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 479
    const-string p0, "Escolher imagem"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 480
    const-string p0, "Voltar ao \u00edcone do One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 481
    goto :goto_110

    .line 465
    :pswitch_da
    const-string v0, "Iconos de notificaciones"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 466
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 467
    const-string p0, "A la derecha, el icono que usa ahora el centro de notificaciones. Toca una app para elegir tu imagen (el cuadrado central) o volver al de One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 468
    const-string p0, "Cargando\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 469
    const-string p0, "Sin resultados"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 470
    const-string p0, "Elegir imagen"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 471
    const-string p0, "Volver al icono de One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 472
    goto :goto_110

    .line 456
    :pswitch_f5
    const-string v0, "\u0418\u043a\u043e\u043d\u043a\u0438 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439"

    iput-object v0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    .line 457
    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->standard:Ljava/lang/String;

    .line 458
    const-string p0, "\u0421\u043f\u0440\u0430\u0432\u0430 \u2014 \u0438\u043a\u043e\u043d\u043a\u0430, \u043a\u043e\u0442\u043e\u0440\u0443\u044e \u0446\u0435\u043d\u0442\u0440 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0439 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441\u0435\u0439\u0447\u0430\u0441. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435, \u0447\u0442\u043e\u0431\u044b \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0441\u0432\u043e\u044e \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443 (\u0431\u0435\u0440\u0451\u0442\u0441\u044f \u0441\u0435\u0440\u0435\u0434\u0438\u043d\u0430, \u043a\u0432\u0430\u0434\u0440\u0430\u0442) \u0438\u043b\u0438 \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438\u043a\u043e\u043d\u043a\u0443 One UI."

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->footer:Ljava/lang/String;

    .line 459
    const-string p0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->loading:Ljava/lang/String;

    .line 460
    const-string p0, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->noResults:Ljava/lang/String;

    .line 461
    const-string p0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->pick:Ljava/lang/String;

    .line 462
    const-string p0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0438\u043a\u043e\u043d\u043a\u0443 One UI"

    iput-object p0, v1, Ldev/flexy/controlcenter/NcIcons$Text;->reset:Ljava/lang/String;

    .line 463
    nop

    .line 511
    :goto_110
    return-object v1

    nop

    :sswitch_data_112
    .sparse-switch
        0xc31 -> :sswitch_5d
        0xcae -> :sswitch_53
        0xd1b -> :sswitch_49
        0xd25 -> :sswitch_3f
        0xe04 -> :sswitch_35
        0xe43 -> :sswitch_2c
    .end sparse-switch

    :pswitch_data_12c
    .packed-switch 0x0
        :pswitch_f5
        :pswitch_da
        :pswitch_bf
        :pswitch_a4
        :pswitch_a4
        :pswitch_89
    .end packed-switch
.end method

.method static title(Ldev/flexy/controlcenter/Rows;)Ljava/lang/String;
    .registers 1

    .line 169
    invoke-static {p0}, Ldev/flexy/controlcenter/NcIcons;->text(Ldev/flexy/controlcenter/Rows;)Ldev/flexy/controlcenter/NcIcons$Text;

    move-result-object p0

    iget-object p0, p0, Ldev/flexy/controlcenter/NcIcons$Text;->title:Ljava/lang/String;

    return-object p0
.end method

.method private static withApps(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 5

    .line 386
    sget-object v0, Ldev/flexy/controlcenter/NcIcons;->apps:Ljava/util/List;

    if-eqz v0, :cond_8

    .line 387
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 388
    return-void

    .line 390
    :cond_8
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 391
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 392
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ldev/flexy/controlcenter/NcIcons$6;

    invoke-direct {v2, v0, p0, p1}, Ldev/flexy/controlcenter/NcIcons$6;-><init>(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/Runnable;)V

    const-string p0, "nc-icon-apps"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 436
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 437
    return-void
.end method
