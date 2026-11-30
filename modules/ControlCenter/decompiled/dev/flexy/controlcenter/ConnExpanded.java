package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import dev.flexy.controlcenter.Glass;

/* loaded from: classes.dex */
final class ConnExpanded extends Panel {
    static final float CHEVRON_GAP = 7.7f;
    static final float CHEVRON_UP = 5.0f;
    static final float CLOSE_FADE = 0.55f;
    static final float DISC = 40.0f;
    private static final float GAP = 14.99f;
    static final float H = 652.37f;
    static final float LABEL_BACK_AT = 0.27f;
    static final float LABEL_BACK_FOR = 0.23f;
    static final float MENU_ZONE = 96.0f;
    static final float OPEN_DAMPING = 0.95f;
    static final float OPEN_RESPONSE = 0.23f;
    static final float PILL_STATE_DOWN = 13.0f;
    static final float PILL_TEXT_X = 63.8f;
    static final float PILL_TITLE_UP = 4.0f;
    static final float PLATTER_FADE = 0.85f;
    static final float REST_BACK = 0.3f;
    static final float RISE = 28.0f;
    static final float SOURCE_BACK = 0.12f;
    static final float STATE = 13.0f;
    static final float TEXT_RIGHT = 12.0f;
    static final float TILE_DISC = 35.0f;
    static final float TILE_R = 28.0f;
    static final float TILE_STATE_UP = 22.0f;
    static final float TILE_TEXT_X = 19.4f;
    static final float TILE_TITLE_UP = 39.4f;
    static final float TITLE = 14.0f;
    static final float TITLE_MIN = 12.5f;
    private static final float U = 68.43f;
    static final float UNAVAILABLE = 0.55f;
    static final float W = 318.69f;
    static final float WOBBLE_DAMPING = 0.56f;
    static final float WOBBLE_KICK = 0.343f;
    static final float WOBBLE_RESPONSE = 0.39f;
    private final RectF area;
    private boolean armed;
    private CCView cc;
    private Item down;
    private boolean downMenu;
    private float downX;
    private float downY;
    private boolean fromRest;
    private Panel handover;
    private final Item[] items;
    private float k;
    private float lastX;
    private float lastY;
    private boolean longDone;
    private final Runnable longPress;
    private float lpX;
    private float lpY;
    private final RectF menuFrom;
    private Item menuItem;
    private ConnMenu menuOpen;
    private boolean moved;
    private boolean platter;
    private boolean platterLogged;
    private int touchSlop;
    private boolean tracking;
    static final Glass.Look TILE_LOOK = tileLook();
    private static final String[] IDS = {"airplane", "wifi", "share", "cellular", "bluetooth", "hotspot", "vpn", "nfc"};
    private static final int[][] PORTRAIT = {new int[]{0, 0, 4, 1}, new int[]{0, 1, 2, 2}, new int[]{2, 1, 2, 2}, new int[]{0, 3, 2, 2}, new int[]{2, 3, 2, 2}, new int[]{0, 5, 4, 1}, new int[]{0, 6, 4, 1}, new int[]{0, 7, 4, 1}};
    private static final int[][] LANDSCAPE = {new int[]{4, 0, 4, 1}, new int[]{0, 0, 2, 2}, new int[]{2, 0, 2, 2}, new int[]{0, 2, 2, 2}, new int[]{2, 2, 2, 2}, new int[]{4, 1, 4, 1}, new int[]{4, 2, 4, 1}, new int[]{4, 3, 4, 1}};

    private static Glass.Look tileLook() {
        Glass.Look module = Glass.Look.module();
        module.eraseExact = true;
        return module;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Item {
        boolean hidden;
        final String id;
        final boolean menu;
        final boolean tile;
        String title;
        float toR;
        final RectF to = new RectF();
        final RectF base = new RectF();
        final RectF shape = new RectF();
        final Glass.Press press = new Glass.Press();
        float stateT = -1.0f;
        float titleSize = ConnExpanded.TITLE;
        float back = -1.0f;
        float glassBack = 1.0f;
        final Glass.Spring wobble = new Glass.Spring(ConnExpanded.WOBBLE_DAMPING, Style.stiffness(ConnExpanded.WOBBLE_RESPONSE), 2.0E-4f);

        Item(String str) {
            this.id = str;
            this.tile = "wifi".equals(str) || "share".equals(str) || "cellular".equals(str) || "bluetooth".equals(str);
            this.menu = "wifi".equals(str) || "share".equals(str) || "bluetooth".equals(str);
        }
    }

    static /* synthetic */ void lambda$new$0(ConnExpanded connExpanded) {
        try {
            connExpanded.onHold();
        } catch (Throwable th) {
            XLog.e("conn expanded hold", th);
        }
    }

    private ConnExpanded() {
        super(1);
        this.items = new Item[IDS.length];
        this.area = new RectF();
        this.menuFrom = new RectF();
        this.k = 1.0f;
        this.touchSlop = 16;
        this.longPress = ConnExpanded$$Lambda$1.lambdaFactory$(this);
        this.look = TILE_LOOK;
        this.continuous = true;
        for (int i = 0; i < this.items.length; i++) {
            this.items[i] = new Item(IDS[i]);
        }
    }

    static void open(CCView cCView, Module module) {
        ConnExpanded connExpanded = new ConnExpanded();
        connExpanded.cc = cCView;
        connExpanded.from(cCView, module);
        cCView.open(connExpanded);
    }

    @Override // dev.flexy.controlcenter.Panel
    float openResponse() {
        return 0.23f;
    }

    @Override // dev.flexy.controlcenter.Panel
    float openDamping() {
        return OPEN_DAMPING;
    }

    @Override // dev.flexy.controlcenter.Panel
    float restGone() {
        float f = this.morph.value;
        return this.closing ? Style.clamp01((f - REST_BACK) / 0.7f) : Style.clamp01(f / PLATTER_FADE);
    }

    @Override // dev.flexy.controlcenter.Panel
    float sourceReturn() {
        return SOURCE_BACK;
    }

    @Override // dev.flexy.controlcenter.Panel
    void layout(CCView cCView) {
        float gridLeft;
        float max;
        this.cc = cCView;
        try {
            this.touchSlop = ViewConfiguration.get(cCView.getContext()).getScaledTouchSlop();
        } catch (Throwable th) {
        }
        float pt = cCView.pt();
        boolean landscape = cCView.landscape();
        if (landscape) {
            float gridScale = cCView.gridScale();
            if (gridScale <= 0.0f || gridScale > 1.0f) {
                gridScale = 1.0f;
            }
            this.k = gridScale;
            gridLeft = cCView.gridLeft();
            max = cCView.gridRestTop();
        } else {
            this.k = 1.0f;
            gridLeft = cCView.gridLeft();
            RectF contentArea = cCView.contentArea(this.area);
            max = Math.max(contentArea.top, cCView.gridRestTop() - (28.0f * pt));
            float f = H * pt;
            if (max + f > contentArea.bottom) {
                float min = Math.min(1.0f, contentArea.height() / f);
                if (min <= 0.0f) {
                    min = 1.0f;
                }
                this.k = min;
                max = Math.max(contentArea.top, contentArea.bottom - (this.k * f));
                gridLeft = cCView.sx((cCView.screenWidth() / pt) / 2.0f) - (((W * pt) * this.k) / 2.0f);
            }
        }
        float f2 = pt * this.k;
        float f3 = U * f2;
        float f4 = GAP * f2;
        this.to.set(gridLeft, max, ((r5 - 1) * f4) + ((landscape ? 8 : 4) * f3) + gridLeft, ((r4 - 1) * f4) + ((landscape ? 4 : 8) * f3) + max);
        this.toRadius = 28.0f * f2;
        int[][] iArr = landscape ? LANDSCAPE : PORTRAIT;
        for (int i = 0; i < this.items.length; i++) {
            Item item = this.items[i];
            int[] iArr2 = iArr[i];
            float f5 = (iArr2[0] * (f3 + f4)) + gridLeft;
            float f6 = (iArr2[1] * (f3 + f4)) + max;
            item.to.set(f5, f6, (iArr2[2] * f3) + f5 + ((iArr2[2] - 1) * f4), ((iArr2[3] - 1) * f4) + (iArr2[3] * f3) + f6);
            item.toR = item.tile ? 28.0f * f2 : item.to.height() / 2.0f;
            item.title = null;
            item.shape.set(item.to);
        }
        Module module = this.source;
        this.platter = (!(module instanceof ConnectivityModule) || ((ConnectivityModule) module).list() || module.offGrid || module.bounds.isEmpty() || this.from.isEmpty() || this.from.width() <= 2.0f) ? false : true;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onOrientationChanged(CCView cCView) {
        this.cc = cCView;
        cancelHold();
        this.handover = null;
        this.armed = false;
        this.tracking = false;
        release();
    }

    private float slide(float f) {
        float f2 = 28.0f * f;
        if (this.platter) {
            float f3 = this.from.top - this.to.top;
            float f4 = 56.0f * f;
            return Math.abs(f3) >= 8.0f * f ? Math.max(-f4, Math.min(f4, f3)) : f2;
        }
        return f2;
    }

    @Override // dev.flexy.controlcenter.Panel
    boolean step(CCView cCView, float f) {
        this.cc = cCView;
        if (this.closing && !this.fromRest) {
            this.fromRest = true;
            Module module = this.source;
            if (this.platter && module != null && !module.offGrid && !module.bounds.isEmpty()) {
                this.from.set(module.bounds);
                this.from.offset(0.0f, cCView.pageOffset(module.page));
                this.fromRadius = module.radius(cCView, this.from);
            }
        }
        boolean step = super.step(cCView, f);
        float max = Math.max(0.0f, Math.min(f, 0.1f));
        long nanoTime = System.nanoTime();
        ConnMenu connMenu = this.menuOpen;
        Item item = this.menuItem;
        if (connMenu != null && item != null) {
            if (connMenu.closing) {
                if (item.back < 0.0f) {
                    item.back = 0.0f;
                }
                item.glassBack = 1.0f - Style.clamp01(Style.clamp01(connMenu.progress()) * 3.0f);
            } else {
                item.back = -1.0f;
                item.glassBack = 0.0f;
            }
        }
        Item[] itemArr = this.items;
        int length = itemArr.length;
        int i = 0;
        boolean z = step;
        while (i < length) {
            Item item2 = itemArr[i];
            boolean step2 = item2.press.step(nanoTime) | z | item2.wobble.step(max);
            if (item2.back >= 0.0f) {
                item2.back += max;
                if (item2.back < 0.5f) {
                    step2 = true;
                } else if (!item2.hidden) {
                    item2.back = -1.0f;
                }
            }
            float f2 = ConnectivityModule.on(item2.id) ? 1.0f : 0.0f;
            if (item2.stateT < 0.0f) {
                item2.stateT = f2;
            } else if (item2.stateT != f2) {
                float f3 = f / 0.18f;
                item2.stateT = item2.stateT < f2 ? Math.min(f2, f3 + item2.stateT) : Math.max(f2, item2.stateT - f3);
                step2 = true;
            }
            i++;
            z = step2;
        }
        return z;
    }

    @Override // dev.flexy.controlcenter.Panel
    void draw(Canvas canvas, CCView cCView, float f) {
        float clamp01;
        float clamp012;
        float f2;
        this.cc = cCView;
        float f3 = this.morph.value;
        float clamp013 = Style.clamp01(f3);
        if (!this.closing) {
            float clamp014 = 1.0f - Style.clamp01(f3 / PLATTER_FADE);
            clamp012 = clamp014;
            clamp01 = clamp014;
            f2 = clamp013;
        } else {
            float clamp015 = Style.clamp01((f3 - 0.55f) / 0.45f);
            clamp01 = Style.clamp01(f3 / SOURCE_BACK);
            clamp012 = Style.clamp01((1.0f - f3) / 0.5f) * clamp01;
            f2 = clamp015;
        }
        if (this.platter) {
            cCView.glass(canvas, this.look, this.rect, Math.min(this.radius, Math.min(this.rect.width(), this.rect.height()) / 2.0f), this.continuous, f * clamp01, null);
            drawPlatter(canvas, cCView, f * clamp012);
        }
        float slide = (1.0f - f3) * slide(cCView.pt() * this.k);
        float f4 = f * f2;
        for (Item item : this.items) {
            drawItem(canvas, cCView, item, slide, f4);
        }
    }

    private void drawPlatter(Canvas canvas, CCView cCView, float f) {
        Module module = this.source;
        if (f > 0.002f && (module instanceof ConnectivityModule)) {
            int save = canvas.save();
            try {
                canvas.translate(this.rect.left - module.bounds.left, this.rect.top - module.bounds.top);
                module.drawContent(canvas, cCView, f);
            } catch (Throwable th) {
                if (!this.platterLogged) {
                    this.platterLogged = true;
                    XLog.e("conn expanded platter", th);
                }
            } finally {
                canvas.restoreToCount(save);
            }
        }
    }

    @Override // dev.flexy.controlcenter.Panel
    void drawContent(Canvas canvas, CCView cCView, float f) {
    }

    private void drawItem(Canvas canvas, CCView cCView, Item item, float f, float f2) {
        if (!item.hidden || item.back >= 0.0f) {
            float pt = cCView.pt();
            float f3 = pt * this.k;
            item.base.set(item.to);
            item.base.offset(0.0f, f);
            item.press.apply(item.base, item.shape, pt, null);
            RectF rectF = item.shape;
            float f4 = item.wobble.value;
            if (f4 != 0.0f) {
                float width = (rectF.width() * (1.0f + f4)) / 2.0f;
                float height = ((f4 + 1.0f) * rectF.height()) / 2.0f;
                float centerX = rectF.centerX();
                float centerY = rectF.centerY();
                rectF.set(centerX - width, centerY - height, width + centerX, height + centerY);
            }
            float height2 = rectF.height() / Math.max(1.0f, item.base.height());
            float min = Math.min(rectF.width(), rectF.height()) / 2.0f;
            float f5 = f2 * (item.hidden ? item.glassBack : 1.0f);
            Glass.Look look = TILE_LOOK;
            if (item.tile) {
                min = Math.min(item.toR * height2, min);
            }
            cCView.glass(canvas, look, rectF, min, item.tile, f5, item.press);
            String str = item.id;
            float f6 = ConnectivityModule.available(str) ? 1.0f : 0.55f;
            float max = Math.max(0.0f, item.stateT);
            float height3 = item.tile ? rectF.left + (TILE_DISC * f3 * height2) : rectF.left + (rectF.height() / 2.0f);
            float centerY2 = item.tile ? rectF.top + (TILE_DISC * f3 * height2) : rectF.centerY();
            float f7 = DISC * f3 * height2;
            float f8 = f2 * f6;
            if (f8 > 0.002f) {
                cCView.fillCircle(canvas, height3, centerY2, f7 / 2.0f, Style.alpha(Style.mix(687865855, ConnectivityModule.onColor(str), max), f8));
                ConnPageModule.drawGlyph(canvas, cCView, str, height3, centerY2, this.k * height2, max, f8);
            }
            float f9 = f2 * f6;
            if (item.back >= 0.0f) {
                f9 *= Style.clamp01((item.back - LABEL_BACK_AT) / 0.23f);
            }
            if (f9 > 0.002f) {
                int save = canvas.save();
                try {
                    canvas.clipRect(rectF);
                    drawLabels(canvas, cCView, item, rectF, f3, f9);
                } finally {
                    canvas.restoreToCount(save);
                }
            }
        }
    }

    private void drawLabels(Canvas canvas, CCView cCView, Item item, RectF rectF, float f, float f2) {
        fitTitle(item, cCView);
        float f3 = item.tile ? TILE_TEXT_X : PILL_TEXT_X;
        float f4 = rectF.left + (f3 * f);
        float centerY = item.tile ? rectF.bottom - (TILE_TITLE_UP * f) : rectF.centerY() - (PILL_TITLE_UP * f);
        float centerY2 = item.tile ? rectF.bottom - (TILE_STATE_UP * f) : rectF.centerY() + (13.0f * f);
        float width = item.to.width() - ((f3 + TEXT_RIGHT) * f);
        int alpha = Style.alpha(-1, f2);
        int alpha2 = Style.alpha(-1711276033, f2);
        cCView.drawText(canvas, item.title, f4, centerY, item.titleSize * this.k, 600, alpha, width, true);
        if (item.menu) {
            width -= 14.7f * f;
        }
        float drawText = cCView.drawText(canvas, ConnectivityModule.status(item.id), f4, centerY2, 13.0f * this.k, 400, alpha2, width, true);
        if (item.menu) {
            Glyphs.chevronUpDown(canvas, drawText + f4 + (11.2f * f), centerY2 - (CHEVRON_UP * f), f, alpha2);
        }
    }

    private void fitTitle(Item item, CCView cCView) {
        if (item.title == null) {
            String title = ConnectivityModule.title(item.id);
            if (title == null) {
                title = "";
            }
            item.title = title;
            float width = (item.to.width() / Math.max(0.01f, this.k)) - (((item.tile ? TILE_TEXT_X : PILL_TEXT_X) + TEXT_RIGHT) * cCView.pt());
            float f = TITLE;
            while (f > TITLE_MIN && cCView.text(f, 600, -1).measureText(item.title) > width) {
                f -= 0.5f;
            }
            item.titleSize = f;
        }
    }

    private Item itemAt(float f, float f2) {
        for (Item item : this.items) {
            if (!item.hidden && item.shape.contains(f, f2)) {
                return item;
            }
        }
        return null;
    }

    private boolean inMenuZone(Item item, float f) {
        return item.menu && this.cc != null && f >= item.shape.top + ((MENU_ZONE * this.cc.pt()) * this.k);
    }

    @Override // dev.flexy.controlcenter.Panel
    void onTouch(CCView cCView, MotionEvent motionEvent, float f, float f2) {
        this.cc = cCView;
        switch (motionEvent.getActionMasked()) {
            case 0:
                cancelHold();
                this.handover = null;
                this.armed = false;
                this.tracking = true;
                this.moved = false;
                this.longDone = false;
                this.downX = f;
                this.downY = f2;
                this.lastX = f;
                this.lastY = f2;
                this.down = this.closing ? null : itemAt(f, f2);
                this.downMenu = this.down != null && inMenuZone(this.down, f2);
                if (this.down != null) {
                    this.down.press.down(f, f2);
                    cCView.postDelayed(this.longPress, 350L);
                }
                cCView.invalidate();
                break;
            case 1:
                cancelHold();
                if (this.handover != null) {
                    if (this.armed && !this.handover.closing) {
                        this.handover.onTouch(cCView, motionEvent, f, f2);
                    }
                    this.handover = null;
                    this.armed = false;
                } else if (this.tracking && this.down != null && !this.moved && !this.longDone && !this.closing && itemAt(f, f2) == this.down) {
                    Item item = this.down;
                    boolean z = this.downMenu;
                    release();
                    if (z) {
                        openMenu(item);
                    } else {
                        tap(item);
                    }
                }
                release();
                this.tracking = false;
                break;
            case 2:
                this.lastX = f;
                this.lastY = f2;
                if (this.handover != null) {
                    if (!this.armed) {
                        if (Math.hypot(f - this.lpX, f2 - this.lpY) > this.touchSlop) {
                            this.armed = true;
                        }
                    }
                    if (!this.handover.closing) {
                        this.handover.onTouch(cCView, motionEvent, f, f2);
                        break;
                    }
                } else if (this.tracking) {
                    if (!this.moved && Math.hypot(f - this.downX, f2 - this.downY) > this.touchSlop) {
                        this.moved = true;
                        cancelHold();
                        release();
                        break;
                    } else if (!this.moved && this.down != null) {
                        this.down.press.move(f, f2);
                        cCView.invalidate();
                        break;
                    }
                }
                break;
            case 3:
                cancelHold();
                if (this.handover != null && this.armed && !this.handover.closing) {
                    this.handover.onTouch(cCView, motionEvent, f, f2);
                }
                this.handover = null;
                this.armed = false;
                release();
                this.tracking = false;
                break;
        }
    }

    private void cancelHold() {
        if (this.cc != null) {
            this.cc.removeCallbacks(this.longPress);
        }
    }

    private void release() {
        if (this.down != null) {
            this.down.press.up();
        }
        this.down = null;
        this.downMenu = false;
        if (this.cc != null) {
            this.cc.invalidate();
        }
    }

    private void tap(Item item) {
        String str;
        str = item.id;
        switch (str) {
            case "airplane":
                Launch.secured(ConnExpanded$$Lambda$2.lambdaFactory$(Controls.now.airplane ? false : true));
                break;
            case "wifi":
                Launch.secured(ConnExpanded$$Lambda$3.lambdaFactory$(Controls.now.wifi ? false : true));
                break;
            case "bluetooth":
                Launch.secured(ConnExpanded$$Lambda$4.lambdaFactory$(Controls.now.bluetooth ? false : true));
                break;
            case "cellular":
                if (ConnectivityModule.available(str)) {
                    Launch.secured(ConnExpanded$$Lambda$5.lambdaFactory$(Controls.now.data ? false : true));
                    break;
                }
                break;
            case "share":
                ConnState.toggleQuickShare();
                break;
            case "hotspot":
                ConnState.toggleHotspot();
                break;
            case "vpn":
                ConnState.toggleVpn();
                break;
            case "nfc":
                ConnState.toggleNfc();
                break;
        }
        ControlCenter.refreshAll();
    }

    private void onHold() {
        if (this.down != null && !this.moved && !this.closing && this.cc != null) {
            this.longDone = true;
            Item item = this.down;
            release();
            this.cc.haptic(0);
            Panel panel = this.cc.topPanel();
            openMenu(item);
            Panel panel2 = this.cc.topPanel();
            if (panel2 != null && panel2 != panel && panel2 != this) {
                this.handover = panel2;
                this.armed = false;
                this.lpX = this.lastX;
                this.lpY = this.lastY;
            }
        }
    }

    private void openMenu(Item item) {
        ConnMenu forPart = ConnMenus.forPart(item.id);
        if (forPart != null && this.cc != null) {
            this.menuFrom.set(item.shape.isEmpty() ? item.to : item.shape);
            float min = Math.min(this.menuFrom.width(), this.menuFrom.height()) / 2.0f;
            if (item.tile) {
                min = Math.min(28.0f * this.cc.pt() * this.k, min);
            }
            unhide();
            forPart.onGone(ConnExpanded$$Lambda$6.lambdaFactory$(this, forPart, item));
            this.menuOpen = forPart;
            this.menuItem = item;
            item.hidden = true;
            item.back = -1.0f;
            item.glassBack = 0.0f;
            forPart.from(this.menuFrom, min).show(this.cc);
            if (this.cc.topPanel() != forPart && this.menuOpen == forPart) {
                unhide();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void menuGone(ConnMenu connMenu, Item item) {
        if (this.menuOpen == connMenu) {
            boolean z = item.back >= 0.0f;
            item.hidden = false;
            item.glassBack = 1.0f;
            if (z) {
                item.wobble.snap(0.0f);
                item.wobble.animateTo(0.0f, WOBBLE_RESPONSE, WOBBLE_DAMPING);
                item.wobble.velocity = WOBBLE_KICK;
            } else {
                item.back = -1.0f;
            }
            this.menuOpen = null;
            this.menuItem = null;
            if (this.cc != null) {
                this.cc.invalidate();
            }
        }
    }

    private void unhide() {
        Item item = this.menuItem;
        if (item != null) {
            item.hidden = false;
            item.back = -1.0f;
            item.glassBack = 1.0f;
        }
        this.menuOpen = null;
        this.menuItem = null;
    }

    @Override // dev.flexy.controlcenter.Panel
    void onClosed(CCView cCView) {
        cancelHold();
        this.handover = null;
        this.tracking = false;
        if (this.down != null) {
            this.down.press.up();
        }
        this.down = null;
        unhide();
        for (Item item : this.items) {
            item.hidden = false;
            item.back = -1.0f;
            item.glassBack = 1.0f;
            item.wobble.snap(0.0f);
        }
    }
}
