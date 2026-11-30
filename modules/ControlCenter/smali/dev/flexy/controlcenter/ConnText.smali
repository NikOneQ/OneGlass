.class final Ldev/flexy/controlcenter/ConnText;
.super Ljava/lang/Object;
.source "ConnText.java"


# static fields
.field static BT_OFF:Ljava/lang/String;

.field static BT_SETTINGS:Ljava/lang/String;

.field static CONNECTED:Ljava/lang/String;

.field static CONNECTING:Ljava/lang/String;

.field static CONN_SETTINGS:Ljava/lang/String;

.field static DATA_OPTIONS:Ljava/lang/String;

.field static HOTSPOT_SETTINGS:Ljava/lang/String;

.field static LOADING:Ljava/lang/String;

.field static NFC_SETTINGS:Ljava/lang/String;

.field static NO_CLIENTS:Ljava/lang/String;

.field static NO_DEVICES:Ljava/lang/String;

.field static NO_NETWORKS:Ljava/lang/String;

.field static NO_SIM:Ljava/lang/String;

.field static QS_CONTACTS:Ljava/lang/String;

.field static QS_EVERYONE:Ljava/lang/String;

.field static QS_EVERYONE_SHORT:Ljava/lang/String;

.field static QS_NOBODY:Ljava/lang/String;

.field static QS_SETTINGS:Ljava/lang/String;

.field static SEARCHING:Ljava/lang/String;

.field static UNAVAILABLE:Ljava/lang/String;

.field static VPN_SETTINGS:Ljava/lang/String;

.field static WIFI_OFF:Ljava/lang/String;

.field static WIFI_SETTINGS:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .prologue
    .line 42
    invoke-static {}, Ldev/flexy/controlcenter/ConnText;->load()V

    .line 43
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method static arabic(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 120
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    .line 124
    :goto_3
    return-object p1

    .line 121
    :cond_4
    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    move-object p1, p2

    goto :goto_3

    .line 122
    :cond_9
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    rem-int/lit8 v0, v0, 0x64

    .line 123
    const/4 v1, 0x3

    if-lt v0, v1, :cond_2e

    const/16 v1, 0xa

    if-gt v0, v1, :cond_2e

    .line 124
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 123
    :cond_2e
    const/16 v1, 0xb

    if-lt v0, v1, :cond_34

    move-object p3, p4

    goto :goto_16

    :cond_34
    move-object p3, p5

    goto :goto_16
.end method

.method static connections(I)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v2, 0x1

    .line 97
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->lang()I

    move-result v0

    packed-switch v0, :pswitch_data_9a

    .line 109
    :pswitch_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne p0, v2, :cond_96

    const-string v0, " connection"

    :goto_15
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1d
    return-object v0

    .line 99
    :pswitch_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435"

    const-string v2, "\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    const-string v3, "\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0439"

    invoke-static {p0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnText;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 101
    :pswitch_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne p0, v2, :cond_56

    const-string v0, " conexi\u00f3n"

    :goto_4d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    :cond_56
    const-string v0, " conexiones"

    goto :goto_4d

    .line 103
    :pswitch_59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne p0, v2, :cond_6f

    const-string v0, " conex\u00e3o"

    :goto_66
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    :cond_6f
    const-string v0, " conex\u00f5es"

    goto :goto_66

    .line 105
    :pswitch_72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " koneksi"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 107
    :pswitch_86
    const-string v1, "\u0627\u062a\u0635\u0627\u0644 \u0648\u0627\u062d\u062f"

    const-string v2, "\u0627\u062a\u0635\u0627\u0644\u0627\u0646"

    const-string v3, "\u0627\u062a\u0635\u0627\u0644\u0627\u062a"

    const-string v4, "\u0627\u062a\u0635\u0627\u0644\u064b\u0627"

    const-string v5, "\u0627\u062a\u0635\u0627\u0644"

    move v0, p0

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnText;->arabic(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 109
    :cond_96
    const-string v0, " connections"

    goto/16 :goto_15

    .line 97
    :pswitch_data_9a
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_8
        :pswitch_40
        :pswitch_59
        :pswitch_72
        :pswitch_86
    .end packed-switch
.end method

.method static devices(I)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v2, 0x1

    .line 77
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->lang()I

    move-result v0

    packed-switch v0, :pswitch_data_80

    .line 88
    :pswitch_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne p0, v2, :cond_7d

    const-string v0, " device"

    :goto_15
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1d
    return-object v0

    .line 79
    :pswitch_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e"

    const-string v2, "\u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"

    const-string v3, "\u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432"

    invoke-static {p0, v1, v2, v3}, Ldev/flexy/controlcenter/ConnText;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 82
    :pswitch_40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne p0, v2, :cond_56

    const-string v0, " dispositivo"

    :goto_4d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    :cond_56
    const-string v0, " dispositivos"

    goto :goto_4d

    .line 84
    :pswitch_59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " perangkat"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 86
    :pswitch_6d
    const-string v1, "\u062c\u0647\u0627\u0632 \u0648\u0627\u062d\u062f"

    const-string v2, "\u062c\u0647\u0627\u0632\u0627\u0646"

    const-string v3, "\u0623\u062c\u0647\u0632\u0629"

    const-string v4, "\u062c\u0647\u0627\u0632\u064b\u0627"

    const-string v5, "\u062c\u0647\u0627\u0632"

    move v0, p0

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnText;->arabic(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 88
    :cond_7d
    const-string v0, " devices"

    goto :goto_15

    .line 77
    :pswitch_data_80
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_8
        :pswitch_40
        :pswitch_40
        :pswitch_59
        :pswitch_6d
    .end packed-switch
.end method

.method static load()V
    .registers 2

    .prologue
    .line 47
    const-string v0, "\u041d\u0438\u043a\u0442\u043e"

    const-string v1, "No One"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    .line 48
    const-string v0, "\u0422\u043e\u043b\u044c\u043a\u043e \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u044b"

    const-string v1, "Contacts Only"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    .line 49
    const-string v0, "\u0412\u0441\u0435 (10 \u043c\u0438\u043d\u0443\u0442)"

    const-string v1, "Everyone for 10 Minutes"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE:Ljava/lang/String;

    .line 50
    const-string v0, "\u0412\u0441\u0435"

    const-string v1, "Everyone"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE_SHORT:Ljava/lang/String;

    .line 51
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 Quick Share"

    const-string v1, "Quick Share Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->QS_SETTINGS:Ljava/lang/String;

    .line 52
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 Wi-Fi"

    const-string v1, "Wi-Fi Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->WIFI_SETTINGS:Ljava/lang/String;

    .line 53
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 Bluetooth"

    const-string v1, "Bluetooth Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->BT_SETTINGS:Ljava/lang/String;

    .line 54
    const-string v0, "\u041f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445"

    const-string v1, "Mobile Data Options"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->DATA_OPTIONS:Ljava/lang/String;

    .line 55
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0442\u043e\u0447\u043a\u0438 \u0434\u043e\u0441\u0442\u0443\u043f\u0430"

    const-string v1, "Personal Hotspot Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->HOTSPOT_SETTINGS:Ljava/lang/String;

    .line 56
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 VPN"

    const-string v1, "VPN Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->VPN_SETTINGS:Ljava/lang/String;

    .line 57
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 NFC"

    const-string v1, "NFC Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->NFC_SETTINGS:Ljava/lang/String;

    .line 58
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0439"

    const-string v1, "Connections Settings"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->CONN_SETTINGS:Ljava/lang/String;

    .line 59
    const-string v0, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435\u2026"

    const-string v1, "Connecting\u2026"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->CONNECTING:Ljava/lang/String;

    .line 60
    const-string v0, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v1, "Connected"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->CONNECTED:Ljava/lang/String;

    .line 61
    const-string v0, "\u041f\u043e\u0438\u0441\u043a \u0441\u0435\u0442\u0435\u0439\u2026"

    const-string v1, "Searching for Networks\u2026"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    .line 62
    const-string v0, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b\u0445 \u0441\u0435\u0442\u0435\u0439"

    const-string v1, "No Networks Available"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->NO_NETWORKS:Ljava/lang/String;

    .line 63
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    const-string v1, "Loading\u2026"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    .line 64
    const-string v0, "\u041d\u0435\u0442 \u0441\u043e\u043f\u0440\u044f\u0436\u0435\u043d\u043d\u044b\u0445 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432"

    const-string v1, "No Paired Devices"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->NO_DEVICES:Ljava/lang/String;

    .line 65
    const-string v0, "\u041d\u0435\u0442 SIM-\u043a\u0430\u0440\u0442\u044b"

    const-string v1, "No SIM"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->NO_SIM:Ljava/lang/String;

    .line 66
    const-string v0, "\u041d\u0435\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044b\u0445 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432"

    const-string v1, "No Connected Devices"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->NO_CLIENTS:Ljava/lang/String;

    .line 67
    const-string v0, "\u041d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v1, "Unavailable"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->UNAVAILABLE:Ljava/lang/String;

    .line 68
    const-string v0, "Wi-Fi \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d"

    const-string v1, "Wi-Fi Off"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->WIFI_OFF:Ljava/lang/String;

    .line 69
    const-string v0, "Bluetooth \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d"

    const-string v1, "Bluetooth Off"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnText;->BT_OFF:Ljava/lang/String;

    .line 70
    return-void
.end method

.method static plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    .line 129
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    rem-int/lit8 v0, v0, 0x64

    .line 130
    rem-int/lit8 v1, v0, 0xa

    .line 131
    const/16 v2, 0xb

    if-lt v0, v2, :cond_11

    const/16 v2, 0xe

    if-gt v0, v2, :cond_11

    .line 134
    :cond_10
    :goto_10
    return-object p3

    .line 132
    :cond_11
    const/4 v0, 0x1

    if-ne v1, v0, :cond_16

    move-object p3, p1

    goto :goto_10

    .line 133
    :cond_16
    const/4 v0, 0x2

    if-lt v1, v0, :cond_10

    const/4 v0, 0x4

    if-gt v1, v0, :cond_10

    move-object p3, p2

    goto :goto_10
.end method
