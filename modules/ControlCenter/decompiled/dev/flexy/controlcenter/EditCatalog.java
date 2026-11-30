package dev.flexy.controlcenter;

import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import dev.flexy.controlcenter.EditTiles;
import dev.flexy.controlcenter.FeatureEdit;
import dev.flexy.controlcenter.Modules;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class EditCatalog {
    static final float BOTTOM = 60.0f;
    static final float CELL = 58.0f;
    static final float COL_PITCH = 93.95f;
    static final int FEATURED_MAX = 13;
    static final float FIRST_HEADER = 107.3f;
    static final float FIRST_TOP = 108.5f;
    static final float GRID_LEFT = 26.575012f;
    static final float HAIR_AFTER_ROWS = 17.2f;
    static final float HEADER_AFTER_HAIR = 41.0f;
    static final float LABEL_FIRST = 10.5f;
    static final float LABEL_LINE = 11.0f;
    static final float LABEL_SIZE = 11.0f;
    static final float LABEL_WIDTH_1 = 84.0f;
    private static final int MAX_ROWS = 96;
    static final float PITCH = 93.4f;
    static final float ROWS_AFTER_HAIR = 77.0f;
    float height;
    private float labelCap;
    boolean nothing;
    float nothingY;
    private static final String[][] ORDER = {new String[]{"Подключения", "antenna", "FF34C759"}, new String[]{"Экран", "sun.max", "FF0A84FF"}, new String[]{"Звук", "speaker.wave.3", "FFFF375F"}, new String[]{"Медиа", "music.notes", "FFFF3B30"}, new String[]{"Камера", "camera", "FF636366"}, new String[]{"Часы", "alarm", "FF1C1C1E"}, new String[]{"Инструменты", "flashlight.on", "FF636366"}, new String[]{"Режимы", "moon", "FF5E5CE6"}, new String[]{CtlText.SEC_ACCESSIBILITY[0], "accessibility", "FF0A84FF"}, new String[]{CtlText.SEC_SECURITY[0], "lock", "FF30B0C7"}, new String[]{CtlText.SEC_SAMSUNG[0], "gear", "FF3E91FF"}, new String[]{CtlText.AMBIENT[0], "music.notes", "FF8E5CF7"}, new String[]{CtlText.SEC_APPS[0], "ellipsis", "FF636366"}};
    private static final String[][] KIND_SECTION = {new String[]{"connectivity", "Подключения"}, new String[]{"nowplaying", "Медиа"}, new String[]{"rotation", "Экран"}, new String[]{"brightness", "Экран"}, new String[]{"darkmode", "Экран"}, new String[]{"silent", "Звук"}, new String[]{"volume", "Звук"}, new String[]{"focus", "Режимы"}, new String[]{"flashlight", "Инструменты"}, new String[]{"timer", "Часы"}, new String[]{"calculator", "Инструменты"}, new String[]{"camera", "Камера"}, new String[]{"mirroring", "Инструменты"}, new String[]{"scanner", "Камера"}};
    private static final String[][] KEYWORDS = {new String[]{"alarm", "Часы"}, new String[]{"stopwatch", "Часы"}, new String[]{"timer", "Часы"}, new String[]{"clock", "Часы"}, new String[]{"record", "Камера"}, new String[]{"camera", "Камера"}, new String[]{"video", "Камера"}, new String[]{"selfie", "Камера"}, new String[]{"scan", "Камера"}, new String[]{"qr", "Камера"}, new String[]{"wifi", "Подключения"}, new String[]{"bluetooth", "Подключения"}, new String[]{"airplane", "Подключения"}, new String[]{"hotspot", "Подключения"}, new String[]{"vpn", "Подключения"}, new String[]{"nfc", "Подключения"}, new String[]{"share", "Подключения"}, new String[]{"airdrop", "Подключения"}, new String[]{"cellular", "Подключения"}, new String[]{"data", "Подключения"}, new String[]{"dark", "Экран"}, new String[]{"night", "Экран"}, new String[]{"eye", "Экран"}, new String[]{"bright", "Экран"}, new String[]{"text", "Экран"}, new String[]{"display", "Экран"}, new String[]{"sound", "Звук"}, new String[]{"volume", "Звук"}, new String[]{"silent", "Звук"}, new String[]{"ring", "Звук"}, new String[]{"hearing", "Звук"}, new String[]{"music", "Медиа"}, new String[]{"media", "Медиа"}, new String[]{"play", "Медиа"}, new String[]{"focus", "Режимы"}, new String[]{"dnd", "Режимы"}, new String[]{"mode", "Режимы"}, new String[]{"sleep", "Режимы"}};
    private static final String[] FEATURED = {"alarm", "timer", "textsize", "voicememo", "darkmode", "flashlight", "screenrecord", "stopwatch", "quicknote", "lowpower", "scanner", "mirroring", "recognizemusic", "calculator", "camera", "nowplaying", "home", "@WifiTile", "@SBluetoothTile"};
    final List<Section> sections = new ArrayList();
    private final TextPaint labelPaint = new TextPaint();
    private final boolean[] grid = new boolean[384];

    static final class Item {
        final int addH;
        final int addW;
        int fillColor;
        String fillGlyph;
        final String glyph;
        final int h;
        Drawable icon;
        final String inner;
        final String innerSub;
        final String key;
        final String kind;
        StaticLayout label;
        float labelTop;
        final String section;
        boolean shown;
        int steps;
        final EditTiles.Mirror tile;
        final String title;
        final int w;
        int iconVersion = -1;
        final RectF r = new RectF();
        final RectF hit = new RectF();

        Item(String str, String str2, String str3, EditTiles.Mirror mirror, int i, int i2, String str4) {
            this.kind = str;
            this.title = str2 == null ? str : str2;
            this.glyph = str3;
            this.tile = mirror;
            this.addW = Math.max(1, i);
            this.addH = Math.max(1, i2);
            this.w = Math.min(2, this.addW);
            this.h = Math.min(2, this.addH);
            this.section = str4;
            this.key = EditCatalog.norm(this.title + " " + (str4 != null ? str4 : "") + " " + CtlText.searchExtra(str, str4, mirror));
            String[] galleryText = CtlControls.galleryText(str);
            this.inner = galleryText != null ? galleryText[0] : null;
            this.innerSub = galleryText != null ? galleryText[1] : null;
        }

        Item copy() {
            Item item = new Item(this.kind, this.title, this.glyph, this.tile, this.addW, this.addH, this.section);
            item.fillGlyph = this.fillGlyph;
            item.fillColor = this.fillColor;
            item.steps = this.steps;
            return item;
        }

        Drawable icon() {
            if (this.tile == null) {
                return null;
            }
            if (this.iconVersion != this.tile.iconVersion) {
                this.iconVersion = this.tile.iconVersion;
                this.icon = EditTileModule.copy(this.tile.iconDrawable);
                if (this.icon != null) {
                    this.icon.setTint(-1);
                }
            }
            return this.icon;
        }
    }

    static final class Section {
        float bottom;
        final int color;
        final String glyph;
        float hairY;
        boolean hairline;
        float headerY;
        final List<Item> items = new ArrayList();
        final String key;
        boolean shown;
        final String title;
        float top;

        Section(String str, String str2, int i) {
            this.key = str;
            this.title = str.isEmpty() ? str : FeatureEdit.T.sec(str);
            this.glyph = str2;
            this.color = i;
        }
    }

    private EditCatalog() {
    }

    static EditCatalog build(CCView cCView) {
        EditCatalog editCatalog = new EditCatalog();
        Section section = new Section("", null, 0);
        editCatalog.sections.add(section);
        for (String[] strArr : ORDER) {
            editCatalog.sections.add(new Section(strArr[0], strArr[1], (int) Long.parseLong(strArr[2], 16)));
        }
        ArrayList<Item> arrayList = new ArrayList();
        Iterator<Modules.Info> it = Modules.all().iterator();
        while (it.hasNext()) {
            Modules.Info next = it.next();
            if (next != null) {
                try {
                    if (!EditTiles.isTileKind(next.kind)) {
                        int[] iArr = (next.sizes == null || next.sizes.length <= 0) ? new int[]{1, 1} : next.sizes[0];
                        Item item = new Item(next.kind, next.title, glyphOf(next), null, iArr[0], iArr[1], sectionOf(next));
                        if ("brightness".equals(next.kind)) {
                            item.fillGlyph = "sun.max";
                            item.fillColor = -14335;
                        } else if ("volume".equals(next.kind)) {
                            item.fillGlyph = "speaker.wave.3";
                            item.fillColor = -16727833;
                        } else if (item.w == 1 && item.h == 2) {
                            item.fillGlyph = item.glyph;
                            item.fillColor = -16742145;
                        }
                        if ("textsize".equals(next.kind)) {
                            item.steps = Math.max(0, CtlTextSizeModule.STEPS.length - 1);
                        }
                        editCatalog.section(item.section).items.add(item);
                        arrayList.add(item);
                    }
                } catch (Throwable th) {
                    XLog.e("gallery kind " + (next != null ? next.kind : null), th);
                }
            }
        }
        ArrayList<Item> arrayList2 = new ArrayList();
        try {
            for (EditTiles.Mirror mirror : EditTiles.offered()) {
                String str = mirror.kind().section;
                Item item2 = new Item("tile:" + mirror.spec, mirror.title(), mirror.glyphOn(), mirror, 1, 1, str);
                editCatalog.section(str).items.add(item2);
                arrayList2.add(item2);
            }
        } catch (Throwable th2) {
            XLog.e("gallery tiles", th2);
        }
        for (String str2 : FEATURED) {
            if (section.items.size() >= FEATURED_MAX) {
                break;
            }
            if (str2.startsWith("@")) {
                String substring = str2.substring(1);
                for (Item item3 : arrayList2) {
                    if (substring.equals(item3.tile.cls)) {
                        break;
                    }
                }
                item3 = null;
            } else {
                for (Item item32 : arrayList) {
                    if (str2.equals(item32.kind)) {
                        break;
                    }
                }
                item32 = null;
            }
            if (item32 != null) {
                section.items.add(item32.copy());
            }
        }
        for (int size = editCatalog.sections.size() - 1; size >= 0; size--) {
            if (editCatalog.sections.get(size).items.isEmpty()) {
                editCatalog.sections.remove(size);
            }
        }
        editCatalog.sortSections();
        editCatalog.buildLabels(cCView);
        return editCatalog;
    }

    private static String glyphOf(Modules.Info info) {
        String str = info.glyph;
        return "connectivity".equals(info.kind) ? "antenna" : "nowplaying".equals(info.kind) ? "music.notes" : str == null ? "circle.fill" : str;
    }

    static String sectionOf(Modules.Info info) {
        for (String[] strArr : KIND_SECTION) {
            if (strArr[0].equals(info.kind)) {
                return strArr[1];
            }
        }
        if (info.section != null && !info.section.isEmpty()) {
            return FeatureEdit.T.secKey(info.section);
        }
        String lowerCase = info.kind.toLowerCase(Locale.ROOT);
        for (String[] strArr2 : KEYWORDS) {
            if (lowerCase.contains(strArr2[0])) {
                return strArr2[1];
            }
        }
        return "Другие";
    }

    private Section section(String str) {
        Section section;
        int i;
        if (str == null || str.isEmpty()) {
            str = "Другие";
        }
        for (Section section2 : this.sections) {
            if (str.equals(section2.key)) {
                return section2;
            }
        }
        if ("Быстрые настройки One UI".equals(str)) {
            section = new Section(str, "gear", -12676609);
        } else if ("Другие".equals(str)) {
            section = new Section(str, "ellipsis", -10263706);
        } else {
            section = new Section(str, "circle.fill", -10263706);
        }
        int size = this.sections.size();
        int i2 = 0;
        while (true) {
            i = i2;
            if (i >= this.sections.size()) {
                i = size;
                break;
            }
            String str2 = this.sections.get(i).key;
            if ("Другие".equals(str2) || ("Быстрые настройки One UI".equals(str2) && !"Другие".equals(str))) {
                break;
            }
            i2 = i + 1;
        }
        this.sections.add(i, section);
        return section;
    }

    private void sortSections() {
        try {
            if (this.sections.size() >= 3) {
                Collator collator = Collator.getInstance(Lang.locale());
                collator.setStrength(1);
                ArrayList arrayList = new ArrayList();
                Section section = null;
                Section section2 = null;
                for (Section section3 : this.sections) {
                    if (section3.title.isEmpty() && section == null) {
                        section = section3;
                    } else if ("Другие".equals(section3.key)) {
                        section2 = section3;
                    } else {
                        arrayList.add(section3);
                    }
                }
                Collections.sort(arrayList, EditCatalog$$Lambda$1.lambdaFactory$(collator));
                this.sections.clear();
                if (section != null) {
                    this.sections.add(section);
                }
                this.sections.addAll(arrayList);
                if (section2 != null) {
                    this.sections.add(section2);
                }
            }
        } catch (Throwable th) {
            XLog.e("gallery: section order", th);
        }
    }

    private void buildLabels(CCView cCView) {
        float pt = cCView.pt();
        Style.text(this.labelPaint, 11.0f * pt, 11.0f, 400, -1);
        float fontSpacing = this.labelPaint.getFontSpacing();
        float f = fontSpacing > 0.0f ? (11.0f * pt) / fontSpacing : 1.0f;
        this.labelCap = (-this.labelPaint.ascent()) - (3.905f * pt);
        Iterator<Section> it = this.sections.iterator();
        while (it.hasNext()) {
            for (Item item : it.next().items) {
                try {
                    item.label = StaticLayout.Builder.obtain(item.title, 0, item.title.length(), this.labelPaint, Math.max(1, Math.round((item.w == 1 ? LABEL_WIDTH_1 : ((item.w - 1) * COL_PITCH) + CELL) * pt))).setAlignment(Layout.Alignment.ALIGN_CENTER).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setIncludePad(false).setLineSpacing(0.0f, f).setHyphenationFrequency(1).build();
                } catch (Throwable th) {
                    item.label = null;
                }
            }
        }
    }

    TextPaint labelPaint() {
        return this.labelPaint;
    }

    void layout(CCView cCView, String str, String str2) {
        int i;
        float f;
        float pt = cCView.pt();
        String norm = str != null ? norm(str.trim()) : "";
        boolean z = (norm.isEmpty() && str2 == null) ? false : true;
        float sx = cCView.sx(GRID_LEFT);
        this.nothing = true;
        boolean z2 = true;
        float f2 = 0.0f;
        for (Section section : this.sections) {
            section.shown = false;
            boolean isEmpty = section.title.isEmpty();
            if (isEmpty && z) {
                Iterator<Item> it = section.items.iterator();
                while (it.hasNext()) {
                    it.next().shown = false;
                }
            } else if (str2 != null && !str2.equals(section.title)) {
                Iterator<Item> it2 = section.items.iterator();
                while (it2.hasNext()) {
                    it2.next().shown = false;
                }
            } else {
                int i2 = 0;
                Iterator<Item> it3 = section.items.iterator();
                while (true) {
                    i = i2;
                    if (!it3.hasNext()) {
                        break;
                    }
                    Item next = it3.next();
                    next.shown = norm.isEmpty() || next.key.contains(norm);
                    i2 = next.shown ? i + 1 : i;
                }
                if (i != 0) {
                    section.shown = true;
                    this.nothing = false;
                    if (z2) {
                        section.hairline = false;
                        if (isEmpty) {
                            f = FIRST_TOP * pt;
                            section.headerY = 0.0f;
                        } else {
                            section.headerY = FIRST_HEADER * pt;
                            f = section.headerY + (36.0f * pt);
                        }
                    } else {
                        section.hairline = true;
                        section.hairY = (HAIR_AFTER_ROWS * pt) + f2;
                        section.headerY = section.hairY + (HEADER_AFTER_HAIR * pt);
                        f = section.hairY + (ROWS_AFTER_HAIR * pt);
                    }
                    float f3 = f;
                    section.top = f3;
                    f2 = (pack(section, sx, f3, pt) * PITCH * pt) + f3;
                    section.bottom = f2;
                    z2 = false;
                }
            }
        }
        this.nothingY = (FIRST_TOP * pt) + (40.0f * pt);
        this.height = this.nothing ? this.nothingY + (40.0f * pt) : (BOTTOM * pt) + f2;
    }

    private int pack(Section section, float f, float f2, float f3) {
        Arrays.fill(this.grid, false);
        float f4 = PITCH * f3;
        float f5 = COL_PITCH * f3;
        float f6 = CELL * f3;
        int i = 0;
        for (Item item : section.items) {
            if (item.shown) {
                int i2 = -1;
                for (int i3 = 0; item.h + i3 <= MAX_ROWS && i2 < 0; i3++) {
                    int i4 = 0;
                    while (true) {
                        if (item.w + i4 > 4) {
                            break;
                        }
                        if (!free(i4, i3, item.w, item.h)) {
                            i4++;
                        } else {
                            i2 = (i3 * 4) + i4;
                            break;
                        }
                    }
                }
                if (i2 < 0) {
                    item.shown = false;
                } else {
                    int i5 = i2 % 4;
                    int i6 = i2 / 4;
                    for (int i7 = i6; i7 < item.h + i6; i7++) {
                        for (int i8 = i5; i8 < item.w + i5; i8++) {
                            this.grid[(i7 * 4) + i8] = true;
                        }
                    }
                    i = Math.max(i, item.h + i6);
                    float f7 = (i5 * f5) + f;
                    float f8 = (i6 * f4) + f2;
                    item.r.set(f7, f8, ((item.w - 1) * f5) + f7 + f6, ((item.h - 1) * f4) + f8 + f6);
                    item.labelTop = (item.r.bottom + (LABEL_FIRST * f3)) - this.labelCap;
                    float width = item.label != null ? item.label.getWidth() : item.r.width();
                    float height = item.label != null ? item.label.getHeight() : 11.0f * f3;
                    float centerX = item.r.centerX();
                    item.hit.set(Math.min(item.r.left, centerX - (width / 2.0f)), item.r.top, Math.max(item.r.right, (width / 2.0f) + centerX), Math.max(item.r.bottom, item.labelTop + height));
                }
            }
        }
        return i;
    }

    private boolean free(int i, int i2, int i3, int i4) {
        for (int i5 = i2; i5 < i2 + i4; i5++) {
            if (i5 >= MAX_ROWS) {
                return false;
            }
            for (int i6 = i; i6 < i + i3; i6++) {
                if (this.grid[(i5 * 4) + i6]) {
                    return false;
                }
            }
        }
        return true;
    }

    static String norm(String str) {
        return str == null ? "" : str.toLowerCase(Locale.getDefault()).replace((char) 1105, (char) 1077);
    }

    List<String> sectionTitles() {
        ArrayList arrayList = new ArrayList();
        for (Section section : this.sections) {
            if (!section.title.isEmpty()) {
                arrayList.add(section.title);
            }
        }
        return arrayList;
    }
}
