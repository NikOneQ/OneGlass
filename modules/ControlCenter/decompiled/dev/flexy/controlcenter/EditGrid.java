package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Layout;
import dev.flexy.controlcenter.Modules;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class EditGrid {
    private EditGrid() {
    }

    static boolean arrange(List<Layout.Placement> list, Layout.Placement placement, int i, int i2, int[] iArr, int[] iArr2) {
        boolean[] zArr = new boolean[32];
        if (!mark(zArr, i, i2, placement.w, placement.h)) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        for (int i3 = 0; i3 < list.size(); i3++) {
            Layout.Placement placement2 = list.get(i3);
            iArr[i3] = placement2.col;
            iArr2[i3] = placement2.row;
            if (placement2 == placement) {
                iArr[i3] = i;
                iArr2[i3] = i2;
            } else if (placement2.col < placement.w + i && i < placement2.col + placement2.w && placement2.row < placement.h + i2 && i2 < placement2.row + placement2.h) {
                arrayList.add(Integer.valueOf(i3));
            } else {
                mark(zArr, placement2.col, placement2.row, placement2.w, placement2.h);
            }
        }
        Collections.sort(arrayList, EditGrid$$Lambda$1.lambdaFactory$(list));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            int intValue = ((Integer) it.next()).intValue();
            Layout.Placement placement3 = list.get(intValue);
            int[] nearest = nearest(zArr, placement3.w, placement3.h, placement3.col, placement3.row);
            if (nearest == null) {
                return false;
            }
            mark(zArr, nearest[0], nearest[1], placement3.w, placement3.h);
            iArr[intValue] = nearest[0];
            iArr2[intValue] = nearest[1];
        }
        return true;
    }

    static /* synthetic */ int lambda$arrange$0(List list, Integer num, Integer num2) {
        Layout.Placement placement = (Layout.Placement) list.get(num.intValue());
        Layout.Placement placement2 = (Layout.Placement) list.get(num2.intValue());
        return placement.row != placement2.row ? placement.row - placement2.row : placement.col - placement2.col;
    }

    static int[] nearestFree(List<Layout.Placement> list, Layout.Placement placement, int i, int i2, int i3, int i4) {
        boolean[] zArr = new boolean[32];
        for (Layout.Placement placement2 : list) {
            if (placement2 != placement) {
                mark(zArr, placement2.col, placement2.row, placement2.w, placement2.h);
            }
        }
        return nearest(zArr, i, i2, i3, i4);
    }

    static int[] nearest(boolean[] zArr, int i, int i2, int i3, int i4) {
        int[] iArr = null;
        float f = Float.MAX_VALUE;
        for (int i5 = 0; i5 + i2 <= 8; i5++) {
            for (int i6 = 0; i6 + i <= 4; i6++) {
                if (free(zArr, i6, i5, i, i2)) {
                    float f2 = ((i6 - i3) * (i6 - i3)) + ((i5 - i4) * (i5 - i4)) + (i5 * 0.001f) + (i6 * 1.0E-4f);
                    if (f2 < f) {
                        iArr = new int[]{i6, i5};
                        f = f2;
                    }
                }
            }
        }
        return iArr;
    }

    static boolean free(boolean[] zArr, int i, int i2, int i3, int i4) {
        if (i < 0 || i2 < 0 || i3 < 1 || i4 < 1 || i + i3 > 4 || i2 + i4 > 8) {
            return false;
        }
        for (int i5 = i2; i5 < i2 + i4; i5++) {
            for (int i6 = i; i6 < i + i3; i6++) {
                if (zArr[(i5 * 4) + i6]) {
                    return false;
                }
            }
        }
        return true;
    }

    static boolean mark(boolean[] zArr, int i, int i2, int i3, int i4) {
        boolean z = true;
        for (int i5 = i2; i5 < i2 + i4; i5++) {
            for (int i6 = i; i6 < i + i3; i6++) {
                if (i5 < 0 || i6 < 0 || i5 >= 8 || i6 >= 4) {
                    z = false;
                } else {
                    zArr[(i5 * 4) + i6] = true;
                }
            }
        }
        return z;
    }

    static boolean repair(Layout layout) {
        int i = 0;
        boolean z = false;
        while (i < layout.pageCount()) {
            List<Layout.Placement> list = layout.pages.get(i);
            boolean[] zArr = new boolean[32];
            int i2 = 0;
            boolean z2 = z;
            while (i2 < list.size()) {
                Layout.Placement placement = list.get(i2);
                Modules.Info info = placement.id != null ? Modules.info(placement.id) : null;
                if (info != null && info.sizes != null && info.sizes.length > 0 && !info.allows(placement.w, placement.h)) {
                    int defaultW = info.defaultW();
                    int defaultH = info.defaultH();
                    if (placement.col + defaultW <= 4 && placement.row + defaultH <= 8) {
                        placement.w = defaultW;
                        placement.h = defaultH;
                        z2 = true;
                    }
                }
                if (!free(zArr, placement.col, placement.row, placement.w, placement.h)) {
                    int[] first = first(zArr, placement.w, placement.h);
                    if (first == null) {
                        list.remove(i2);
                        i2--;
                        z2 = true;
                        i2++;
                    } else {
                        placement.col = first[0];
                        placement.row = first[1];
                        z2 = true;
                    }
                }
                mark(zArr, placement.col, placement.row, placement.w, placement.h);
                i2++;
            }
            i++;
            z = z2;
        }
        boolean z3 = z;
        for (int pageCount = layout.pageCount() - 1; pageCount >= 0 && layout.pageCount() > 1; pageCount--) {
            if (layout.page(pageCount).isEmpty()) {
                layout.removePage(pageCount);
                z3 = true;
            }
        }
        return z3;
    }

    static int[] first(boolean[] zArr, int i, int i2) {
        for (int i3 = 0; i3 + i2 <= 8; i3++) {
            for (int i4 = 0; i4 + i <= 4; i4++) {
                if (free(zArr, i4, i3, i, i2)) {
                    return new int[]{i4, i3};
                }
            }
        }
        return null;
    }

    static int count(Layout layout) {
        int i = 0;
        Iterator<List<Layout.Placement>> it = layout.pages.iterator();
        while (true) {
            int i2 = i;
            if (!it.hasNext()) {
                return i2;
            }
            i = it.next().size() + i2;
        }
    }
}
