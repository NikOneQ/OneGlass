.class final Ldev/flexy/controlcenter/SettingsActivity$Localized;
.super Landroid/content/ContextWrapper;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Localized"
.end annotation


# instance fields
.field lang:I

.field private res:Landroid/content/res/Resources;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 113
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 110
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/SettingsActivity$Localized;->lang:I

    .line 114
    return-void
.end method


# virtual methods
.method public getResources()Landroid/content/res/Resources;
    .registers 2

    .prologue
    .line 151
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity$Localized;->res:Landroid/content/res/Resources;

    if-eqz v0, :cond_7

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity$Localized;->res:Landroid/content/res/Resources;

    :goto_6
    return-object v0

    :cond_7
    invoke-super {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    goto :goto_6
.end method

.method setLang(I)V
    .registers 5

    .prologue
    .line 117
    iput p1, p0, Ldev/flexy/controlcenter/SettingsActivity$Localized;->lang:I

    .line 119
    packed-switch p1, :pswitch_data_5e

    .line 136
    :pswitch_5
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 139
    :goto_7
    new-instance v1, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity$Localized;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 140
    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 141
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 143
    :try_start_1b
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity$Localized;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity$Localized;->res:Landroid/content/res/Resources;
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_29} :catch_58

    .line 147
    :goto_29
    return-void

    .line 121
    :pswitch_2a
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    const-string v2, "RU"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 124
    :pswitch_34
    new-instance v0, Ljava/util/Locale;

    const-string v1, "es"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    goto :goto_7

    .line 127
    :pswitch_3c
    new-instance v0, Ljava/util/Locale;

    const-string v1, "pt"

    const-string v2, "BR"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 130
    :pswitch_46
    new-instance v0, Ljava/util/Locale;

    const-string v1, "in"

    const-string v2, "ID"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 133
    :pswitch_50
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ar"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    goto :goto_7

    .line 144
    :catch_58
    move-exception v0

    .line 145
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity$Localized;->res:Landroid/content/res/Resources;

    goto :goto_29

    .line 119
    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_5
        :pswitch_34
        :pswitch_3c
        :pswitch_46
        :pswitch_50
    .end packed-switch
.end method
