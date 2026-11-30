.class final Ldev/flexy/controlcenter/ConnMenus;
.super Ljava/lang/Object;
.source "ConnMenus.java"


# static fields
.field private static final LIST_MAX:I = 0x40

.field private static final LIST_WIDTH:F = 253.0f


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method static airplane()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 257
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$12;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0
.end method

.method static bluetooth()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 128
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    const/high16 v1, 0x437d0000    # 253.0f

    .line 159
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->width(F)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-virtual {v0}, Ldev/flexy/controlcenter/ConnMenu;->devices()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    .line 160
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    .line 128
    return-object v0
.end method

.method static cellular()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 166
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$7;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0
.end method

.method static forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 59
    if-nez p0, :cond_4

    .line 78
    :goto_3
    return-object v0

    .line 60
    :cond_4
    const/4 v1, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_8a

    :cond_c
    :goto_c
    packed-switch v1, :pswitch_data_ac

    goto :goto_3

    .line 62
    :pswitch_10
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->wifi()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 60
    :sswitch_15
    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x0

    goto :goto_c

    :sswitch_1f
    const-string v2, "bluetooth"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x1

    goto :goto_c

    :sswitch_29
    const-string v2, "cellular"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x2

    goto :goto_c

    :sswitch_33
    const-string v2, "hotspot"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x3

    goto :goto_c

    :sswitch_3d
    const-string v2, "vpn"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x4

    goto :goto_c

    :sswitch_47
    const-string v2, "nfc"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x5

    goto :goto_c

    :sswitch_51
    const-string v2, "share"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x6

    goto :goto_c

    :sswitch_5b
    const-string v2, "airplane"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v1, 0x7

    goto :goto_c

    .line 64
    :pswitch_65
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->bluetooth()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 66
    :pswitch_6a
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->cellular()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 68
    :pswitch_6f
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->hotspot()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 70
    :pswitch_74
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->vpn()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 72
    :pswitch_79
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->nfc()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 74
    :pswitch_7e
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->quickShare()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto :goto_3

    .line 76
    :pswitch_83
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->airplane()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    goto/16 :goto_3

    .line 60
    nop

    :sswitch_data_8a
    .sparse-switch
        -0x36a22696 -> :sswitch_29
        -0x285a60ae -> :sswitch_5b
        0x1a9ab -> :sswitch_47
        0x1c8f4 -> :sswitch_3d
        0x37af15 -> :sswitch_15
        0x6854fdf -> :sswitch_51
        0x418a9ecf -> :sswitch_33
        0x755ac2ae -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_ac
    .packed-switch 0x0
        :pswitch_10
        :pswitch_65
        :pswitch_6a
        :pswitch_6f
        :pswitch_74
        :pswitch_79
        :pswitch_7e
        :pswitch_83
    .end packed-switch
.end method

.method private static glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .prologue
    .line 50
    :try_start_0
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    if-eqz p2, :cond_8

    invoke-static {p0, p2, p3}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_8} :catch_9

    .line 55
    :cond_8
    :goto_8
    return-void

    .line 52
    :catch_9
    move-exception v0

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "conn: glyph "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method static hotspot()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 209
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$8;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$9;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    .line 221
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    .line 209
    return-object v0
.end method

.method static synthetic lambda$airplane$35()Z
    .registers 1

    .prologue
    .line 258
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    return v0
.end method

.method static synthetic lambda$airplane$36(Z)V
    .registers 1

    .prologue
    .line 260
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setAirplane(Z)V

    return-void
.end method

.method static synthetic lambda$airplane$37()V
    .registers 1

    .prologue
    .line 259
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_f

    const/4 v0, 0x1

    .line 260
    :goto_7
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$20;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    .line 261
    return-void

    .line 259
    :cond_f
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static synthetic lambda$airplane$38()V
    .registers 3

    .prologue
    .line 264
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.WIRELESS_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$airplane$39(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 5

    .prologue
    .line 258
    const-string v0, "airplane"

    sget-object v1, Ldev/flexy/controlcenter/Text;->AIRPLANE:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$17;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$18;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {p0, v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 262
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 263
    const/4 v0, 0x0

    sget-object v1, Ldev/flexy/controlcenter/ConnText;->CONN_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$19;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 265
    return-void
.end method

.method static synthetic lambda$bluetooth$10()V
    .registers 1

    .prologue
    .line 130
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    if-nez v0, :cond_f

    const/4 v0, 0x1

    .line 131
    :goto_7
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$39;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    .line 132
    return-void

    .line 130
    :cond_f
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static synthetic lambda$bluetooth$11(Ldev/flexy/controlcenter/ConnBluetooth$Dev;)V
    .registers 1

    .prologue
    .line 140
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnBluetooth;->toggle(Ldev/flexy/controlcenter/ConnBluetooth$Dev;)V

    return-void
.end method

.method static synthetic lambda$bluetooth$12()V
    .registers 3

    .prologue
    .line 158
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.BLUETOOTH_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$bluetooth$13(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 10

    .prologue
    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 129
    const-string v0, "bluetooth"

    sget-object v1, Ldev/flexy/controlcenter/Text;->BLUETOOTH:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$35;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$36;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v4

    invoke-virtual {p0, v0, v1, v2, v4}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 133
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    if-eqz v0, :cond_99

    .line 134
    sget-object v4, Ldev/flexy/controlcenter/ConnBluetooth;->devs:Ljava/util/List;

    .line 135
    const/4 v0, 0x0

    .line 136
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v0

    :goto_1f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;

    .line 137
    const/16 v2, 0x40

    if-lt v1, v2, :cond_4b

    .line 150
    :cond_2f
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 151
    sget-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->loaded:Z

    if-eqz v0, :cond_96

    sget-object v0, Ldev/flexy/controlcenter/ConnText;->NO_DEVICES:Ljava/lang/String;

    :goto_3b
    invoke-virtual {p0, v3, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 156
    :cond_3e
    :goto_3e
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 157
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->BT_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$38;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v3, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 159
    return-void

    .line 140
    :cond_4b
    iget-object v2, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$37;->lambdaFactory$(Ldev/flexy/controlcenter/ConnBluetooth$Dev;)Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual {p0, v3, v2, v6}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v6

    .line 141
    iput-boolean v8, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    .line 142
    iput-boolean v8, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->oneLine:Z

    .line 143
    iput-boolean v8, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->checkRight:Z

    .line 144
    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    iput-boolean v2, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    .line 145
    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    if-eqz v2, :cond_8a

    iget v2, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->battery:I

    if-ltz v2, :cond_8a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->battery:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "%"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_7c
    iput-object v2, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    .line 146
    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connecting:Z

    if-eqz v2, :cond_8c

    sget-object v0, Ldev/flexy/controlcenter/ConnText;->CONNECTING:Ljava/lang/String;

    .line 147
    :goto_84
    iput-object v0, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    .line 148
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    .line 149
    goto :goto_1f

    :cond_8a
    move-object v2, v3

    .line 145
    goto :goto_7c

    .line 147
    :cond_8c
    iget-boolean v0, v0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    if-eqz v0, :cond_93

    sget-object v0, Ldev/flexy/controlcenter/ConnText;->CONNECTED:Ljava/lang/String;

    goto :goto_84

    :cond_93
    sget-object v0, Ldev/flexy/controlcenter/Text;->NOT_CONNECTED:Ljava/lang/String;

    goto :goto_84

    .line 151
    :cond_96
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    goto :goto_3b

    .line 154
    :cond_99
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->BT_OFF:Ljava/lang/String;

    invoke-virtual {p0, v3, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    goto :goto_3e
.end method

.method static synthetic lambda$bluetooth$14()V
    .registers 0

    .prologue
    .line 159
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->start()V

    return-void
.end method

.method static synthetic lambda$bluetooth$15()V
    .registers 0

    .prologue
    .line 160
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->stop()V

    return-void
.end method

.method static synthetic lambda$bluetooth$8()Z
    .registers 1

    .prologue
    .line 129
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    return v0
.end method

.method static synthetic lambda$bluetooth$9(Z)V
    .registers 1

    .prologue
    .line 131
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setBluetooth(Z)V

    return-void
.end method

.method static synthetic lambda$cellular$16()Z
    .registers 1

    .prologue
    .line 170
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-eqz v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method static synthetic lambda$cellular$17(Z)V
    .registers 1

    .prologue
    .line 174
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setMobileData(Z)V

    return-void
.end method

.method static synthetic lambda$cellular$18()V
    .registers 1

    .prologue
    .line 172
    const-string v0, "cellular"

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 175
    :goto_8
    return-void

    .line 173
    :cond_9
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-nez v0, :cond_18

    const/4 v0, 0x1

    .line 174
    :goto_10
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$34;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_8

    .line 173
    :cond_18
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static synthetic lambda$cellular$19(Ldev/flexy/controlcenter/ConnState$Sim;)V
    .registers 2

    .prologue
    .line 181
    iget v0, p0, Ldev/flexy/controlcenter/ConnState$Sim;->subId:I

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->setDataSim(I)V

    return-void
.end method

.method static synthetic lambda$cellular$20()V
    .registers 3

    .prologue
    .line 199
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.DATA_USAGE_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.settings.DATA_ROAMING_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "android.settings.WIRELESS_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$cellular$21(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 167
    sget-object v5, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 168
    const-string v0, "cellular"

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v0

    .line 169
    const-string v1, "cellular"

    sget-object v6, Ldev/flexy/controlcenter/Text;->MOBILE_DATA:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$30;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v7

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$31;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v8

    invoke-virtual {p0, v1, v6, v7, v8}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v1

    .line 176
    iput-boolean v0, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 177
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sims:Ljava/util/List;

    .line 178
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v6, 0x2

    if-lt v1, v6, :cond_6d

    .line 180
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnState$Sim;

    .line 181
    iget-object v1, v0, Ldev/flexy/controlcenter/ConnState$Sim;->name:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$32;->lambdaFactory$(Ldev/flexy/controlcenter/ConnState$Sim;)Ljava/lang/Runnable;

    move-result-object v7

    invoke-virtual {p0, v4, v1, v7}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v7

    .line 182
    iput-boolean v2, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    .line 183
    iget v1, v0, Ldev/flexy/controlcenter/ConnState$Sim;->subId:I

    sget v8, Ldev/flexy/controlcenter/ConnState;->dataSubId:I

    if-ne v1, v8, :cond_67

    move v1, v2

    :goto_49
    iput-boolean v1, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    .line 184
    iget-object v1, v0, Ldev/flexy/controlcenter/ConnState$Sim;->carrier:Ljava/lang/String;

    if-eqz v1, :cond_69

    iget-object v1, v0, Ldev/flexy/controlcenter/ConnState$Sim;->carrier:Ljava/lang/String;

    iget-object v8, v0, Ldev/flexy/controlcenter/ConnState$Sim;->name:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    .line 185
    iget-object v0, v0, Ldev/flexy/controlcenter/ConnState$Sim;->carrier:Ljava/lang/String;

    :goto_5b
    iput-object v0, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    .line 186
    iget-boolean v0, v5, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_6b

    move v0, v2

    :goto_62
    iput-boolean v0, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 187
    iput-boolean v2, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    goto :goto_2a

    :cond_67
    move v1, v3

    .line 183
    goto :goto_49

    :cond_69
    move-object v0, v4

    .line 185
    goto :goto_5b

    :cond_6b
    move v0, v3

    .line 186
    goto :goto_62

    .line 189
    :cond_6d
    iget-boolean v0, v5, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v0, :cond_b3

    .line 191
    iget-boolean v0, v5, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-eqz v0, :cond_ae

    iget-boolean v0, v5, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_ae

    invoke-static {}, Ldev/flexy/controlcenter/ConnTelephony;->label()Ljava/lang/String;

    move-result-object v0

    .line 192
    :goto_7d
    iget-object v1, v5, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    if-eqz v1, :cond_9c

    .line 193
    if-eqz v0, :cond_b0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v5, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 194
    :cond_9c
    :goto_9c
    if-eqz v0, :cond_a1

    invoke-virtual {p0, v4, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 198
    :cond_a1
    :goto_a1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 199
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->DATA_OPTIONS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$33;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v4, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 203
    return-void

    :cond_ae
    move-object v0, v4

    .line 191
    goto :goto_7d

    .line 193
    :cond_b0
    iget-object v0, v5, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    goto :goto_9c

    .line 196
    :cond_b3
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->NO_SIM:Ljava/lang/String;

    invoke-virtual {p0, v4, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    goto :goto_a1
.end method

.method static synthetic lambda$hotspot$22()Z
    .registers 1

    .prologue
    .line 210
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    return v0
.end method

.method static synthetic lambda$hotspot$23()V
    .registers 0

    .prologue
    .line 211
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleHotspot()V

    return-void
.end method

.method static synthetic lambda$hotspot$24()V
    .registers 3

    .prologue
    .line 218
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.WIFI_AP_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.settings.TETHER_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "android.settings.WIRELESS_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$hotspot$25(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 210
    const-string v0, "hotspot"

    sget-object v1, Ldev/flexy/controlcenter/Text;->HOTSPOT:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$27;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$28;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {p0, v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v1

    .line 212
    const-string v0, "hotspot"

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-eqz v0, :cond_40

    :cond_1f
    const/4 v0, 0x1

    :goto_20
    iput-boolean v0, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 213
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-eqz v0, :cond_33

    .line 214
    sget v0, Ldev/flexy/controlcenter/ConnState;->hotspotClients:I

    .line 215
    if-lez v0, :cond_42

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnText;->connections(I)Ljava/lang/String;

    move-result-object v0

    :goto_30
    invoke-virtual {p0, v4, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 217
    :cond_33
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 218
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->HOTSPOT_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$29;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v4, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 221
    return-void

    .line 212
    :cond_40
    const/4 v0, 0x0

    goto :goto_20

    .line 215
    :cond_42
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->NO_CLIENTS:Ljava/lang/String;

    goto :goto_30
.end method

.method static synthetic lambda$hotspot$26()V
    .registers 0

    .prologue
    .line 221
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changed()V

    return-void
.end method

.method static synthetic lambda$level$43(I)V
    .registers 1

    .prologue
    .line 286
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState;->setQuickShare(I)V

    return-void
.end method

.method static synthetic lambda$nfc$31()Z
    .registers 1

    .prologue
    .line 244
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->nfc:Z

    return v0
.end method

.method static synthetic lambda$nfc$32()V
    .registers 0

    .prologue
    .line 245
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleNfc()V

    return-void
.end method

.method static synthetic lambda$nfc$33()V
    .registers 3

    .prologue
    .line 249
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.NFC_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.settings.WIRELESS_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$nfc$34(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 244
    const-string v0, "nfc"

    sget-object v1, Ldev/flexy/controlcenter/Text;->NFC:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$21;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$22;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {p0, v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v0

    .line 246
    sget-object v1, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 247
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    if-nez v0, :cond_22

    sget-object v0, Ldev/flexy/controlcenter/ConnText;->UNAVAILABLE:Ljava/lang/String;

    invoke-virtual {p0, v4, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 248
    :cond_22
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 249
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->NFC_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$23;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v4, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 251
    return-void
.end method

.method static synthetic lambda$quickShare$40()V
    .registers 0

    .prologue
    .line 278
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareSettings()V

    return-void
.end method

.method static synthetic lambda$quickShare$41(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 273
    const-string v0, "airdrop"

    sget-object v1, Ldev/flexy/controlcenter/Text;->QUICK_SHARE:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, v2, v2}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 274
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/ConnMenus;->level(Ldev/flexy/controlcenter/ConnMenu;Ljava/lang/String;I)V

    .line 275
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/ConnMenus;->level(Ldev/flexy/controlcenter/ConnMenu;Ljava/lang/String;I)V

    .line 276
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/ConnMenus;->level(Ldev/flexy/controlcenter/ConnMenu;Ljava/lang/String;I)V

    .line 277
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 278
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$16;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v2, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 279
    return-void
.end method

.method static synthetic lambda$quickShare$42()V
    .registers 0

    .prologue
    .line 280
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changed()V

    .line 281
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->probeQuickShareSettings()V

    .line 282
    return-void
.end method

.method static synthetic lambda$vpn$27()Z
    .registers 1

    .prologue
    .line 230
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    return v0
.end method

.method static synthetic lambda$vpn$28()V
    .registers 0

    .prologue
    .line 231
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleVpn()V

    return-void
.end method

.method static synthetic lambda$vpn$29()V
    .registers 3

    .prologue
    .line 236
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.VPN_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$vpn$30(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 230
    const-string v0, "vpn"

    sget-object v1, Ldev/flexy/controlcenter/Text;->VPN:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$24;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$25;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {p0, v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v0

    .line 232
    sget-object v1, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 233
    const-string v0, "vpn"

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v4, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 234
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 235
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->VPN_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$26;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v4, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 237
    return-void
.end method

.method static synthetic lambda$wifi$0()Z
    .registers 1

    .prologue
    .line 86
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    return v0
.end method

.method static synthetic lambda$wifi$1(Z)V
    .registers 1

    .prologue
    .line 89
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setWifi(Z)V

    return-void
.end method

.method static synthetic lambda$wifi$2()V
    .registers 1

    .prologue
    .line 87
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-nez v0, :cond_14

    const/4 v0, 0x1

    .line 88
    :goto_7
    if-eqz v0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->wifiTurnedOn()V

    .line 89
    :cond_c
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$44;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    .line 90
    return-void

    .line 87
    :cond_14
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static synthetic lambda$wifi$3(Ldev/flexy/controlcenter/ConnWifi$Net;Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 3

    .prologue
    .line 98
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnWifi;->join(Ldev/flexy/controlcenter/ConnWifi$Net;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p1}, Ldev/flexy/controlcenter/ConnMenu;->dismiss()V

    .line 99
    :cond_9
    return-void
.end method

.method static synthetic lambda$wifi$4()V
    .registers 3

    .prologue
    .line 120
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.WIFI_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$wifi$5(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 11

    .prologue
    const/4 v9, 0x2

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x1

    .line 86
    const-string v0, "wifi"

    sget-object v1, Ldev/flexy/controlcenter/Text;->WIFI:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$40;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v3

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$41;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {p0, v0, v1, v3, v5}, Ldev/flexy/controlcenter/ConnMenu;->header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 91
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-eqz v0, :cond_8c

    .line 92
    sget-object v5, Ldev/flexy/controlcenter/ConnWifi;->nets:Ljava/util/List;

    .line 94
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v2

    :goto_20
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnWifi$Net;

    .line 95
    const/16 v3, 0x40

    if-lt v1, v3, :cond_4c

    .line 112
    :cond_30
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 113
    sget-boolean v0, Ldev/flexy/controlcenter/ConnWifi;->waiting:Z

    if-eqz v0, :cond_89

    sget-object v0, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    :goto_3c
    invoke-virtual {p0, v8, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 118
    :cond_3f
    :goto_3f
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->separator()V

    .line 119
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->WIFI_SETTINGS:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$43;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {p0, v8, v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 121
    return-void

    .line 96
    :cond_4c
    iget-object v3, v0, Ldev/flexy/controlcenter/ConnWifi$Net;->title:Ljava/lang/String;

    invoke-virtual {p0, v8, v3, v8}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v7

    .line 97
    invoke-static {v0, p0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$42;->lambdaFactory$(Ldev/flexy/controlcenter/ConnWifi$Net;Ldev/flexy/controlcenter/ConnMenu;)Ljava/lang/Runnable;

    move-result-object v3

    iput-object v3, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    .line 100
    iput-boolean v4, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    .line 101
    iput-boolean v4, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->oneLine:Z

    .line 103
    iput-boolean v4, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    .line 104
    iget v3, v0, Ldev/flexy/controlcenter/ConnWifi$Net;->state:I

    if-ne v3, v9, :cond_7d

    move v3, v4

    :goto_63
    iput-boolean v3, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    .line 106
    iget v3, v0, Ldev/flexy/controlcenter/ConnWifi$Net;->state:I

    if-ne v3, v4, :cond_7f

    sget-object v3, Ldev/flexy/controlcenter/ConnText;->CONNECTING:Ljava/lang/String;

    .line 107
    :goto_6b
    iput-object v3, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    .line 108
    iget v3, v0, Ldev/flexy/controlcenter/ConnWifi$Net;->level:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    .line 109
    iget-boolean v0, v0, Ldev/flexy/controlcenter/ConnWifi$Net;->secured:Z

    iput-boolean v0, v7, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    .line 110
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    .line 111
    goto :goto_20

    :cond_7d
    move v3, v2

    .line 104
    goto :goto_63

    .line 107
    :cond_7f
    iget v3, v0, Ldev/flexy/controlcenter/ConnWifi$Net;->state:I

    if-ne v3, v9, :cond_86

    sget-object v3, Ldev/flexy/controlcenter/ConnText;->CONNECTED:Ljava/lang/String;

    goto :goto_6b

    :cond_86
    sget-object v3, Ldev/flexy/controlcenter/Text;->NOT_CONNECTED:Ljava/lang/String;

    goto :goto_6b

    .line 113
    :cond_89
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->NO_NETWORKS:Ljava/lang/String;

    goto :goto_3c

    .line 116
    :cond_8c
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->WIFI_OFF:Ljava/lang/String;

    invoke-virtual {p0, v8, v0}, Ldev/flexy/controlcenter/ConnMenu;->info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;

    goto :goto_3f
.end method

.method static synthetic lambda$wifi$6()V
    .registers 0

    .prologue
    .line 121
    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->start()V

    return-void
.end method

.method static synthetic lambda$wifi$7()V
    .registers 0

    .prologue
    .line 122
    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->stop()V

    return-void
.end method

.method private static level(Ldev/flexy/controlcenter/ConnMenu;Ljava/lang/String;I)V
    .registers 6

    .prologue
    const/4 v0, 0x1

    .line 286
    const/4 v1, 0x0

    invoke-static {p2}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$15;->lambdaFactory$(I)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {p0, v1, p1, v2}, Ldev/flexy/controlcenter/ConnMenu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v1

    .line 287
    iput-boolean v0, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    .line 288
    sget v2, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    if-ne v2, p2, :cond_13

    :goto_10
    iput-boolean v0, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    .line 289
    return-void

    .line 288
    :cond_13
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static nfc()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 243
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$11;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0
.end method

.method static quickShare()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 272
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$13;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$14;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    .line 279
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    .line 272
    return-object v0
.end method

.method static registerGlyphs()V
    .registers 4

    .prologue
    .line 35
    const-string v0, "conn.lock"

    const-string v1, "lock"

    const-string v2, "lock.fill"

    const v3, 0x1003a1

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 36
    const-string v0, "conn.wifi"

    const-string v1, "wifi"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 37
    const-string v0, "conn.headphones"

    const-string v1, "headphones"

    const-string v2, "headphones"

    const v3, 0x100448

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 38
    const-string v0, "conn.watch"

    const-string v1, "watch"

    const-string v2, "applewatch"

    const v3, 0x1007e4

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 39
    const-string v0, "conn.car"

    const-string v1, "car"

    const-string v2, "car.fill"

    const v3, 0x100659

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 40
    const-string v0, "conn.laptop"

    const-string v1, "laptop"

    const-string v2, "laptopcomputer"

    const v3, 0x1007db

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 41
    const-string v0, "conn.phone"

    const-string v1, "phone"

    const-string v2, "iphone"

    const v3, 0x1007dc

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 42
    const-string v0, "conn.tv"

    const-string v1, "tv"

    const-string v2, "tv"

    const v3, 0x1003b2

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 43
    const-string v0, "conn.speaker"

    const-string v1, "speaker.device"

    const-string v2, "hifispeaker.fill"

    const v3, 0x10074f

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 44
    const-string v0, "conn.keyboard"

    const-string v1, "bluetooth"

    const-string v2, "keyboard"

    const v3, 0x1001f3

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 45
    const-string v0, "conn.mouse"

    const-string v1, "bluetooth"

    const-string v2, "computermouse.fill"

    const v3, 0x100ea4

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnMenus;->glyph(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 46
    return-void
.end method

.method static vpn()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 227
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0
.end method

.method static wifi()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 85
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    const/high16 v1, 0x437d0000    # 253.0f

    .line 121
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->width(F)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-virtual {v0}, Ldev/flexy/controlcenter/ConnMenu;->devices()Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    .line 122
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    .line 85
    return-object v0
.end method
