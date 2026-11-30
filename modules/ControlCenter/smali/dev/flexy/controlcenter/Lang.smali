.class final Ldev/flexy/controlcenter/Lang;
.super Ljava/lang/Object;
.source "Lang.java"


# static fields
.field static final AR:I = 0x6

.field private static final CODE:[Ljava/lang/String;

.field static final EN:I = 0x2

.field static final ES:I = 0x3

.field static final ID:I = 0x5

.field static final LAST:I = 0x6

.field static final PT:I = 0x4

.field static final RU:I = 0x1

.field static final SYSTEM:I

.field private static volatile lang:I

.field private static pref:I

.field private static seenDefault:Ljava/util/Locale;

.field private static volatile serial:I

.field private static textLocale:Ljava/util/Locale;

.field private static textLocaleLang:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 38
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v0, v3

    const/4 v1, 0x1

    const-string v2, "ru"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "en"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "es"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "pt"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ar"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Lang;->CODE:[Ljava/lang/String;

    .line 40
    sput v3, Ldev/flexy/controlcenter/Lang;->pref:I

    .line 41
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->systemLang()I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/Lang;->lang:I

    .line 45
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Lang;->seenDefault:Ljava/util/Locale;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method private static apply()V
    .registers 2

    .prologue
    .line 231
    sget v0, Ldev/flexy/controlcenter/Lang;->pref:I

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->langFor(I)I

    move-result v0

    .line 232
    sget v1, Ldev/flexy/controlcenter/Lang;->lang:I

    if-ne v0, v1, :cond_b

    .line 240
    :goto_a
    return-void

    .line 233
    :cond_b
    sput v0, Ldev/flexy/controlcenter/Lang;->lang:I

    .line 234
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/Lang;->textLocale:Ljava/util/Locale;

    .line 235
    sget v0, Ldev/flexy/controlcenter/Lang;->serial:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Lang;->serial:I

    .line 239
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->reload()V

    goto :goto_a
.end method

.method static checkSystem()V
    .registers 2

    .prologue
    .line 183
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 184
    sget-object v1, Ldev/flexy/controlcenter/Lang;->seenDefault:Ljava/util/Locale;

    if-ne v0, v1, :cond_9

    .line 188
    :goto_8
    return-void

    .line 185
    :cond_9
    sput-object v0, Ldev/flexy/controlcenter/Lang;->seenDefault:Ljava/util/Locale;

    .line 186
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/Lang;->textLocale:Ljava/util/Locale;

    .line 187
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->apply()V

    goto :goto_8
.end method

.method static code(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 227
    const/4 v0, 0x1

    if-lt p0, v0, :cond_b

    const/4 v0, 0x6

    if-gt p0, v0, :cond_b

    sget-object v0, Ldev/flexy/controlcenter/Lang;->CODE:[Ljava/lang/String;

    aget-object v0, v0, p0

    :goto_a
    return-object v0

    :cond_b
    const-string v0, "en"

    goto :goto_a
.end method

.method static differsFromSystem()Z
    .registers 3

    .prologue
    .line 129
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 130
    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->of(Ljava/util/Locale;)I

    move-result v1

    sget v2, Ldev/flexy/controlcenter/Lang;->lang:I

    if-ne v1, v2, :cond_1f

    sget v1, Ldev/flexy/controlcenter/Lang;->lang:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_24

    const-string v1, "en"

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    :goto_19
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    :cond_1f
    const/4 v0, 0x1

    :goto_20
    return v0

    :cond_21
    const-string v0, ""

    goto :goto_19

    :cond_24
    const/4 v0, 0x0

    goto :goto_20
.end method

.method static en()Z
    .registers 2

    .prologue
    const/4 v0, 0x1

    .line 62
    sget v1, Ldev/flexy/controlcenter/Lang;->lang:I

    if-eq v1, v0, :cond_6

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method static isAny(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 92
    if-nez p0, :cond_6

    move v0, v1

    .line 94
    :cond_5
    :goto_5
    return v0

    .line 93
    :cond_6
    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 94
    if-eqz p2, :cond_1a

    invoke-static {p0, p2}, Ldev/flexy/controlcenter/Tr;->isTranslation(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    :cond_1a
    move v0, v1

    goto :goto_5
.end method

.method static isAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 99
    if-eqz p1, :cond_12

    array-length v2, p1

    if-le v2, v0, :cond_12

    aget-object v2, p1, v1

    aget-object v3, p1, v0

    invoke-static {p0, v2, v3}, Ldev/flexy/controlcenter/Lang;->isAny(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    :goto_11
    return v0

    :cond_12
    move v0, v1

    goto :goto_11
.end method

.method static lang()I
    .registers 1

    .prologue
    .line 54
    sget v0, Ldev/flexy/controlcenter/Lang;->lang:I

    return v0
.end method

.method static langFor(I)I
    .registers 2

    .prologue
    .line 222
    const/4 v0, 0x1

    if-lt p0, v0, :cond_7

    const/4 v0, 0x6

    if-gt p0, v0, :cond_7

    :goto_6
    return p0

    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->systemLang()I

    move-result p0

    goto :goto_6
.end method

.method static locale()Ljava/util/Locale;
    .registers 4

    .prologue
    .line 138
    sget-object v0, Ldev/flexy/controlcenter/Lang;->textLocale:Ljava/util/Locale;

    .line 139
    sget v1, Ldev/flexy/controlcenter/Lang;->lang:I

    .line 140
    if-eqz v0, :cond_b

    sget v2, Ldev/flexy/controlcenter/Lang;->textLocaleLang:I

    if-ne v2, v1, :cond_b

    .line 168
    :goto_a
    return-object v0

    .line 141
    :cond_b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 142
    if-eqz v0, :cond_2b

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->of(Ljava/util/Locale;)I

    move-result v2

    if-ne v2, v1, :cond_2b

    const/4 v2, 0x2

    if-ne v1, v2, :cond_26

    const-string v2, "en"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 166
    :cond_26
    :goto_26
    sput-object v0, Ldev/flexy/controlcenter/Lang;->textLocale:Ljava/util/Locale;

    .line 167
    sput v1, Ldev/flexy/controlcenter/Lang;->textLocaleLang:I

    goto :goto_a

    .line 145
    :cond_2b
    packed-switch v1, :pswitch_data_62

    .line 162
    :pswitch_2e
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    goto :goto_26

    .line 147
    :pswitch_31
    new-instance v0, Ljava/util/Locale;

    const-string v2, "ru"

    const-string v3, "RU"

    invoke-direct {v0, v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26

    .line 150
    :pswitch_3b
    new-instance v0, Ljava/util/Locale;

    const-string v2, "es"

    const-string v3, "ES"

    invoke-direct {v0, v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26

    .line 153
    :pswitch_45
    new-instance v0, Ljava/util/Locale;

    const-string v2, "pt"

    const-string v3, "BR"

    invoke-direct {v0, v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26

    .line 156
    :pswitch_4f
    new-instance v0, Ljava/util/Locale;

    const-string v2, "id"

    const-string v3, "ID"

    invoke-direct {v0, v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26

    .line 159
    :pswitch_59
    new-instance v0, Ljava/util/Locale;

    const-string v2, "ar"

    invoke-direct {v0, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    goto :goto_26

    .line 145
    nop

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_31
        :pswitch_2e
        :pswitch_3b
        :pswitch_45
        :pswitch_4f
        :pswitch_59
    .end packed-switch
.end method

.method static of(Ljava/util/Locale;)I
    .registers 9

    .prologue
    const/4 v4, 0x5

    const/4 v3, 0x4

    const/4 v2, 0x3

    const/4 v1, 0x1

    const/4 v0, 0x2

    .line 192
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    .line 193
    :goto_c
    if-nez v6, :cond_12

    .line 208
    :goto_e
    return v0

    .line 192
    :cond_f
    const/4 v5, 0x0

    move-object v6, v5

    goto :goto_c

    .line 194
    :cond_12
    const/4 v5, -0x1

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_64

    :cond_1a
    :goto_1a
    packed-switch v5, :pswitch_data_7e

    goto :goto_e

    :pswitch_1e
    move v0, v1

    .line 196
    goto :goto_e

    .line 194
    :sswitch_20
    const-string v7, "ru"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    const/4 v5, 0x0

    goto :goto_1a

    :sswitch_2a
    const-string v7, "es"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    move v5, v1

    goto :goto_1a

    :sswitch_34
    const-string v7, "pt"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    move v5, v0

    goto :goto_1a

    :sswitch_3e
    const-string v7, "in"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    move v5, v2

    goto :goto_1a

    :sswitch_48
    const-string v7, "id"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    move v5, v3

    goto :goto_1a

    :sswitch_52
    const-string v7, "ar"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    move v5, v4

    goto :goto_1a

    :pswitch_5c
    move v0, v2

    .line 198
    goto :goto_e

    :pswitch_5e
    move v0, v3

    .line 200
    goto :goto_e

    :pswitch_60
    move v0, v4

    .line 204
    goto :goto_e

    .line 206
    :pswitch_62
    const/4 v0, 0x6

    goto :goto_e

    .line 194
    :sswitch_data_64
    .sparse-switch
        0xc31 -> :sswitch_52
        0xcae -> :sswitch_2a
        0xd1b -> :sswitch_48
        0xd25 -> :sswitch_3e
        0xe04 -> :sswitch_34
        0xe43 -> :sswitch_20
    .end sparse-switch

    :pswitch_data_7e
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_5c
        :pswitch_5e
        :pswitch_60
        :pswitch_60
        :pswitch_62
    .end packed-switch
.end method

.method private static reload()V
    .registers 2

    .prologue
    .line 248
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Text;->load()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_22

    .line 253
    :goto_3
    :try_start_3
    invoke-static {}, Ldev/flexy/controlcenter/ConnText;->load()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_29

    .line 258
    :goto_6
    :try_start_6
    invoke-static {}, Ldev/flexy/controlcenter/FeatureEdit$T;->load()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_9} :catch_30

    .line 263
    :goto_9
    :try_start_9
    invoke-static {}, Ldev/flexy/controlcenter/FeatureDisplaySound$T;->load()V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_c} :catch_37

    .line 268
    :goto_c
    :try_start_c
    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$T;->load()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_f} :catch_3e

    .line 273
    :goto_f
    :try_start_f
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia$T;->load()V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_45

    .line 278
    :goto_12
    :try_start_12
    invoke-static {}, Ldev/flexy/controlcenter/FocusList;->loadText()V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_15} :catch_4c

    .line 283
    :goto_15
    :try_start_15
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->languageChanged()V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_18} :catch_53

    .line 288
    :goto_18
    :try_start_18
    invoke-static {}, Ldev/flexy/controlcenter/Modules;->relocalize()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1b} :catch_5a

    .line 293
    :goto_1b
    :try_start_1b
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->languageChanged()V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_1e} :catch_61

    .line 298
    :goto_1e
    :try_start_1e
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->languageChanged()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_21} :catch_68

    .line 302
    :goto_21
    return-void

    .line 249
    :catch_22
    move-exception v0

    .line 250
    const-string v1, "lang: Text"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 254
    :catch_29
    move-exception v0

    .line 255
    const-string v1, "lang: ConnText"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 259
    :catch_30
    move-exception v0

    .line 260
    const-string v1, "lang: edit"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9

    .line 264
    :catch_37
    move-exception v0

    .line 265
    const-string v1, "lang: display/sound"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 269
    :catch_3e
    move-exception v0

    .line 270
    const-string v1, "lang: launchers"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    .line 274
    :catch_45
    move-exception v0

    .line 275
    const-string v1, "lang: media"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 279
    :catch_4c
    move-exception v0

    .line 280
    const-string v1, "lang: focus list"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15

    .line 284
    :catch_53
    move-exception v0

    .line 285
    const-string v1, "lang: focus modes"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_18

    .line 289
    :catch_5a
    move-exception v0

    .line 290
    const-string v1, "lang: kinds"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b

    .line 294
    :catch_61
    move-exception v0

    .line 295
    const-string v1, "lang: media route"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1e

    .line 299
    :catch_68
    move-exception v0

    .line 300
    const-string v1, "lang: views"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_21
.end method

.method static rtl()Z
    .registers 2

    .prologue
    .line 104
    sget v0, Ldev/flexy/controlcenter/Lang;->lang:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method static rtlText(Ljava/lang/CharSequence;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 112
    if-nez p0, :cond_5

    .line 121
    :cond_4
    :goto_4
    return v0

    .line 113
    :cond_5
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    move v2, v0

    :goto_a
    if-ge v2, v3, :cond_4

    .line 114
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v4

    .line 115
    if-eq v4, v1, :cond_19

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1b

    :cond_19
    move v0, v1

    .line 117
    goto :goto_4

    .line 119
    :cond_1b
    if-eqz v4, :cond_4

    .line 113
    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method

.method static serial()I
    .registers 1

    .prologue
    .line 67
    sget v0, Ldev/flexy/controlcenter/Lang;->serial:I

    return v0
.end method

.method static setPref(I)V
    .registers 2

    .prologue
    .line 173
    if-ltz p0, :cond_5

    const/4 v0, 0x6

    if-le p0, v0, :cond_6

    :cond_5
    const/4 p0, 0x0

    .line 174
    :cond_6
    sput p0, Ldev/flexy/controlcenter/Lang;->pref:I

    .line 175
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->apply()V

    .line 176
    return-void
.end method

.method private static systemLang()I
    .registers 1

    .prologue
    .line 213
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->of(Ljava/util/Locale;)I

    move-result v0

    return v0
.end method

.method static t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 75
    sget v0, Ldev/flexy/controlcenter/Lang;->lang:I

    .line 76
    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    .line 78
    :goto_5
    return-object p0

    .line 77
    :cond_6
    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    if-nez p1, :cond_d

    :cond_b
    move-object p0, p1

    goto :goto_5

    .line 78
    :cond_d
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Tr;->get(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    goto :goto_5
.end method

.method static t([Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 83
    if-eqz p0, :cond_7

    array-length v0, p0

    if-nez v0, :cond_9

    :cond_7
    const/4 v0, 0x0

    .line 84
    :goto_8
    return-object v0

    :cond_9
    array-length v0, p0

    if-le v0, v2, :cond_15

    aget-object v0, p0, v1

    aget-object v1, p0, v2

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_15
    aget-object v0, p0, v1

    goto :goto_8
.end method
