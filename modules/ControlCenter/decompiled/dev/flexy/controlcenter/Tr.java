package dev.flexy.controlcenter;

import java.util.HashMap;

/* loaded from: classes.dex */
final class Tr {
    private Tr() {
    }

    static String get(String str, int i) {
        int i2 = i - 3;
        if (i2 >= 0 && i2 <= 3) {
            String[] strArr = Holder.MAP.get(str);
            String str2 = strArr != null ? strArr[i2] : null;
            return str2 != null ? str2 : str;
        }
        return str;
    }

    static boolean isTranslation(String str, String str2) {
        String[] strArr = Holder.MAP.get(str2);
        if (strArr == null) {
            return false;
        }
        for (String str3 : strArr) {
            if (str.equals(str3)) {
                return true;
            }
        }
        return false;
    }

    static int size() {
        return Holder.MAP.size();
    }

    private static final class Holder {
        static final HashMap<String, String[]> MAP = new HashMap<>(512);

        private Holder() {
        }

        static {
            p("On", "Activado", "Ativado", "Nyala", "تشغيل");
            p("Off", "Desactivado", "Desativado", "Mati", "إيقاف");
            p("Settings", "Ajustes", "Ajustes", "Pengaturan", "الإعدادات");
            p("No SIM", "Sin SIM", "Sem SIM", "Tidak Ada SIM", "لا توجد SIM");
            p("Not Playing", "No se está reproduciendo", "Não Reproduzindo", "Tidak Diputar", "لا يتم التشغيل");
            p("Focus", "Concentración", "Foco", "Fokus", "التركيز");
            p("Do Not Disturb", "No molestar", "Não Perturbe", "Jangan Ganggu", "عدم الإزعاج");
            p("Connectivity", "Conectividad", "Conectividade", "Konektivitas", "الاتصال");
            p("Now Playing", "Reproduciendo", "Reproduzindo", "Sedang Diputar", "قيد التشغيل");
            p("Airplane Mode", "Modo avión", "Modo Avião", "Mode Pesawat", "وضع الطيران");
            p("Mobile Data", "Datos móviles", "Dados Celulares", "Data Seluler", "البيانات الخلوية");
            p("Personal Hotspot", "Punto de acceso personal", "Acesso Pessoal", "Hotspot Pribadi", "نقطة الاتصال الشخصية");
            p("Orientation Lock", "Bloqueo de orientación", "Bloqueio de Orientação", "Kunci Orientasi", "قفل الاتجاه");
            p("Silent Mode", "Modo silencio", "Modo Silencioso", "Mode Senyap", "وضع الصامت");
            p("Brightness", "Brillo", "Brilho", "Kecerahan", "السطوع");
            p("Volume", "Volumen", "Volume", "Volume", "مستوى الصوت");
            p("Flashlight", "Linterna", "Lanterna", "Senter", "المصباح");
            p("Timer", "Temporizador", "Timer", "Timer", "المؤقت");
            p("Calculator", "Calculadora", "Calculadora", "Kalkulator", "الآلة الحاسبة");
            p("Camera", "Cámara", "Câmera", "Kamera", "الكاميرا");
            p("QR Code Scanner", "Escáner de códigos QR", "Leitor de Código QR", "Pemindai Kode QR", "ماسح رمز QR");
            p("Not Connected", "No conectado", "Não Conectado", "Tidak Terhubung", "غير متصل");
            p("Display", "Pantalla", "Tela", "Layar", "الشاشة");
            p("Sound", "Sonido", "Som", "Suara", "الصوت");
            p("Vibrate", "Vibración", "Vibrar", "Getar", "اهتزاز");
            p("Mute", "Silencio", "Mudo", "Bisu", "كتم الصوت");
            p("Sound Settings", "Ajustes de sonido", "Ajustes de Som", "Pengaturan Suara", "إعدادات الصوت");
            p("Take Photo", "Hacer foto", "Tirar Foto", "Ambil Foto", "التقاط صورة");
            p("Record Video", "Grabar vídeo", "Gravar Vídeo", "Rekam Video", "تسجيل فيديو");
            p("Take Selfie", "Hacer selfie", "Tirar Selfie", "Ambil Swafoto", "التقاط سيلفي");
            p("Start Timer", "Iniciar temporizador", "Iniciar Timer", "Mulai Timer", "بدء المؤقت");
            p("Start Stopwatch", "Iniciar cronómetro", "Iniciar Cronômetro", "Mulai Stopwatch", "بدء ساعة الإيقاف");
            p("Create Alarm", "Crear alarma", "Criar Alarme", "Buat Alarm", "إنشاء منبه");
            p("No One", "Nadie", "Ninguém", "Tidak Seorang Pun", "لا أحد");
            p("Contacts Only", "Solo contactos", "Somente Contatos", "Hanya Kontak", "جهات الاتصال فقط");
            p("Everyone for 10 Minutes", "Todos durante 10 minutos", "Todos por 10 Minutos", "Semua Orang selama 10 Menit", "الجميع لمدة 10 دقائق");
            p("Everyone", "Todos", "Todos", "Semua Orang", "الجميع");
            p("Quick Share Settings", "Ajustes de Quick Share", "Ajustes do Quick Share", "Pengaturan Quick Share", "إعدادات Quick Share");
            p("Wi-Fi Settings", "Ajustes de Wi-Fi", "Ajustes de Wi-Fi", "Pengaturan Wi-Fi", "إعدادات Wi-Fi");
            p("Bluetooth Settings", "Ajustes de Bluetooth", "Ajustes de Bluetooth", "Pengaturan Bluetooth", "إعدادات Bluetooth");
            p("Mobile Data Options", "Opciones de datos móviles", "Opções de Dados Celulares", "Pilihan Data Seluler", "خيارات البيانات الخلوية");
            p("Personal Hotspot Settings", "Ajustes del punto de acceso personal", "Ajustes do Acesso Pessoal", "Pengaturan Hotspot Pribadi", "إعدادات نقطة الاتصال الشخصية");
            p("VPN Settings", "Ajustes de VPN", "Ajustes de VPN", "Pengaturan VPN", "إعدادات VPN");
            p("NFC Settings", "Ajustes de NFC", "Ajustes de NFC", "Pengaturan NFC", "إعدادات NFC");
            p("Connections Settings", "Ajustes de conexiones", "Ajustes de Conexões", "Pengaturan Koneksi", "إعدادات الاتصالات");
            p("Connecting…", "Conectando…", "Conectando…", "Menghubungkan…", "جارٍ الاتصال…");
            p("Connected", "Conectado", "Conectado", "Terhubung", "متصل");
            p("Searching for Networks…", "Buscando redes…", "Buscando Redes…", "Mencari Jaringan…", "جارٍ البحث عن الشبكات…");
            p("No Networks Available", "No hay redes disponibles", "Nenhuma Rede Disponível", "Tidak Ada Jaringan Tersedia", "لا توجد شبكات متاحة");
            p("Loading…", "Cargando…", "Carregando…", "Memuat…", "جارٍ التحميل…");
            p("No Paired Devices", "No hay dispositivos enlazados", "Nenhum Dispositivo Emparelhado", "Tidak Ada Perangkat Dipasangkan", "لا توجد أجهزة مقترنة");
            p("No Connected Devices", "No hay dispositivos conectados", "Nenhum Dispositivo Conectado", "Tidak Ada Perangkat Terhubung", "لا توجد أجهزة متصلة");
            p("Unavailable", "No disponible", "Indisponível", "Tidak Tersedia", "غير متوفر");
            p("Wi-Fi Off", "Wi-Fi desactivado", "Wi-Fi Desativado", "Wi-Fi Mati", "Wi-Fi متوقف");
            p("Bluetooth Off", "Bluetooth desactivado", "Bluetooth Desativado", "Bluetooth Mati", "Bluetooth متوقف");
            p("Translate", "Traducir", "Traduzir", "Terjemahkan", "ترجمة");
            p("Alarm", "Alarma", "Alarme", "Alarm", "المنبه");
            p("Stopwatch", "Cronómetro", "Cronômetro", "Stopwatch", "ساعة الإيقاف");
            p("Magnifier", "Lupa", "Lupa", "Kaca Pembesar", "المكبر");
            p("Text Size", "Tamaño del texto", "Tamanho do Texto", "Ukuran Teks", "حجم النص");
            p("Voice Memo", "Nota de voz", "Memo de Voz", "Memo Suara", "مذكرة صوتية");
            p("Screen Recording", "Grabación de pantalla", "Gravação de Tela", "Perekaman Layar", "تسجيل الشاشة");
            p("Quick Note", "Nota rápida", "Nota Rápida", "Catatan Cepat", "ملاحظة سريعة");
            p("Google Wallet", "Google Wallet", "Google Carteira", "Google Wallet", "محفظة Google");
            p("Open Google Wallet", "Abrir Google Wallet", "Abrir Google Carteira", "Buka Google Wallet", "فتح محفظة Google");
            p("Contactless Payments", "Pagos sin contacto", "Pagamentos por aproximação", "Pembayaran nirsentuh", "الدفع اللاتلامسي");
            p("Low Power Mode", "Modo de bajo consumo", "Modo Pouca Energia", "Mode Daya Rendah", "وضع الطاقة المنخفضة");
            p("Home", "Casa", "Casa", "Rumah", "المنزل");
            p("Scene or Accessory", "Ambiente o accesorio", "Cena ou Acessório", "Skena atau Aksesori", "مشهد أو ملحق");
            p("Recognize Music", "Reconocer música", "Reconhecer Música", "Kenali Musik", "التعرف على الموسيقى");
            p("Ambient Music", "Música ambiental", "Música Ambiente", "Musik Latar", "موسيقى محيطة");
            p("Sleep", "Sueño", "Sono", "Tidur", "النوم");
            p("Chill", "Relax", "Relaxar", "Santai", "استرخاء");
            p("Productivity", "Productividad", "Produtividade", "Produktivitas", "الإنتاجية");
            p("Wellbeing", "Bienestar", "Bem-estar", "Kesejahteraan", "الرفاهية");
            p("All Alarms", "Todas las alarmas", "Todos os Alarmes", "Semua Alarm", "كل المنبهات");
            p("Battery Settings", "Ajustes de batería", "Ajustes de Bateria", "Pengaturan Baterai", "إعدادات البطارية");
            p("Accessibility", "Accesibilidad", "Acessibilidade", "Aksesibilitas", "تسهيلات الاستخدام");
            p("Security & Privacy", "Seguridad y privacidad", "Segurança e Privacidade", "Keamanan & Privasi", "الأمان والخصوصية");
            p("Samsung Features", "Funciones de Samsung", "Recursos Samsung", "Fitur Samsung", "ميزات Samsung");
            p("Other Apps", "Otras apps", "Outros Apps", "App Lain", "تطبيقات أخرى");
            p("Mobile Hotspot", "Zona Wi-Fi", "Roteador Wi-Fi", "Hotspot Seluler", "نقطة الاتصال المحمولة");
            p("Nearby Share", "Compartir con Nearby", "Compartilhar por proximidade", "Berbagi Langsung", "المشاركة القريبة");
            p("Location", "Ubicación", "Localização", "Lokasi", "الموقع");
            p("Data Saver", "Ahorro de datos", "Economia de dados", "Penghemat Data", "توفير البيانات");
            p("Eye Comfort Shield", "Escudo de confort visual", "Conforto visual", "Pelindung Kenyamanan Mata", "درع راحة العين");
            p("Night Light", "Luz nocturna", "Luz noturna", "Cahaya Malam", "الإضاءة الليلية");
            p("Dark Mode", "Modo oscuro", "Modo escuro", "Mode Gelap", "الوضع الداكن");
            p("Font Size", "Tamaño de fuente", "Tamanho da fonte", "Ukuran Font", "حجم الخط");
            p("Sound Mode", "Modo de sonido", "Modo de som", "Mode Suara", "وضع الصوت");
            p("Media Output", "Salida multimedia", "Saída de mídia", "Output media", "إخراج الوسائط");
            p("Hearing Devices", "Dispositivos auditivos", "Dispositivos auditivos", "Perangkat Pendengaran", "أجهزة السمع");
            p("Modes", "Modos", "Modos", "Mode", "الأوضاع");
            p("Camera Access", "Acceso a la cámara", "Acesso à câmera", "Akses Kamera", "الوصول إلى الكاميرا");
            p("Microphone Access", "Acceso al micrófono", "Acesso ao microfone", "Akses Mikrofon", "الوصول إلى الميكروفون");
            p("Cast", "Enviar", "Transmitir", "Transmisikan", "بث");
            p("Notes", "Notas", "Notas", "Catatan", "الملاحظات");
            p("Work Profile", "Perfil de trabajo", "Perfil de trabalho", "Profil Kerja", "ملف العمل");
            p("Device Controls", "Control de dispositivos", "Controles de dispositivos", "Kontrol Perangkat", "التحكم في الأجهزة");
            p("Color Inversion", "Inversión de colores", "Inversão de cores", "Inversi Warna", "عكس الألوان");
            p("Color Correction", "Corrección de color", "Correção de cor", "Koreksi Warna", "تصحيح الألوان");
            p("Color Adjustment", "Ajuste de color", "Ajuste de cor", "Penyesuaian Warna", "ضبط الألوان");
            p("High Contrast Fonts", "Fuentes de alto contraste", "Fontes de alto contraste", "Font Kontras Tinggi", "خطوط عالية التباين");
            p("Color Lens", "Lente de color", "Lente de cor", "Lensa Warna", "عدسة الألوان");
            p("Extra Dim", "Atenuación extra", "Escurecimento extra", "Ekstra Redup", "تعتيم إضافي");
            p("Sync", "Sincronizar", "Sincronizar", "Sinkronisasi", "المزامنة");
            p("Screen Capture", "Captura de pantalla", "Captura de tela", "Tangkapan Layar", "التقاط الشاشة");
            p("Privacy Display", "Privacidad de pantalla", "Privacidade da tela", "Privasi Layar", "خصوصية الشاشة");
            p("Secure Folder", "Carpeta segura", "Pasta Segura", "Folder Aman", "المجلد الآمن");
            p("Modes and Routines", "Modos y rutinas", "Modos e Rotinas", "Mode dan Rutinitas", "الأوضاع والروتين");
            p("Link to Windows", "Enlace a Windows", "Vincular ao Windows", "Tautan ke Windows", "الارتباط بـ Windows");
            p("Search", "Buscar", "Pesquisar", "Cari", "بحث");
            p("Safety", "Seguridad", "Segurança", "Keselamatan", "السلامة");
            p("Second Screen", "Segunda pantalla", "Segunda tela", "Layar Kedua", "الشاشة الثانية");
            p("Wi-Fi Calling", "Llamadas por Wi-Fi", "Chamadas por Wi-Fi", "Panggilan Wi-Fi", "الاتصال عبر Wi-Fi");
            p("Edge Lighting", "Iluminación de bordes", "Iluminação de borda", "Pencahayaan Tepi", "إضاءة الحافة");
            p("Nearby Devices", "Dispositivos cercanos", "Dispositivos próximos", "Perangkat Terdekat", "الأجهزة القريبة");
            p("Emergency Sharing", "Compartir en emergencias", "Compartilhar em emergência", "Berbagi Darurat", "المشاركة في الطوارئ");
            p("Calls and Texts on Other Devices", "Llamadas y mensajes en otros dispositivos", "Chamadas e mensagens em outros dispositivos", "Panggilan & SMS di perangkat lain", "المكالمات والرسائل على أجهزة أخرى");
            p("Satellite", "Satélite", "Satélite", "Satelit", "القمر الصناعي");
            p("Adaptive Brightness", "Brillo adaptable", "Brilho adaptável", "Kecerahan Adaptif", "السطوع التكيفي");
            p("Phone", "Teléfono", "Telefone", "Telepon", "الهاتف");
            p("Display Settings", "Ajustes de pantalla", "Ajustes de Tela", "Pengaturan Layar", "إعدادات الشاشة");
            p("Add a Control", "Añadir un control", "Adicionar um Controle", "Tambah Kontrol", "إضافة عنصر تحكم");
            p("Search Controls", "Buscar controles", "Buscar Controles", "Cari Kontrol", "البحث في عناصر التحكم");
            p("No Results", "Sin resultados", "Nenhum Resultado", "Tidak Ada Hasil", "لا توجد نتائج");
            p("Sections", "Secciones", "Seções", "Bagian", "الأقسام");
            p("All Controls", "Todos los controles", "Todos os Controles", "Semua Kontrol", "كل عناصر التحكم");
            p("Media", "Multimedia", "Mídia", "Media", "الوسائط");
            p("Clock", "Reloj", "Relógio", "Jam", "الساعة");
            p("Utilities", "Utilidades", "Utilitários", "Utilitas", "الأدوات");
            p("One UI Quick Settings", "Ajustes rápidos de One UI", "Configurações rápidas do One UI", "Pengaturan Cepat One UI", "الإعدادات السريعة في One UI");
            p("Other", "Otros", "Outros", "Lainnya", "أخرى");
            p("Start", "Iniciar", "Iniciar", "Mulai", "بدء");
            p("Take Portrait Selfie", "Hacer selfie en modo Retrato", "Tirar Selfie Retrato", "Ambil Swafoto Potret", "التقاط سيلفي بوضع بورتريه");
            p("Take Portrait", "Hacer foto en modo Retrato", "Tirar Retrato", "Ambil Potret", "التقاط صورة بوضع بورتريه");
            p("Open Calculator", "Abrir Calculadora", "Abrir Calculadora", "Buka Kalkulator", "فتح الآلة الحاسبة");
            p("slide to power off", "deslizar para apagar", "deslize para desligar", "geser untuk mematikan", "اسحب لإيقاف التشغيل");
            p("slide to restart", "deslizar para reiniciar", "deslize para reiniciar", "geser untuk memulai ulang", "اسحب لإعادة التشغيل");
            p("Restart", "Reiniciar", "Reiniciar", "Mulai Ulang", "إعادة التشغيل");
            p("Power Off", "Apagar", "Desligar", "Matikan", "إيقاف التشغيل");
            p("Cancel", "Cancelar", "Cancelar", "Batalkan", "إلغاء");
            p("This Phone", "Este teléfono", "Este telefone", "Ponsel Ini", "هذا الهاتف");
            p("Headphones", "Auriculares", "Fones de ouvido", "Headphone", "سماعات الرأس");
            p("Headset", "Auriculares con micrófono", "Headset", "Headset", "سماعة رأس بميكروفون");
            p("USB Audio", "Audio USB", "Áudio USB", "Audio USB", "صوت USB");
            p("External Device", "Dispositivo externo", "Dispositivo externo", "Perangkat Eksternal", "جهاز خارجي");
            p("Dock Speaker", "Altavoz de base", "Alto-falante da base", "Speaker Dok", "مكبر صوت القاعدة");
            p("Hearing Aids", "Audífonos", "Aparelhos auditivos", "Alat Bantu Dengar", "المعينات السمعية");
            p("Control Other", "Controlar otros", "Controlar Outros", "Kontrol Speaker", "التحكم في مكبرات");
            p("Speakers & TVs", "altavoces y televisores", "Alto-falantes e TVs", "& TV Lain", "الصوت والتلفزيونات");
            p("Open App", "Abrir app", "Abrir App", "Buka App", "فتح التطبيق");
            p("New Focus", "Nueva concentración", "Novo Foco", "Fokus Baru", "تركيز جديد");
            p("For 1 hour", "Durante 1 hora", "Por 1 hora", "Selama 1 jam", "لمدة ساعة واحدة");
            p("Until this evening", "Hasta esta tarde", "Até esta noite", "Hingga malam ini", "حتى هذا المساء");
            p("Until this morning", "Hasta esta mañana", "Até esta manhã", "Hingga pagi ini", "حتى هذا الصباح");
            p("Until tomorrow morning", "Hasta mañana por la mañana", "Até amanhã de manhã", "Hingga besok pagi", "حتى صباح الغد");
            p("Until the end of this event", "Hasta que termine este evento", "Até o fim deste evento", "Hingga akhir acara ini", "حتى نهاية هذا الحدث");
            p("Silence all notifications", "Silenciar todas las notificaciones", "Silenciar todas as notificações", "Bisukan semua notifikasi", "إسكات كل الإشعارات");
            p("Wind down and sleep", "Relájate y duerme", "Relaxe e durma", "Bersantai dan tidur", "استرخِ ونَم");
            p("Get things done", "Haz lo que tengas que hacer", "Conclua suas tarefas", "Selesaikan pekerjaan", "أنجز مهامك");
            p("Set aside work and focus on yourself", "Deja el trabajo a un lado y céntrate en ti", "Deixe o trabalho de lado e foque em você", "Kesampingkan pekerjaan dan fokus pada diri sendiri", "ضع العمل جانبًا وركّز على نفسك");
            p("Focus on the road", "Céntrate en la carretera", "Foque na estrada", "Fokus pada jalan", "ركّز على الطريق");
            p("Focus on your workout", "Céntrate en tu entreno", "Foque no seu treino", "Fokus pada olahraga Anda", "ركّز على تمرينك");
            p("Rest and unwind", "Descansa y desconecta", "Descanse e relaxe", "Istirahat dan bersantai", "استرح واسترخِ");
            p("Nothing interrupts your game", "Que nada interrumpa tu partida", "Nada interrompe seu jogo", "Tak ada yang mengganggu permainan Anda", "لا شيء يقاطع لعبتك");
            p("Get lost in a book", "Sumérgete en un libro", "Mergulhe em um livro", "Larut dalam buku", "انغمس في كتاب");
            p("Quiet while you watch", "Silencio mientras ves algo", "Silêncio enquanto assiste", "Tenang saat menonton", "هدوء أثناء المشاهدة");
            p("Translator app", "App de traducción", "App de tradução", "App penerjemah", "تطبيق الترجمة");
            p("Home app", "App Casa", "App Casa", "App Rumah", "تطبيق المنزل");
            p("Recognize Music app", "App de reconocimiento de música", "App de reconhecimento de música", "App pengenal musik", "تطبيق التعرف على الموسيقى");
            p("Voice Memo app", "App de notas de voz", "App de memos de voz", "App memo suara", "تطبيق المذكرات الصوتية");
            p("Magnifier app", "App de lupa", "App de lupa", "App kaca pembesar", "تطبيق المكبر");
            p("Quick Note app", "App de notas", "App de notas", "App catatan", "تطبيق الملاحظات");
            p("Wallet app", "App de cartera", "App de carteira", "App dompet", "تطبيق المحفظة");
        }

        private static void p(String str, String str2, String str3, String str4, String str5) {
            if (str5 != null && !Lang.rtlText(str5)) {
                str5 = "\u200f" + str5;
            }
            MAP.put(str, new String[]{str2, str3, str4, str5});
        }
    }
}
