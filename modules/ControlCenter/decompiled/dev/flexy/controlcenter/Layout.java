package dev.flexy.controlcenter;

import android.content.Context;
import android.content.SharedPreferences;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class Layout {
    static final int COLS = 4;
    static final String KEY = "layout";
    static final int L_COLS = 8;
    static final int L_ROWS = 4;
    private static final int MAX_PAGES = 24;
    private static final int MAX_PER_PAGE = 32;
    private static final String PREFS = "controlcenter_layout";
    static final int ROWS = 8;
    static final int VERSION = 2;
    final List<List<Placement>> pages = new ArrayList();

    Layout() {
    }

    static final class Placement {
        int col;
        int h;
        String id;
        int row;
        int w;

        Placement(String str, int i, int i2, int i3, int i4) {
            this.id = str;
            this.col = i;
            this.row = i2;
            this.w = i3;
            this.h = i4;
        }

        Placement copy() {
            return new Placement(this.id, this.col, this.row, this.w, this.h);
        }

        boolean covers(int i, int i2) {
            return i >= this.col && i < this.col + this.w && i2 >= this.row && i2 < this.row + this.h;
        }

        public String toString() {
            return this.id + "(" + this.col + "," + this.row + " " + this.w + "x" + this.h + ")";
        }
    }

    static Layout defaults() {
        Layout layout = new Layout();
        ArrayList arrayList = new ArrayList();
        arrayList.add(new Placement("connectivity", 0, 0, VERSION, VERSION));
        arrayList.add(new Placement("nowplaying", VERSION, 0, VERSION, VERSION));
        arrayList.add(new Placement("rotation", 0, VERSION, 1, 1));
        arrayList.add(new Placement("silent", 1, VERSION, 1, 1));
        arrayList.add(new Placement("brightness", VERSION, VERSION, 1, VERSION));
        arrayList.add(new Placement("volume", 3, VERSION, 1, VERSION));
        arrayList.add(new Placement("focus", 0, 3, VERSION, 1));
        arrayList.add(new Placement("flashlight", 0, 4, 1, 1));
        arrayList.add(new Placement("timer", 1, 4, 1, 1));
        arrayList.add(new Placement("calculator", VERSION, 4, 1, 1));
        arrayList.add(new Placement("camera", 3, 4, 1, 1));
        arrayList.add(new Placement("mirroring", 0, 5, 1, 1));
        arrayList.add(new Placement("scanner", 1, 5, 1, 1));
        layout.pages.add(arrayList);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(new Placement("nowplaying", 0, 0, 4, 8));
        layout.pages.add(arrayList2);
        ArrayList arrayList3 = new ArrayList();
        arrayList3.add(new Placement("connectivity", 0, 0, 4, 8));
        layout.pages.add(arrayList3);
        return layout;
    }

    int pageCount() {
        return this.pages.size();
    }

    List<Placement> page(int i) {
        return (i < 0 || i >= this.pages.size()) ? new ArrayList() : this.pages.get(i);
    }

    boolean fits(int i, int i2, int i3, int i4, int i5, Placement placement) {
        if (i2 < 0 || i3 < 0 || i4 < 1 || i5 < 1 || i2 + i4 > 4 || i3 + i5 > 8) {
            return false;
        }
        for (Placement placement2 : page(i)) {
            if (placement2 != placement && i2 < placement2.col + placement2.w && placement2.col < i2 + i4 && i3 < placement2.row + placement2.h && placement2.row < i3 + i5) {
                return false;
            }
        }
        return true;
    }

    int[] firstFree(int i, int i2, int i3) {
        for (int i4 = 0; i4 + i3 <= 8; i4++) {
            for (int i5 = 0; i5 + i2 <= 4; i5++) {
                if (fits(i, i5, i4, i2, i3, null)) {
                    return new int[]{i5, i4};
                }
            }
        }
        return null;
    }

    Placement at(int i, int i2, int i3) {
        for (Placement placement : page(i)) {
            if (placement.covers(i2, i3)) {
                return placement;
            }
        }
        return null;
    }

    int addPage() {
        this.pages.add(new ArrayList());
        return this.pages.size() - 1;
    }

    void removePage(int i) {
        if (i < 0 || i >= this.pages.size() || this.pages.size() <= 1) {
            return;
        }
        this.pages.remove(i);
    }

    void dropEmptyPages() {
        for (int size = this.pages.size() - 1; size >= 0 && this.pages.size() > 1; size--) {
            if (this.pages.get(size).isEmpty()) {
                this.pages.remove(size);
            }
        }
    }

    Layout copy() {
        Layout layout = new Layout();
        for (List<Placement> list : this.pages) {
            ArrayList arrayList = new ArrayList();
            Iterator<Placement> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().copy());
            }
            layout.pages.add(arrayList);
        }
        return layout;
    }

    static final class Spot {
        int col;
        boolean full;
        boolean hidden;
        int row;
        int w = 1;
        int h = 1;

        Spot() {
        }

        Spot set(int i, int i2, int i3, int i4) {
            this.col = i;
            this.row = i2;
            this.w = i3;
            this.h = i4;
            return this;
        }

        public String toString() {
            return "(" + this.col + "," + this.row + " " + this.w + "x" + this.h + (this.full ? " full" : "") + (this.hidden ? " hidden" : "") + ")";
        }
    }

    static boolean tall(Placement placement) {
        return placement.h >= 5;
    }

    static boolean straddles(Placement placement) {
        return placement.h <= 4 && placement.row < 4 && placement.row + placement.h > 4;
    }

    static Spot[] landscape(List<Placement> list) {
        int size = list != null ? list.size() : 0;
        Spot[] spotArr = new Spot[size];
        for (int i = 0; i < size; i++) {
            spotArr[i] = new Spot();
        }
        if (size == 0) {
            return spotArr;
        }
        Placement placement = list.get(0);
        if (size == 1 && placement != null && tall(placement)) {
            spotArr[0].set(0, 0, 8, 4).full = true;
            return spotArr;
        }
        boolean[][] zArr = (boolean[][]) Array.newInstance((Class<?>) Boolean.TYPE, 8, 4);
        boolean[] zArr2 = new boolean[size];
        for (int i2 = 0; i2 < size; i2++) {
            Placement placement2 = list.get(i2);
            if (placement2 != null && !tall(placement2) && !straddles(placement2)) {
                int landW = landW(placement2);
                int landH = landH(placement2);
                boolean z = placement2.row + placement2.h <= 4;
                int i3 = z ? placement2.col : placement2.col + 4;
                int i4 = z ? placement2.row : placement2.row - 4;
                int i5 = z ? 0 : 4;
                if (landW == placement2.w && landH == placement2.h && i3 >= i5 && i3 + landW <= i5 + 4 && landFree(zArr, i3, i4, landW, landH)) {
                    landTake(zArr, spotArr[i2].set(i3, i4, landW, landH));
                    zArr2[i2] = true;
                }
            }
        }
        for (int i6 = 0; i6 < size; i6++) {
            Placement placement3 = list.get(i6);
            if (!zArr2[i6] && placement3 != null && tall(placement3)) {
                int landW2 = landW(placement3);
                int i7 = landCount(zArr, 0) <= landCount(zArr, 4) ? 0 : 4;
                if (landFree(zArr, i7, 0, landW2, 4)) {
                    landTake(zArr, spotArr[i6].set(i7, 0, landW2, 4));
                    zArr2[i6] = true;
                }
            }
        }
        for (int i8 = 0; i8 < size; i8++) {
            if (!zArr2[i8]) {
                Placement placement4 = list.get(i8);
                Spot spot = spotArr[i8];
                if (placement4 == null) {
                    spot.hidden = true;
                } else {
                    int landW3 = landW(placement4);
                    int landH2 = landH(placement4);
                    int i9 = Math.max(0, Math.min(placement4.row + placement4.h, 4) - Math.max(placement4.row, 0)) >= Math.max(0, (placement4.row + placement4.h) - Math.max(placement4.row, 4)) ? 0 : 4;
                    int i10 = i9 == 0 ? 4 : 0;
                    int max = Math.max(i9, Math.min((i9 + 4) - landW3, i9 == 0 ? placement4.col : placement4.col + 4));
                    int max2 = Math.max(0, Math.min(4 - landH2, i9 == 0 ? placement4.row : placement4.row - 4));
                    boolean z2 = landW3 <= 4 && landFree(zArr, max, max2, landW3, landH2);
                    if (z2) {
                        spot.set(max, max2, landW3, landH2);
                    }
                    boolean landFirst = !z2 ? landFirst(zArr, spot, i9, 4, landW3, landH2) : z2;
                    if (!landFirst) {
                        landFirst = landFirst(zArr, spot, i10, 4, landW3, landH2);
                    }
                    if (!landFirst) {
                        landFirst = landFirst(zArr, spot, 0, 8, landW3, landH2);
                    }
                    if (landFirst) {
                        landTake(zArr, spot);
                    } else {
                        spot.set(0, 0, landW3, landH2).hidden = true;
                    }
                }
            }
        }
        return spotArr;
    }

    private static int landW(Placement placement) {
        int max = Math.max(1, Math.min(8, placement.w));
        return tall(placement) ? Math.min(4, max) : max;
    }

    private static int landH(Placement placement) {
        return Math.max(1, Math.min(4, placement.h));
    }

    private static boolean landFree(boolean[][] zArr, int i, int i2, int i3, int i4) {
        if (i < 0 || i2 < 0 || i + i3 > 8 || i2 + i4 > 4) {
            return false;
        }
        for (int i5 = i; i5 < i + i3; i5++) {
            for (int i6 = i2; i6 < i2 + i4; i6++) {
                if (zArr[i5][i6]) {
                    return false;
                }
            }
        }
        return true;
    }

    private static void landTake(boolean[][] zArr, Spot spot) {
        for (int i = spot.col; i < spot.col + spot.w; i++) {
            for (int i2 = spot.row; i2 < spot.row + spot.h; i2++) {
                zArr[i][i2] = true;
            }
        }
    }

    private static int landCount(boolean[][] zArr, int i) {
        int i2 = 0;
        for (int i3 = i; i3 < i + 4; i3++) {
            for (int i4 = 0; i4 < 4; i4++) {
                if (zArr[i3][i4]) {
                    i2++;
                }
            }
        }
        return i2;
    }

    private static boolean landFirst(boolean[][] zArr, Spot spot, int i, int i2, int i3, int i4) {
        for (int i5 = 0; i5 + i4 <= 4; i5++) {
            for (int i6 = i; i6 + i3 <= i + i2; i6++) {
                if (landFree(zArr, i6, i5, i3, i4)) {
                    spot.set(i6, i5, i3, i4);
                    return true;
                }
            }
        }
        return false;
    }

    String toJson() {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("v", VERSION);
            JSONArray jSONArray = new JSONArray();
            for (List<Placement> list : this.pages) {
                JSONArray jSONArray2 = new JSONArray();
                for (Placement placement : list) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("id", placement.id);
                    jSONObject2.put("c", placement.col);
                    jSONObject2.put("r", placement.row);
                    jSONObject2.put("w", placement.w);
                    jSONObject2.put("h", placement.h);
                    jSONArray2.put(jSONObject2);
                }
                jSONArray.put(jSONArray2);
            }
            jSONObject.put("pages", jSONArray);
            return jSONObject.toString();
        } catch (Throwable th) {
            XLog.e("layout json", th);
            return null;
        }
    }

    static Layout fromJson(String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        try {
            return parse(new JSONObject(str));
        } catch (Throwable th) {
            XLog.e("layout parse", th);
            return null;
        }
    }

    private static Layout parse(JSONObject jSONObject) {
        int i;
        JSONArray optJSONArray = jSONObject.optJSONArray("pages");
        if (optJSONArray == null) {
            return null;
        }
        Layout layout = new Layout();
        int i2 = 0;
        int i3 = 0;
        while (true) {
            int i4 = i3;
            i = i2;
            if (i4 >= optJSONArray.length() || layout.pages.size() >= MAX_PAGES) {
                break;
            }
            JSONArray optJSONArray2 = optJSONArray.optJSONArray(i4);
            if (optJSONArray2 == null) {
                i2 = i;
            } else {
                ArrayList arrayList = new ArrayList();
                int i5 = 0;
                while (true) {
                    int i6 = i5;
                    if (i6 >= optJSONArray2.length() || arrayList.size() >= MAX_PER_PAGE) {
                        break;
                    }
                    try {
                        JSONObject jSONObject2 = optJSONArray2.getJSONObject(i6);
                        String string = jSONObject2.getString("id");
                        Placement placement = new Placement(string, jSONObject2.getInt("c"), jSONObject2.getInt("r"), jSONObject2.getInt("w"), jSONObject2.getInt("h"));
                        if (!string.isEmpty() && placement.w >= 1 && placement.h >= 1 && placement.col >= 0 && placement.row >= 0 && placement.col + placement.w <= 4 && placement.row + placement.h <= 8) {
                            arrayList.add(placement);
                        }
                    } catch (Throwable th) {
                    }
                    i5 = i6 + 1;
                }
                i2 = i + arrayList.size();
                layout.pages.add(arrayList);
            }
            i3 = i4 + 1;
        }
        if (layout.pages.isEmpty() || i == 0) {
            return null;
        }
        return layout;
    }

    private static SharedPreferences prefs(Context context) {
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        return context.createDeviceProtectedStorageContext().getSharedPreferences(PREFS, 0);
    }

    static Layout load(Context context) {
        String string;
        try {
            string = prefs(context).getString(KEY, null);
        } catch (Throwable th) {
            XLog.e("layout load", th);
        }
        if (string == null || string.isEmpty()) {
            return defaults();
        }
        try {
            JSONObject jSONObject = new JSONObject(string);
            int optInt = jSONObject.optInt("v", 0);
            if (optInt < VERSION) {
                XLog.i("layout: saved by an older version (v" + optInt + "), 1.0's default instead");
                Layout defaults = defaults();
                defaults.save(context);
                return defaults;
            }
            Layout parse = parse(jSONObject);
            if (parse == null) {
                XLog.i("layout: the saved one holds no control, the default instead");
                return defaults();
            }
            return parse;
        } catch (Throwable th2) {
            XLog.e("layout parse", th2);
            return defaults();
        }
    }

    void save(Context context) {
        String json = toJson();
        if (json != null) {
            try {
                prefs(context).edit().putString(KEY, json).apply();
            } catch (Throwable th) {
                XLog.e("layout save", th);
            }
        }
    }

    static Layout reset(Context context) {
        Layout defaults = defaults();
        defaults.save(context);
        return defaults;
    }
}
