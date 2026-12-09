.class final Ldev/flexy/controlcenter/NcTapGuard;
.super Ljava/lang/Object;
.source "NcTapGuard.java"


# static fields
.field private static final CLICKER:Ljava/lang/String; = "com.android.systemui.statusbar.notification.NotificationClicker"

.field private static lastLog:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method static synthetic access$000()J
    .registers 2

    .line 16
    sget-wide v0, Ldev/flexy/controlcenter/NcTapGuard;->lastLog:J

    return-wide v0
.end method

.method static synthetic access$002(J)J
    .registers 2

    .line 16
    sput-wide p0, Ldev/flexy/controlcenter/NcTapGuard;->lastLog:J

    return-wide p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 26
    :try_start_0
    const-string v0, "com.android.systemui.statusbar.notification.NotificationClicker"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 27
    const-string v0, "onClick"

    new-instance v1, Ldev/flexy/controlcenter/NcTapGuard$1;

    invoke-direct {v1}, Ldev/flexy/controlcenter/NcTapGuard$1;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object p0

    .line 43
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification center: tap guard "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " hooks"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_33

    .line 47
    goto :goto_39

    .line 45
    :catchall_33
    move-exception p0

    .line 46
    const-string v0, "notification center: no com.android.systemui.statusbar.notification.NotificationClicker"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    :goto_39
    return-void
.end method
