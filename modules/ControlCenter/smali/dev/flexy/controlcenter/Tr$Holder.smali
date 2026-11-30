.class final Ldev/flexy/controlcenter/Tr$Holder;
.super Ljava/lang/Object;
.source "Tr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Tr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Holder"
.end annotation


# static fields
.field static final MAP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .prologue
    .line 47
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/Tr$Holder;->MAP:Ljava/util/HashMap;

    .line 56
    const-string v0, "On"

    const-string v1, "Activado"

    const-string v2, "Ativado"

    const-string v3, "Nyala"

    const-string v4, "\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const-string v0, "Off"

    const-string v1, "Desactivado"

    const-string v2, "Desativado"

    const-string v3, "Mati"

    const-string v4, "\u0625\u064a\u0642\u0627\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "Settings"

    const-string v1, "Ajustes"

    const-string v2, "Ajustes"

    const-string v3, "Pengaturan"

    const-string v4, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v0, "No SIM"

    const-string v1, "Sin SIM"

    const-string v2, "Sem SIM"

    const-string v3, "Tidak Ada SIM"

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f SIM"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v0, "Not Playing"

    const-string v1, "No se est\u00e1 reproduciendo"

    const-string v2, "N\u00e3o Reproduzindo"

    const-string v3, "Tidak Diputar"

    const-string v4, "\u0644\u0627 \u064a\u062a\u0645 \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "Focus"

    const-string v1, "Concentraci\u00f3n"

    const-string v2, "Foco"

    const-string v3, "Fokus"

    const-string v4, "\u0627\u0644\u062a\u0631\u0643\u064a\u0632"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v0, "Do Not Disturb"

    const-string v1, "No molestar"

    const-string v2, "N\u00e3o Perturbe"

    const-string v3, "Jangan Ganggu"

    const-string v4, "\u0639\u062f\u0645 \u0627\u0644\u0625\u0632\u0639\u0627\u062c"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v0, "Connectivity"

    const-string v1, "Conectividad"

    const-string v2, "Conectividade"

    const-string v3, "Konektivitas"

    const-string v4, "\u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v0, "Now Playing"

    const-string v1, "Reproduciendo"

    const-string v2, "Reproduzindo"

    const-string v3, "Sedang Diputar"

    const-string v4, "\u0642\u064a\u062f \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v0, "Airplane Mode"

    const-string v1, "Modo avi\u00f3n"

    const-string v2, "Modo Avi\u00e3o"

    const-string v3, "Mode Pesawat"

    const-string v4, "\u0648\u0636\u0639 \u0627\u0644\u0637\u064a\u0631\u0627\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string v0, "Mobile Data"

    const-string v1, "Datos m\u00f3viles"

    const-string v2, "Dados Celulares"

    const-string v3, "Data Seluler"

    const-string v4, "\u0627\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062e\u0644\u0648\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string v0, "Personal Hotspot"

    const-string v1, "Punto de acceso personal"

    const-string v2, "Acesso Pessoal"

    const-string v3, "Hotspot Pribadi"

    const-string v4, "\u0646\u0642\u0637\u0629 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0627\u0644\u0634\u062e\u0635\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v0, "Orientation Lock"

    const-string v1, "Bloqueo de orientaci\u00f3n"

    const-string v2, "Bloqueio de Orienta\u00e7\u00e3o"

    const-string v3, "Kunci Orientasi"

    const-string v4, "\u0642\u0641\u0644 \u0627\u0644\u0627\u062a\u062c\u0627\u0647"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string v0, "Silent Mode"

    const-string v1, "Modo silencio"

    const-string v2, "Modo Silencioso"

    const-string v3, "Mode Senyap"

    const-string v4, "\u0648\u0636\u0639 \u0627\u0644\u0635\u0627\u0645\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string v0, "Brightness"

    const-string v1, "Brillo"

    const-string v2, "Brilho"

    const-string v3, "Kecerahan"

    const-string v4, "\u0627\u0644\u0633\u0637\u0648\u0639"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string v0, "Volume"

    const-string v1, "Volumen"

    const-string v2, "Volume"

    const-string v3, "Volume"

    const-string v4, "\u0645\u0633\u062a\u0648\u0649 \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    const-string v0, "Flashlight"

    const-string v1, "Linterna"

    const-string v2, "Lanterna"

    const-string v3, "Senter"

    const-string v4, "\u0627\u0644\u0645\u0635\u0628\u0627\u062d"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v0, "Timer"

    const-string v1, "Temporizador"

    const-string v2, "Timer"

    const-string v3, "Timer"

    const-string v4, "\u0627\u0644\u0645\u0624\u0642\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v0, "Calculator"

    const-string v1, "Calculadora"

    const-string v2, "Calculadora"

    const-string v3, "Kalkulator"

    const-string v4, "\u0627\u0644\u0622\u0644\u0629 \u0627\u0644\u062d\u0627\u0633\u0628\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v0, "Camera"

    const-string v1, "C\u00e1mara"

    const-string v2, "C\u00e2mera"

    const-string v3, "Kamera"

    const-string v4, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v0, "QR Code Scanner"

    const-string v1, "Esc\u00e1ner de c\u00f3digos QR"

    const-string v2, "Leitor de C\u00f3digo QR"

    const-string v3, "Pemindai Kode QR"

    const-string v4, "\u0645\u0627\u0633\u062d \u0631\u0645\u0632 QR"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    const-string v0, "Not Connected"

    const-string v1, "No conectado"

    const-string v2, "N\u00e3o Conectado"

    const-string v3, "Tidak Terhubung"

    const-string v4, "\u063a\u064a\u0631 \u0645\u062a\u0635\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v0, "Display"

    const-string v1, "Pantalla"

    const-string v2, "Tela"

    const-string v3, "Layar"

    const-string v4, "\u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string v0, "Sound"

    const-string v1, "Sonido"

    const-string v2, "Som"

    const-string v3, "Suara"

    const-string v4, "\u0627\u0644\u0635\u0648\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    const-string v0, "Vibrate"

    const-string v1, "Vibraci\u00f3n"

    const-string v2, "Vibrar"

    const-string v3, "Getar"

    const-string v4, "\u0627\u0647\u062a\u0632\u0627\u0632"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const-string v0, "Mute"

    const-string v1, "Silencio"

    const-string v2, "Mudo"

    const-string v3, "Bisu"

    const-string v4, "\u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    const-string v0, "Sound Settings"

    const-string v1, "Ajustes de sonido"

    const-string v2, "Ajustes de Som"

    const-string v3, "Pengaturan Suara"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v0, "Take Photo"

    const-string v1, "Hacer foto"

    const-string v2, "Tirar Foto"

    const-string v3, "Ambil Foto"

    const-string v4, "\u0627\u0644\u062a\u0642\u0627\u0637 \u0635\u0648\u0631\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v0, "Record Video"

    const-string v1, "Grabar v\u00eddeo"

    const-string v2, "Gravar V\u00eddeo"

    const-string v3, "Rekam Video"

    const-string v4, "\u062a\u0633\u062c\u064a\u0644 \u0641\u064a\u062f\u064a\u0648"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v0, "Take Selfie"

    const-string v1, "Hacer selfie"

    const-string v2, "Tirar Selfie"

    const-string v3, "Ambil Swafoto"

    const-string v4, "\u0627\u0644\u062a\u0642\u0627\u0637 \u0633\u064a\u0644\u0641\u064a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string v0, "Start Timer"

    const-string v1, "Iniciar temporizador"

    const-string v2, "Iniciar Timer"

    const-string v3, "Mulai Timer"

    const-string v4, "\u0628\u062f\u0621 \u0627\u0644\u0645\u0624\u0642\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v0, "Start Stopwatch"

    const-string v1, "Iniciar cron\u00f3metro"

    const-string v2, "Iniciar Cron\u00f4metro"

    const-string v3, "Mulai Stopwatch"

    const-string v4, "\u0628\u062f\u0621 \u0633\u0627\u0639\u0629 \u0627\u0644\u0625\u064a\u0642\u0627\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v0, "Create Alarm"

    const-string v1, "Crear alarma"

    const-string v2, "Criar Alarme"

    const-string v3, "Buat Alarm"

    const-string v4, "\u0625\u0646\u0634\u0627\u0621 \u0645\u0646\u0628\u0647"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v0, "No One"

    const-string v1, "Nadie"

    const-string v2, "Ningu\u00e9m"

    const-string v3, "Tidak Seorang Pun"

    const-string v4, "\u0644\u0627 \u0623\u062d\u062f"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string v0, "Contacts Only"

    const-string v1, "Solo contactos"

    const-string v2, "Somente Contatos"

    const-string v3, "Hanya Kontak"

    const-string v4, "\u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0641\u0642\u0637"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const-string v0, "Everyone for 10 Minutes"

    const-string v1, "Todos durante 10 minutos"

    const-string v2, "Todos por 10 Minutos"

    const-string v3, "Semua Orang selama 10 Menit"

    const-string v4, "\u0627\u0644\u062c\u0645\u064a\u0639 \u0644\u0645\u062f\u0629 10 \u062f\u0642\u0627\u0626\u0642"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    const-string v0, "Everyone"

    const-string v1, "Todos"

    const-string v2, "Todos"

    const-string v3, "Semua Orang"

    const-string v4, "\u0627\u0644\u062c\u0645\u064a\u0639"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    const-string v0, "Quick Share Settings"

    const-string v1, "Ajustes de Quick Share"

    const-string v2, "Ajustes do Quick Share"

    const-string v3, "Pengaturan Quick Share"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a Quick Share"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string v0, "Wi-Fi Settings"

    const-string v1, "Ajustes de Wi-Fi"

    const-string v2, "Ajustes de Wi-Fi"

    const-string v3, "Pengaturan Wi-Fi"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a Wi-Fi"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v0, "Bluetooth Settings"

    const-string v1, "Ajustes de Bluetooth"

    const-string v2, "Ajustes de Bluetooth"

    const-string v3, "Pengaturan Bluetooth"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a Bluetooth"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string v0, "Mobile Data Options"

    const-string v1, "Opciones de datos m\u00f3viles"

    const-string v2, "Op\u00e7\u00f5es de Dados Celulares"

    const-string v3, "Pilihan Data Seluler"

    const-string v4, "\u062e\u064a\u0627\u0631\u0627\u062a \u0627\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062e\u0644\u0648\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string v0, "Personal Hotspot Settings"

    const-string v1, "Ajustes del punto de acceso personal"

    const-string v2, "Ajustes do Acesso Pessoal"

    const-string v3, "Pengaturan Hotspot Pribadi"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0646\u0642\u0637\u0629 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0627\u0644\u0634\u062e\u0635\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const-string v0, "VPN Settings"

    const-string v1, "Ajustes de VPN"

    const-string v2, "Ajustes de VPN"

    const-string v3, "Pengaturan VPN"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a VPN"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string v0, "NFC Settings"

    const-string v1, "Ajustes de NFC"

    const-string v2, "Ajustes de NFC"

    const-string v3, "Pengaturan NFC"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a NFC"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    const-string v0, "Connections Settings"

    const-string v1, "Ajustes de conexiones"

    const-string v2, "Ajustes de Conex\u00f5es"

    const-string v3, "Pengaturan Koneksi"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    const-string v0, "Connecting\u2026"

    const-string v1, "Conectando\u2026"

    const-string v2, "Conectando\u2026"

    const-string v3, "Menghubungkan\u2026"

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u062a\u0635\u0627\u0644\u2026"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    const-string v0, "Connected"

    const-string v1, "Conectado"

    const-string v2, "Conectado"

    const-string v3, "Terhubung"

    const-string v4, "\u0645\u062a\u0635\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    const-string v0, "Searching for Networks\u2026"

    const-string v1, "Buscando redes\u2026"

    const-string v2, "Buscando Redes\u2026"

    const-string v3, "Mencari Jaringan\u2026"

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u0628\u062d\u062b \u0639\u0646 \u0627\u0644\u0634\u0628\u0643\u0627\u062a\u2026"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    const-string v0, "No Networks Available"

    const-string v1, "No hay redes disponibles"

    const-string v2, "Nenhuma Rede Dispon\u00edvel"

    const-string v3, "Tidak Ada Jaringan Tersedia"

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0634\u0628\u0643\u0627\u062a \u0645\u062a\u0627\u062d\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    const-string v0, "Loading\u2026"

    const-string v1, "Cargando\u2026"

    const-string v2, "Carregando\u2026"

    const-string v3, "Memuat\u2026"

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u062d\u0645\u064a\u0644\u2026"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    const-string v0, "No Paired Devices"

    const-string v1, "No hay dispositivos enlazados"

    const-string v2, "Nenhum Dispositivo Emparelhado"

    const-string v3, "Tidak Ada Perangkat Dipasangkan"

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0623\u062c\u0647\u0632\u0629 \u0645\u0642\u062a\u0631\u0646\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    const-string v0, "No Connected Devices"

    const-string v1, "No hay dispositivos conectados"

    const-string v2, "Nenhum Dispositivo Conectado"

    const-string v3, "Tidak Ada Perangkat Terhubung"

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0623\u062c\u0647\u0632\u0629 \u0645\u062a\u0635\u0644\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    const-string v0, "Unavailable"

    const-string v1, "No disponible"

    const-string v2, "Indispon\u00edvel"

    const-string v3, "Tidak Tersedia"

    const-string v4, "\u063a\u064a\u0631 \u0645\u062a\u0648\u0641\u0631"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    const-string v0, "Wi-Fi Off"

    const-string v1, "Wi-Fi desactivado"

    const-string v2, "Wi-Fi Desativado"

    const-string v3, "Wi-Fi Mati"

    const-string v4, "Wi-Fi \u0645\u062a\u0648\u0642\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    const-string v0, "Bluetooth Off"

    const-string v1, "Bluetooth desactivado"

    const-string v2, "Bluetooth Desativado"

    const-string v3, "Bluetooth Mati"

    const-string v4, "Bluetooth \u0645\u062a\u0648\u0642\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v0, "Translate"

    const-string v1, "Traducir"

    const-string v2, "Traduzir"

    const-string v3, "Terjemahkan"

    const-string v4, "\u062a\u0631\u062c\u0645\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v0, "Alarm"

    const-string v1, "Alarma"

    const-string v2, "Alarme"

    const-string v3, "Alarm"

    const-string v4, "\u0627\u0644\u0645\u0646\u0628\u0647"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    const-string v0, "Stopwatch"

    const-string v1, "Cron\u00f3metro"

    const-string v2, "Cron\u00f4metro"

    const-string v3, "Stopwatch"

    const-string v4, "\u0633\u0627\u0639\u0629 \u0627\u0644\u0625\u064a\u0642\u0627\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string v0, "Magnifier"

    const-string v1, "Lupa"

    const-string v2, "Lupa"

    const-string v3, "Kaca Pembesar"

    const-string v4, "\u0627\u0644\u0645\u0643\u0628\u0631"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-string v0, "Text Size"

    const-string v1, "Tama\u00f1o del texto"

    const-string v2, "Tamanho do Texto"

    const-string v3, "Ukuran Teks"

    const-string v4, "\u062d\u062c\u0645 \u0627\u0644\u0646\u0635"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v0, "Voice Memo"

    const-string v1, "Nota de voz"

    const-string v2, "Memo de Voz"

    const-string v3, "Memo Suara"

    const-string v4, "\u0645\u0630\u0643\u0631\u0629 \u0635\u0648\u062a\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    const-string v0, "Screen Recording"

    const-string v1, "Grabaci\u00f3n de pantalla"

    const-string v2, "Grava\u00e7\u00e3o de Tela"

    const-string v3, "Perekaman Layar"

    const-string v4, "\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    const-string v0, "Quick Note"

    const-string v1, "Nota r\u00e1pida"

    const-string v2, "Nota R\u00e1pida"

    const-string v3, "Catatan Cepat"

    const-string v4, "\u0645\u0644\u0627\u062d\u0638\u0629 \u0633\u0631\u064a\u0639\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v0, "Google Wallet"

    const-string v1, "Google Wallet"

    const-string v2, "Google Carteira"

    const-string v3, "Google Wallet"

    const-string v4, "\u0645\u062d\u0641\u0638\u0629 Google"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string v0, "Open Google Wallet"

    const-string v1, "Abrir Google Wallet"

    const-string v2, "Abrir Google Carteira"

    const-string v3, "Buka Google Wallet"

    const-string v4, "\u0641\u062a\u062d \u0645\u062d\u0641\u0638\u0629 Google"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    const-string v0, "Contactless Payments"

    const-string v1, "Pagos sin contacto"

    const-string v2, "Pagamentos por aproxima\u00e7\u00e3o"

    const-string v3, "Pembayaran nirsentuh"

    const-string v4, "\u0627\u0644\u062f\u0641\u0639 \u0627\u0644\u0644\u0627\u062a\u0644\u0627\u0645\u0633\u064a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    const-string v0, "Low Power Mode"

    const-string v1, "Modo de bajo consumo"

    const-string v2, "Modo Pouca Energia"

    const-string v3, "Mode Daya Rendah"

    const-string v4, "\u0648\u0636\u0639 \u0627\u0644\u0637\u0627\u0642\u0629 \u0627\u0644\u0645\u0646\u062e\u0641\u0636\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string v0, "Home"

    const-string v1, "Casa"

    const-string v2, "Casa"

    const-string v3, "Rumah"

    const-string v4, "\u0627\u0644\u0645\u0646\u0632\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const-string v0, "Scene or Accessory"

    const-string v1, "Ambiente o accesorio"

    const-string v2, "Cena ou Acess\u00f3rio"

    const-string v3, "Skena atau Aksesori"

    const-string v4, "\u0645\u0634\u0647\u062f \u0623\u0648 \u0645\u0644\u062d\u0642"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string v0, "Recognize Music"

    const-string v1, "Reconocer m\u00fasica"

    const-string v2, "Reconhecer M\u00fasica"

    const-string v3, "Kenali Musik"

    const-string v4, "\u0627\u0644\u062a\u0639\u0631\u0641 \u0639\u0644\u0649 \u0627\u0644\u0645\u0648\u0633\u064a\u0642\u0649"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v0, "Ambient Music"

    const-string v1, "M\u00fasica ambiental"

    const-string v2, "M\u00fasica Ambiente"

    const-string v3, "Musik Latar"

    const-string v4, "\u0645\u0648\u0633\u064a\u0642\u0649 \u0645\u062d\u064a\u0637\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    const-string v0, "Sleep"

    const-string v1, "Sue\u00f1o"

    const-string v2, "Sono"

    const-string v3, "Tidur"

    const-string v4, "\u0627\u0644\u0646\u0648\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string v0, "Chill"

    const-string v1, "Relax"

    const-string v2, "Relaxar"

    const-string v3, "Santai"

    const-string v4, "\u0627\u0633\u062a\u0631\u062e\u0627\u0621"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v0, "Productivity"

    const-string v1, "Productividad"

    const-string v2, "Produtividade"

    const-string v3, "Produktivitas"

    const-string v4, "\u0627\u0644\u0625\u0646\u062a\u0627\u062c\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string v0, "Wellbeing"

    const-string v1, "Bienestar"

    const-string v2, "Bem-estar"

    const-string v3, "Kesejahteraan"

    const-string v4, "\u0627\u0644\u0631\u0641\u0627\u0647\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    const-string v0, "All Alarms"

    const-string v1, "Todas las alarmas"

    const-string v2, "Todos os Alarmes"

    const-string v3, "Semua Alarm"

    const-string v4, "\u0643\u0644 \u0627\u0644\u0645\u0646\u0628\u0647\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    const-string v0, "Battery Settings"

    const-string v1, "Ajustes de bater\u00eda"

    const-string v2, "Ajustes de Bateria"

    const-string v3, "Pengaturan Baterai"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string v0, "Accessibility"

    const-string v1, "Accesibilidad"

    const-string v2, "Acessibilidade"

    const-string v3, "Aksesibilitas"

    const-string v4, "\u062a\u0633\u0647\u064a\u0644\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v0, "Security & Privacy"

    const-string v1, "Seguridad y privacidad"

    const-string v2, "Seguran\u00e7a e Privacidade"

    const-string v3, "Keamanan & Privasi"

    const-string v4, "\u0627\u0644\u0623\u0645\u0627\u0646 \u0648\u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string v0, "Samsung Features"

    const-string v1, "Funciones de Samsung"

    const-string v2, "Recursos Samsung"

    const-string v3, "Fitur Samsung"

    const-string v4, "\u0645\u064a\u0632\u0627\u062a Samsung"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string v0, "Other Apps"

    const-string v1, "Otras apps"

    const-string v2, "Outros Apps"

    const-string v3, "App Lain"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0623\u062e\u0631\u0649"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    const-string v0, "Mobile Hotspot"

    const-string v1, "Zona Wi-Fi"

    const-string v2, "Roteador Wi-Fi"

    const-string v3, "Hotspot Seluler"

    const-string v4, "\u0646\u0642\u0637\u0629 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0627\u0644\u0645\u062d\u0645\u0648\u0644\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    const-string v0, "Nearby Share"

    const-string v1, "Compartir con Nearby"

    const-string v2, "Compartilhar por proximidade"

    const-string v3, "Berbagi Langsung"

    const-string v4, "\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0642\u0631\u064a\u0628\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    const-string v0, "Location"

    const-string v1, "Ubicaci\u00f3n"

    const-string v2, "Localiza\u00e7\u00e3o"

    const-string v3, "Lokasi"

    const-string v4, "\u0627\u0644\u0645\u0648\u0642\u0639"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    const-string v0, "Data Saver"

    const-string v1, "Ahorro de datos"

    const-string v2, "Economia de dados"

    const-string v3, "Penghemat Data"

    const-string v4, "\u062a\u0648\u0641\u064a\u0631 \u0627\u0644\u0628\u064a\u0627\u0646\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    const-string v0, "Eye Comfort Shield"

    const-string v1, "Escudo de confort visual"

    const-string v2, "Conforto visual"

    const-string v3, "Pelindung Kenyamanan Mata"

    const-string v4, "\u062f\u0631\u0639 \u0631\u0627\u062d\u0629 \u0627\u0644\u0639\u064a\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const-string v0, "Night Light"

    const-string v1, "Luz nocturna"

    const-string v2, "Luz noturna"

    const-string v3, "Cahaya Malam"

    const-string v4, "\u0627\u0644\u0625\u0636\u0627\u0621\u0629 \u0627\u0644\u0644\u064a\u0644\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    const-string v0, "Dark Mode"

    const-string v1, "Modo oscuro"

    const-string v2, "Modo escuro"

    const-string v3, "Mode Gelap"

    const-string v4, "\u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u062f\u0627\u0643\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    const-string v0, "Font Size"

    const-string v1, "Tama\u00f1o de fuente"

    const-string v2, "Tamanho da fonte"

    const-string v3, "Ukuran Font"

    const-string v4, "\u062d\u062c\u0645 \u0627\u0644\u062e\u0637"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    const-string v0, "Sound Mode"

    const-string v1, "Modo de sonido"

    const-string v2, "Modo de som"

    const-string v3, "Mode Suara"

    const-string v4, "\u0648\u0636\u0639 \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    const-string v0, "Media Output"

    const-string v1, "Salida multimedia"

    const-string v2, "Sa\u00edda de m\u00eddia"

    const-string v3, "Output media"

    const-string v4, "\u0625\u062e\u0631\u0627\u062c \u0627\u0644\u0648\u0633\u0627\u0626\u0637"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    const-string v0, "Hearing Devices"

    const-string v1, "Dispositivos auditivos"

    const-string v2, "Dispositivos auditivos"

    const-string v3, "Perangkat Pendengaran"

    const-string v4, "\u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u0633\u0645\u0639"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    const-string v0, "Modes"

    const-string v1, "Modos"

    const-string v2, "Modos"

    const-string v3, "Mode"

    const-string v4, "\u0627\u0644\u0623\u0648\u0636\u0627\u0639"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const-string v0, "Camera Access"

    const-string v1, "Acceso a la c\u00e1mara"

    const-string v2, "Acesso \u00e0 c\u00e2mera"

    const-string v3, "Akses Kamera"

    const-string v4, "\u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u0649 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    const-string v0, "Microphone Access"

    const-string v1, "Acceso al micr\u00f3fono"

    const-string v2, "Acesso ao microfone"

    const-string v3, "Akses Mikrofon"

    const-string v4, "\u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u0649 \u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    const-string v0, "Cast"

    const-string v1, "Enviar"

    const-string v2, "Transmitir"

    const-string v3, "Transmisikan"

    const-string v4, "\u0628\u062b"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v0, "Notes"

    const-string v1, "Notas"

    const-string v2, "Notas"

    const-string v3, "Catatan"

    const-string v4, "\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    const-string v0, "Work Profile"

    const-string v1, "Perfil de trabajo"

    const-string v2, "Perfil de trabalho"

    const-string v3, "Profil Kerja"

    const-string v4, "\u0645\u0644\u0641 \u0627\u0644\u0639\u0645\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    const-string v0, "Device Controls"

    const-string v1, "Control de dispositivos"

    const-string v2, "Controles de dispositivos"

    const-string v3, "Kontrol Perangkat"

    const-string v4, "\u0627\u0644\u062a\u062d\u0643\u0645 \u0641\u064a \u0627\u0644\u0623\u062c\u0647\u0632\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    const-string v0, "Color Inversion"

    const-string v1, "Inversi\u00f3n de colores"

    const-string v2, "Invers\u00e3o de cores"

    const-string v3, "Inversi Warna"

    const-string v4, "\u0639\u0643\u0633 \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v0, "Color Correction"

    const-string v1, "Correcci\u00f3n de color"

    const-string v2, "Corre\u00e7\u00e3o de cor"

    const-string v3, "Koreksi Warna"

    const-string v4, "\u062a\u0635\u062d\u064a\u062d \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const-string v0, "Color Adjustment"

    const-string v1, "Ajuste de color"

    const-string v2, "Ajuste de cor"

    const-string v3, "Penyesuaian Warna"

    const-string v4, "\u0636\u0628\u0637 \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    const-string v0, "High Contrast Fonts"

    const-string v1, "Fuentes de alto contraste"

    const-string v2, "Fontes de alto contraste"

    const-string v3, "Font Kontras Tinggi"

    const-string v4, "\u062e\u0637\u0648\u0637 \u0639\u0627\u0644\u064a\u0629 \u0627\u0644\u062a\u0628\u0627\u064a\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    const-string v0, "Color Lens"

    const-string v1, "Lente de color"

    const-string v2, "Lente de cor"

    const-string v3, "Lensa Warna"

    const-string v4, "\u0639\u062f\u0633\u0629 \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    const-string v0, "Extra Dim"

    const-string v1, "Atenuaci\u00f3n extra"

    const-string v2, "Escurecimento extra"

    const-string v3, "Ekstra Redup"

    const-string v4, "\u062a\u0639\u062a\u064a\u0645 \u0625\u0636\u0627\u0641\u064a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    const-string v0, "Sync"

    const-string v1, "Sincronizar"

    const-string v2, "Sincronizar"

    const-string v3, "Sinkronisasi"

    const-string v4, "\u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    const-string v0, "Screen Capture"

    const-string v1, "Captura de pantalla"

    const-string v2, "Captura de tela"

    const-string v3, "Tangkapan Layar"

    const-string v4, "\u0627\u0644\u062a\u0642\u0627\u0637 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    const-string v0, "Privacy Display"

    const-string v1, "Privacidad de pantalla"

    const-string v2, "Privacidade da tela"

    const-string v3, "Privasi Layar"

    const-string v4, "\u062e\u0635\u0648\u0635\u064a\u0629 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    const-string v0, "Secure Folder"

    const-string v1, "Carpeta segura"

    const-string v2, "Pasta Segura"

    const-string v3, "Folder Aman"

    const-string v4, "\u0627\u0644\u0645\u062c\u0644\u062f \u0627\u0644\u0622\u0645\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    const-string v0, "Modes and Routines"

    const-string v1, "Modos y rutinas"

    const-string v2, "Modos e Rotinas"

    const-string v3, "Mode dan Rutinitas"

    const-string v4, "\u0627\u0644\u0623\u0648\u0636\u0627\u0639 \u0648\u0627\u0644\u0631\u0648\u062a\u064a\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    const-string v0, "Link to Windows"

    const-string v1, "Enlace a Windows"

    const-string v2, "Vincular ao Windows"

    const-string v3, "Tautan ke Windows"

    const-string v4, "\u0627\u0644\u0627\u0631\u062a\u0628\u0627\u0637 \u0628\u0640 Windows"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    const-string v0, "Search"

    const-string v1, "Buscar"

    const-string v2, "Pesquisar"

    const-string v3, "Cari"

    const-string v4, "\u0628\u062d\u062b"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    const-string v0, "Safety"

    const-string v1, "Seguridad"

    const-string v2, "Seguran\u00e7a"

    const-string v3, "Keselamatan"

    const-string v4, "\u0627\u0644\u0633\u0644\u0627\u0645\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    const-string v0, "Second Screen"

    const-string v1, "Segunda pantalla"

    const-string v2, "Segunda tela"

    const-string v3, "Layar Kedua"

    const-string v4, "\u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u062b\u0627\u0646\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    const-string v0, "Wi-Fi Calling"

    const-string v1, "Llamadas por Wi-Fi"

    const-string v2, "Chamadas por Wi-Fi"

    const-string v3, "Panggilan Wi-Fi"

    const-string v4, "\u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0639\u0628\u0631 Wi-Fi"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    const-string v0, "Edge Lighting"

    const-string v1, "Iluminaci\u00f3n de bordes"

    const-string v2, "Ilumina\u00e7\u00e3o de borda"

    const-string v3, "Pencahayaan Tepi"

    const-string v4, "\u0625\u0636\u0627\u0621\u0629 \u0627\u0644\u062d\u0627\u0641\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    const-string v0, "Nearby Devices"

    const-string v1, "Dispositivos cercanos"

    const-string v2, "Dispositivos pr\u00f3ximos"

    const-string v3, "Perangkat Terdekat"

    const-string v4, "\u0627\u0644\u0623\u062c\u0647\u0632\u0629 \u0627\u0644\u0642\u0631\u064a\u0628\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    const-string v0, "Emergency Sharing"

    const-string v1, "Compartir en emergencias"

    const-string v2, "Compartilhar em emerg\u00eancia"

    const-string v3, "Berbagi Darurat"

    const-string v4, "\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629 \u0641\u064a \u0627\u0644\u0637\u0648\u0627\u0631\u0626"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    const-string v0, "Calls and Texts on Other Devices"

    const-string v1, "Llamadas y mensajes en otros dispositivos"

    const-string v2, "Chamadas e mensagens em outros dispositivos"

    const-string v3, "Panggilan & SMS di perangkat lain"

    const-string v4, "\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a \u0648\u0627\u0644\u0631\u0633\u0627\u0626\u0644 \u0639\u0644\u0649 \u0623\u062c\u0647\u0632\u0629 \u0623\u062e\u0631\u0649"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    const-string v0, "Satellite"

    const-string v1, "Sat\u00e9lite"

    const-string v2, "Sat\u00e9lite"

    const-string v3, "Satelit"

    const-string v4, "\u0627\u0644\u0642\u0645\u0631 \u0627\u0644\u0635\u0646\u0627\u0639\u064a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    const-string v0, "Adaptive Brightness"

    const-string v1, "Brillo adaptable"

    const-string v2, "Brilho adapt\u00e1vel"

    const-string v3, "Kecerahan Adaptif"

    const-string v4, "\u0627\u0644\u0633\u0637\u0648\u0639 \u0627\u0644\u062a\u0643\u064a\u0641\u064a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string v0, "Phone"

    const-string v1, "Tel\u00e9fono"

    const-string v2, "Telefone"

    const-string v3, "Telepon"

    const-string v4, "\u0627\u0644\u0647\u0627\u062a\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-string v0, "Display Settings"

    const-string v1, "Ajustes de pantalla"

    const-string v2, "Ajustes de Tela"

    const-string v3, "Pengaturan Layar"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string v0, "Add a Control"

    const-string v1, "A\u00f1adir un control"

    const-string v2, "Adicionar um Controle"

    const-string v3, "Tambah Kontrol"

    const-string v4, "\u0625\u0636\u0627\u0641\u0629 \u0639\u0646\u0635\u0631 \u062a\u062d\u0643\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    const-string v0, "Search Controls"

    const-string v1, "Buscar controles"

    const-string v2, "Buscar Controles"

    const-string v3, "Cari Kontrol"

    const-string v4, "\u0627\u0644\u0628\u062d\u062b \u0641\u064a \u0639\u0646\u0627\u0635\u0631 \u0627\u0644\u062a\u062d\u0643\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    const-string v0, "No Results"

    const-string v1, "Sin resultados"

    const-string v2, "Nenhum Resultado"

    const-string v3, "Tidak Ada Hasil"

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u062a\u0627\u0626\u062c"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    const-string v0, "Sections"

    const-string v1, "Secciones"

    const-string v2, "Se\u00e7\u00f5es"

    const-string v3, "Bagian"

    const-string v4, "\u0627\u0644\u0623\u0642\u0633\u0627\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    const-string v0, "All Controls"

    const-string v1, "Todos los controles"

    const-string v2, "Todos os Controles"

    const-string v3, "Semua Kontrol"

    const-string v4, "\u0643\u0644 \u0639\u0646\u0627\u0635\u0631 \u0627\u0644\u062a\u062d\u0643\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    const-string v0, "Media"

    const-string v1, "Multimedia"

    const-string v2, "M\u00eddia"

    const-string v3, "Media"

    const-string v4, "\u0627\u0644\u0648\u0633\u0627\u0626\u0637"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    const-string v0, "Clock"

    const-string v1, "Reloj"

    const-string v2, "Rel\u00f3gio"

    const-string v3, "Jam"

    const-string v4, "\u0627\u0644\u0633\u0627\u0639\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    const-string v0, "Utilities"

    const-string v1, "Utilidades"

    const-string v2, "Utilit\u00e1rios"

    const-string v3, "Utilitas"

    const-string v4, "\u0627\u0644\u0623\u062f\u0648\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    const-string v0, "One UI Quick Settings"

    const-string v1, "Ajustes r\u00e1pidos de One UI"

    const-string v2, "Configura\u00e7\u00f5es r\u00e1pidas do One UI"

    const-string v3, "Pengaturan Cepat One UI"

    const-string v4, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629 \u0641\u064a One UI"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    const-string v0, "Other"

    const-string v1, "Otros"

    const-string v2, "Outros"

    const-string v3, "Lainnya"

    const-string v4, "\u0623\u062e\u0631\u0649"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    const-string v0, "Start"

    const-string v1, "Iniciar"

    const-string v2, "Iniciar"

    const-string v3, "Mulai"

    const-string v4, "\u0628\u062f\u0621"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    const-string v0, "Take Portrait Selfie"

    const-string v1, "Hacer selfie en modo Retrato"

    const-string v2, "Tirar Selfie Retrato"

    const-string v3, "Ambil Swafoto Potret"

    const-string v4, "\u0627\u0644\u062a\u0642\u0627\u0637 \u0633\u064a\u0644\u0641\u064a \u0628\u0648\u0636\u0639 \u0628\u0648\u0631\u062a\u0631\u064a\u0647"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    const-string v0, "Take Portrait"

    const-string v1, "Hacer foto en modo Retrato"

    const-string v2, "Tirar Retrato"

    const-string v3, "Ambil Potret"

    const-string v4, "\u0627\u0644\u062a\u0642\u0627\u0637 \u0635\u0648\u0631\u0629 \u0628\u0648\u0636\u0639 \u0628\u0648\u0631\u062a\u0631\u064a\u0647"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    const-string v0, "Open Calculator"

    const-string v1, "Abrir Calculadora"

    const-string v2, "Abrir Calculadora"

    const-string v3, "Buka Kalkulator"

    const-string v4, "\u0641\u062a\u062d \u0627\u0644\u0622\u0644\u0629 \u0627\u0644\u062d\u0627\u0633\u0628\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    const-string v0, "slide to power off"

    const-string v1, "deslizar para apagar"

    const-string v2, "deslize para desligar"

    const-string v3, "geser untuk mematikan"

    const-string v4, "\u0627\u0633\u062d\u0628 \u0644\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    const-string v0, "slide to restart"

    const-string v1, "deslizar para reiniciar"

    const-string v2, "deslize para reiniciar"

    const-string v3, "geser untuk memulai ulang"

    const-string v4, "\u0627\u0633\u062d\u0628 \u0644\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    const-string v0, "Restart"

    const-string v1, "Reiniciar"

    const-string v2, "Reiniciar"

    const-string v3, "Mulai Ulang"

    const-string v4, "\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    const-string v0, "Power Off"

    const-string v1, "Apagar"

    const-string v2, "Desligar"

    const-string v3, "Matikan"

    const-string v4, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    const-string v0, "Cancel"

    const-string v1, "Cancelar"

    const-string v2, "Cancelar"

    const-string v3, "Batalkan"

    const-string v4, "\u0625\u0644\u063a\u0627\u0621"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    const-string v0, "This Phone"

    const-string v1, "Este tel\u00e9fono"

    const-string v2, "Este telefone"

    const-string v3, "Ponsel Ini"

    const-string v4, "\u0647\u0630\u0627 \u0627\u0644\u0647\u0627\u062a\u0641"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    const-string v0, "Headphones"

    const-string v1, "Auriculares"

    const-string v2, "Fones de ouvido"

    const-string v3, "Headphone"

    const-string v4, "\u0633\u0645\u0627\u0639\u0627\u062a \u0627\u0644\u0631\u0623\u0633"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    const-string v0, "Headset"

    const-string v1, "Auriculares con micr\u00f3fono"

    const-string v2, "Headset"

    const-string v3, "Headset"

    const-string v4, "\u0633\u0645\u0627\u0639\u0629 \u0631\u0623\u0633 \u0628\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    const-string v0, "USB Audio"

    const-string v1, "Audio USB"

    const-string v2, "\u00c1udio USB"

    const-string v3, "Audio USB"

    const-string v4, "\u0635\u0648\u062a USB"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    const-string v0, "External Device"

    const-string v1, "Dispositivo externo"

    const-string v2, "Dispositivo externo"

    const-string v3, "Perangkat Eksternal"

    const-string v4, "\u062c\u0647\u0627\u0632 \u062e\u0627\u0631\u062c\u064a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    const-string v0, "Dock Speaker"

    const-string v1, "Altavoz de base"

    const-string v2, "Alto-falante da base"

    const-string v3, "Speaker Dok"

    const-string v4, "\u0645\u0643\u0628\u0631 \u0635\u0648\u062a \u0627\u0644\u0642\u0627\u0639\u062f\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    const-string v0, "Hearing Aids"

    const-string v1, "Aud\u00edfonos"

    const-string v2, "Aparelhos auditivos"

    const-string v3, "Alat Bantu Dengar"

    const-string v4, "\u0627\u0644\u0645\u0639\u064a\u0646\u0627\u062a \u0627\u0644\u0633\u0645\u0639\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    const-string v0, "Control Other"

    const-string v1, "Controlar otros"

    const-string v2, "Controlar Outros"

    const-string v3, "Kontrol Speaker"

    const-string v4, "\u0627\u0644\u062a\u062d\u0643\u0645 \u0641\u064a \u0645\u0643\u0628\u0631\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const-string v0, "Speakers & TVs"

    const-string v1, "altavoces y televisores"

    const-string v2, "Alto-falantes e TVs"

    const-string v3, "& TV Lain"

    const-string v4, "\u0627\u0644\u0635\u0648\u062a \u0648\u0627\u0644\u062a\u0644\u0641\u0632\u064a\u0648\u0646\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    const-string v0, "Open App"

    const-string v1, "Abrir app"

    const-string v2, "Abrir App"

    const-string v3, "Buka App"

    const-string v4, "\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    const-string v0, "New Focus"

    const-string v1, "Nueva concentraci\u00f3n"

    const-string v2, "Novo Foco"

    const-string v3, "Fokus Baru"

    const-string v4, "\u062a\u0631\u0643\u064a\u0632 \u062c\u062f\u064a\u062f"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    const-string v0, "For 1 hour"

    const-string v1, "Durante 1 hora"

    const-string v2, "Por 1 hora"

    const-string v3, "Selama 1 jam"

    const-string v4, "\u0644\u0645\u062f\u0629 \u0633\u0627\u0639\u0629 \u0648\u0627\u062d\u062f\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    const-string v0, "Until this evening"

    const-string v1, "Hasta esta tarde"

    const-string v2, "At\u00e9 esta noite"

    const-string v3, "Hingga malam ini"

    const-string v4, "\u062d\u062a\u0649 \u0647\u0630\u0627 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    const-string v0, "Until this morning"

    const-string v1, "Hasta esta ma\u00f1ana"

    const-string v2, "At\u00e9 esta manh\u00e3"

    const-string v3, "Hingga pagi ini"

    const-string v4, "\u062d\u062a\u0649 \u0647\u0630\u0627 \u0627\u0644\u0635\u0628\u0627\u062d"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    const-string v0, "Until tomorrow morning"

    const-string v1, "Hasta ma\u00f1ana por la ma\u00f1ana"

    const-string v2, "At\u00e9 amanh\u00e3 de manh\u00e3"

    const-string v3, "Hingga besok pagi"

    const-string v4, "\u062d\u062a\u0649 \u0635\u0628\u0627\u062d \u0627\u0644\u063a\u062f"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    const-string v0, "Until the end of this event"

    const-string v1, "Hasta que termine este evento"

    const-string v2, "At\u00e9 o fim deste evento"

    const-string v3, "Hingga akhir acara ini"

    const-string v4, "\u062d\u062a\u0649 \u0646\u0647\u0627\u064a\u0629 \u0647\u0630\u0627 \u0627\u0644\u062d\u062f\u062b"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    const-string v0, "Silence all notifications"

    const-string v1, "Silenciar todas las notificaciones"

    const-string v2, "Silenciar todas as notifica\u00e7\u00f5es"

    const-string v3, "Bisukan semua notifikasi"

    const-string v4, "\u0625\u0633\u0643\u0627\u062a \u0643\u0644 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    const-string v0, "Wind down and sleep"

    const-string v1, "Rel\u00e1jate y duerme"

    const-string v2, "Relaxe e durma"

    const-string v3, "Bersantai dan tidur"

    const-string v4, "\u0627\u0633\u062a\u0631\u062e\u0650 \u0648\u0646\u064e\u0645"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    const-string v0, "Get things done"

    const-string v1, "Haz lo que tengas que hacer"

    const-string v2, "Conclua suas tarefas"

    const-string v3, "Selesaikan pekerjaan"

    const-string v4, "\u0623\u0646\u062c\u0632 \u0645\u0647\u0627\u0645\u0643"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    const-string v0, "Set aside work and focus on yourself"

    const-string v1, "Deja el trabajo a un lado y c\u00e9ntrate en ti"

    const-string v2, "Deixe o trabalho de lado e foque em voc\u00ea"

    const-string v3, "Kesampingkan pekerjaan dan fokus pada diri sendiri"

    const-string v4, "\u0636\u0639 \u0627\u0644\u0639\u0645\u0644 \u062c\u0627\u0646\u0628\u064b\u0627 \u0648\u0631\u0643\u0651\u0632 \u0639\u0644\u0649 \u0646\u0641\u0633\u0643"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    const-string v0, "Focus on the road"

    const-string v1, "C\u00e9ntrate en la carretera"

    const-string v2, "Foque na estrada"

    const-string v3, "Fokus pada jalan"

    const-string v4, "\u0631\u0643\u0651\u0632 \u0639\u0644\u0649 \u0627\u0644\u0637\u0631\u064a\u0642"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    const-string v0, "Focus on your workout"

    const-string v1, "C\u00e9ntrate en tu entreno"

    const-string v2, "Foque no seu treino"

    const-string v3, "Fokus pada olahraga Anda"

    const-string v4, "\u0631\u0643\u0651\u0632 \u0639\u0644\u0649 \u062a\u0645\u0631\u064a\u0646\u0643"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    const-string v0, "Rest and unwind"

    const-string v1, "Descansa y desconecta"

    const-string v2, "Descanse e relaxe"

    const-string v3, "Istirahat dan bersantai"

    const-string v4, "\u0627\u0633\u062a\u0631\u062d \u0648\u0627\u0633\u062a\u0631\u062e\u0650"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    const-string v0, "Nothing interrupts your game"

    const-string v1, "Que nada interrumpa tu partida"

    const-string v2, "Nada interrompe seu jogo"

    const-string v3, "Tak ada yang mengganggu permainan Anda"

    const-string v4, "\u0644\u0627 \u0634\u064a\u0621 \u064a\u0642\u0627\u0637\u0639 \u0644\u0639\u0628\u062a\u0643"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    const-string v0, "Get lost in a book"

    const-string v1, "Sum\u00e9rgete en un libro"

    const-string v2, "Mergulhe em um livro"

    const-string v3, "Larut dalam buku"

    const-string v4, "\u0627\u0646\u063a\u0645\u0633 \u0641\u064a \u0643\u062a\u0627\u0628"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    const-string v0, "Quiet while you watch"

    const-string v1, "Silencio mientras ves algo"

    const-string v2, "Sil\u00eancio enquanto assiste"

    const-string v3, "Tenang saat menonton"

    const-string v4, "\u0647\u062f\u0648\u0621 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0645\u0634\u0627\u0647\u062f\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    const-string v0, "Translator app"

    const-string v1, "App de traducci\u00f3n"

    const-string v2, "App de tradu\u00e7\u00e3o"

    const-string v3, "App penerjemah"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u062a\u0631\u062c\u0645\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    const-string v0, "Home app"

    const-string v1, "App Casa"

    const-string v2, "App Casa"

    const-string v3, "App Rumah"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u0646\u0632\u0644"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    const-string v0, "Recognize Music app"

    const-string v1, "App de reconocimiento de m\u00fasica"

    const-string v2, "App de reconhecimento de m\u00fasica"

    const-string v3, "App pengenal musik"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u062a\u0639\u0631\u0641 \u0639\u0644\u0649 \u0627\u0644\u0645\u0648\u0633\u064a\u0642\u0649"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    const-string v0, "Voice Memo app"

    const-string v1, "App de notas de voz"

    const-string v2, "App de memos de voz"

    const-string v3, "App memo suara"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u0630\u0643\u0631\u0627\u062a \u0627\u0644\u0635\u0648\u062a\u064a\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    const-string v0, "Magnifier app"

    const-string v1, "App de lupa"

    const-string v2, "App de lupa"

    const-string v3, "App kaca pembesar"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u0643\u0628\u0631"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    const-string v0, "Quick Note app"

    const-string v1, "App de notas"

    const-string v2, "App de notas"

    const-string v3, "App catatan"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    const-string v0, "Wallet app"

    const-string v1, "App de cartera"

    const-string v2, "App de carteira"

    const-string v3, "App dompet"

    const-string v4, "\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u062d\u0641\u0638\u0629"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Tr$Holder;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 50
    if-eqz p4, :cond_1b

    invoke-static {p4}, Ldev/flexy/controlcenter/Lang;->rtlText(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u200f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 51
    :cond_1b
    sget-object v0, Ldev/flexy/controlcenter/Tr$Holder;->MAP:Ljava/util/HashMap;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const/4 v2, 0x2

    aput-object p3, v1, v2

    const/4 v2, 0x3

    aput-object p4, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    return-void
.end method
