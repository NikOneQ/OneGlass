package dev.flexy.controlcenter;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.Choreographer;
import android.view.Display;
import android.view.DisplayCutout;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.WindowInsets;
import dev.flexy.controlcenter.Backdrop;
import dev.flexy.controlcenter.Controls;
import dev.flexy.controlcenter.Glass;
import dev.flexy.controlcenter.Layout;
import dev.flexy.controlcenter.Module;
import dev.flexy.controlcenter.Modules;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class CCView extends View implements Controls.Listener, Backdrop.EdgeListener {
    private static final float BAND_SPREAD = 0.35f;
    static final float BLUR_END = 0.3f;
    static final float CATCH_TAU = 0.025f;
    static final float CHROME_D = 28.3f;
    static final float CHROME_FADE_FROM = 0.3f;
    static final float CHROME_FADE_TAU = 0.012f;
    private static final int CHROME_NODE = 8;
    static final float CHROME_Y = 36.49f;
    static final float COL_ACT_DAMPING = 0.6f;
    static final float COL_ACT_RESPONSE = 0.68f;
    static final float COL_DIM = 0.275f;
    static final float COL_DIM_IN = 0.43f;
    static final float COL_DIM_OUT = 0.4f;
    static final float COL_DRIFT = 0.07f;
    static final float COL_DRIFT_MAX = 4.0f;
    static final float COL_FIRST_DAMPING = 0.87f;
    static final float COL_FIRST_RESPONSE = 0.32f;
    static final float COL_FOLLOW = 0.0f;
    static final float COL_FOLLOW_MAX = 4.0f;
    static final float COL_GROW_DAMPING = 0.52f;
    static final float COL_GROW_RESPONSE = 0.27f;
    static final float COL_HIDE_RESPONSE = 0.17f;
    static final float COL_IN_DAMPING = 0.53f;
    static final float COL_IN_RESPONSE = 0.45f;
    static final float COL_IN_SCALE = 0.72f;
    static final float COL_LEAVE = 0.04f;
    static final float COL_LIT_RESPONSE = 0.07f;
    static final float COL_MAG = 1.35f;
    static final float COL_MAG_DAMPING = 0.7f;
    static final float COL_MAG_DX = 31.5f;
    static final float COL_MAG_K = 1.86f;
    static final float COL_NB_K = 0.36f;
    static final float COL_NB_MAG = 0.68f;
    static final long COL_OV_DELAY_MS = 135;
    static final float COL_OV_SCALE = 0.81f;
    static final float COL_PAGE_RELEASE = 0.54f;
    static final float COL_PAGE_RELEASE_DAMPING = 0.82f;
    static final long COL_RECENTER_MS = 220;
    static final float COL_RELEASE_RESPONSE = 0.31f;
    static final float COL_RUBBER_C = 0.55f;
    static final float COL_RUBBER_LIMIT = 60.0f;
    static final float COL_RUBBER_RESPONSE = 0.19f;
    static final float COL_SETTLE_RESPONSE = 0.32f;
    static final float COL_SHIFT_ALL = 0.0f;
    static final float COL_SHOW_RESPONSE = 0.18f;
    static final float COL_SLIDE = 8.0f;
    static final float COL_SLIDE_DAMPING = 0.7f;
    static final float COL_SLIDE_RESPONSE = 0.48f;
    static final float COL_SWAP_RESPONSE = 0.12f;
    static final float COL_UNLIT_RESPONSE = 0.29f;
    static final float COL_ZOOM_RESPONSE = 0.12f;
    static final float DIM_END = 0.65f;
    private static final int EDGE_CAP = 48;
    private static final long EDGE_SETTLE_MS = 150;
    static final long EDIT_CHROME_DELAY_MS = 60;
    static final float EDIT_CHROME_IN = 0.1f;
    static final float EDIT_CHROME_OUT = 0.05f;
    static final float EDIT_IN_DAMPING = 0.94f;
    static final float EDIT_IN_RESPONSE = 0.3f;
    static final float EDIT_OUT_DAMPING = 1.0f;
    static final float EDIT_OUT_RESPONSE = 0.24f;
    static final long EDIT_PULSE_MS = 1390;
    static final long EDIT_PULSE_PEAK_MS = 500;
    static final float EDIT_ROW1 = 83.57f;
    private static final int EP_CLOSE = 2;
    private static final int EP_NONE = 0;
    private static final int EP_OPEN = 1;
    static final float FADE_END = 0.8f;
    static final float FADE_GAIN = 1.02f;
    static final float FADE_LEAD = 0.018f;
    static final float FADE_START = -0.2f;
    static final float FADE_TAU = 0.073f;
    static final float FOLLOW_TAU = 0.075f;
    static final float GAP = 14.99f;
    static final int GROUP_MAX = 5;
    private static final int G_HIDDEN = 2;
    private static final int G_MOTION = 1;
    private static final int G_REST = 0;
    static final float JOIN_BAND = 0.2f;
    private static final int JOIN_CAP = 64;
    static final float JOIN_FULL = 0.3f;
    static final float JOIN_K = 1.5f;
    static final float JOIN_MIN_ALPHA = 0.5f;
    static final float JOIN_START = 0.85f;
    private static final long LIQUID_FADE_MS = 180;
    private static final int LOG_FRAMES = 5;
    static final int LONG_PRESS_MS = 350;
    static final float L_BOTTOM = 29.725006f;
    private static final float L_GRID_H = 318.69f;
    private static final float L_GRID_W_ZONES = 736.57f;
    static final float L_MAX_LIFT = 12.0f;
    static final float L_NAV_CLEAR = 8.0f;
    static final float L_PAGES_DX = 20.1f;
    static final float L_ROW1 = 44.585003f;
    static final float L_SIDE_ZONE = 42.1f;
    static final float L_STATUS_IN_L = 5.8f;
    static final float L_STATUS_IN_R = 4.6f;
    static final float L_STATUS_Y = 31.5f;
    static final int MAX_GROUPS = 4;
    static final float OPEN_DROP = 25.0f;
    static final float OPEN_SCALE = 1.0f;
    static final long OPEN_TIMED_NS = 450000000;
    static final float PAGES_FADE_DELAY = 0.055f;
    static final float PAGES_FADE_GAIN = 1.03f;
    static final float PAGES_FADE_TAU = 0.095f;
    static final float PAGES_SPACING = 38.03f;
    static final float PAGES_SPREAD_END = 0.04f;
    static final float PAGES_SPREAD_FROM = 0.23f;
    static final float PAGES_SPREAD_TAU = 0.18f;
    static final float PAGES_X = 374.23f;
    static final float PAGE_DOT = 11.73f;
    static final float PAGE_MUSIC_H = 16.3f;
    static final float PAGE_MUSIC_W = 13.3f;
    static final float PAGE_RING = 11.65f;
    static final float PAGE_RING_STROKE = 1.74f;
    static final float PLATTER_R = 29.9f;
    static final float PLUS_X = 51.16f;
    static final int POWER_HOLD_MS = 700;
    static final float POWER_X = 341.84f;
    static final long RECORD_GAP_MS = 100;
    private static final int REC_ANIM = 9;
    private static final int REC_ASKED = 10;
    private static final int REC_BEHIND = 12;
    private static final int REC_MODE_HIDDEN = 0;
    private static final int REC_MODE_MOTION = 1;
    private static final int REC_MODE_REST = 2;
    private static final int REC_MOVED = 11;
    private static final int REC_N = 13;
    private static final int REC_NEW = 8;
    static final float ROW1 = 129.14f;
    private static final int ROWS_HIDDEN = 0;
    private static final int ROWS_IDLE = 1;
    private static final long ROWS_IDLE_MS = 150;
    private static final int ROWS_MAX = 8;
    private static final int ROWS_MOTION = 2;
    static final float ROW_DAMPING = 0.7f;
    static final float ROW_DROP = 27.0f;
    static final float ROW_FADE_END = 0.8f;
    static final float ROW_FADE_START = -0.2f;
    private static final int ROW_NODES = 11;
    static final float ROW_RESPONSE = 0.47f;
    static final float ROW_RESPONSE_SPREAD = 0.0f;
    static final float ROW_SCALE = 1.0f;
    private static final float ROW_SETTLE = 0.002f;
    private static final float ROW_SETTLE_V = 0.02f;
    private static final int ROW_SPRINGS = 9;
    static final float ROW_STAGGER = 0.0f;
    static final int SCRIM = 1627389952;
    static final float STATUS_DAMPING = 0.7f;
    static final float STATUS_DX = 15.0f;
    static final float STATUS_DX_HOLD = 0.033f;
    static final float STATUS_DX_TAU_L = 0.05f;
    static final float STATUS_DX_TAU_R = 0.13f;
    static final float STATUS_LEFT = 42.87f;
    private static final int STATUS_L_NODE = 9;
    static final float STATUS_RESPONSE = 0.4f;
    static final float STATUS_RIGHT = 351.14f;
    private static final int STATUS_ROW = 8;
    private static final int STATUS_R_NODE = 10;
    static final float STATUS_Y = 101.67f;
    static final float STRETCH_DAMPING = 0.7f;
    static final float STRETCH_KICK = 0.0015f;
    static final float STRETCH_KICK_MAX = 1.0f;
    static final float STRETCH_RESPONSE = 0.73f;
    private static final float STRETCH_SETTLE = 3.0E-4f;
    private static final float STRETCH_SETTLE_V = 0.003f;
    static final float STRETCH_SQUEEZE_X = 0.255f;
    static final float T_BAND_FEATHER = 44.0f;
    private static final int T_CHROME = 5;
    private static final int T_EAT = 7;
    private static final int T_EDIT = 2;
    private static final int T_EMPTY = 4;
    private static final int T_MODULE = 3;
    private static final int T_NONE = 0;
    private static final int T_PAGES = 6;
    private static final int T_PANEL = 1;
    private static final int T_SWIPE = 8;
    static final float U = 68.43f;
    static final int WHY_CONTROLS = 0;
    static final int WHY_FADE = 6;
    static final int WHY_GLASS = 4;
    static final int WHY_LANGUAGE = 7;
    static final int WHY_LAYOUT = 2;
    static final int WHY_LIQUID = 5;
    private static final int WHY_N = 8;
    static final int WHY_REFRESH = 1;
    static final int WHY_TOUCH = 3;
    private static boolean motionNow;
    private int activeId;
    private boolean armed;
    private final Paint art;
    private final Matrix artMatrix;
    private Bitmap artOf;
    private BitmapShader artShader;
    private final BackdropPainter backdrop;
    private int bdMode;
    private boolean catchUp;
    private boolean closing;
    private final Glass.Spring colAct;
    private final Glass.Spring colDim;
    private long colDownMs;
    private float colDownX;
    private final Glass.Spring colDx;
    private Glass.Spring[] colDy;
    private boolean colEmpty;
    private float colFingerX;
    private float colFingerY;
    private final Glass.Spring colHeld;
    private long colLastNs;
    private Glass.Spring[] colLit;
    private Glass.Spring[] colMag;
    private final Glass.Spring colMix;
    private final Glass.Spring colOv;
    private int colSwitches;
    private boolean colTouch;
    private RenderNode contentNode;
    private int contentRecs;
    private float curSx;
    private float curSy;
    private float curTx;
    private float curTy;
    private int cutNext;
    private final Rect cutout;
    private final Cut[] cuts;
    private float density;
    private final Paint dimPaint;
    private boolean dispatching;
    private float downX;
    private float downY;
    private boolean dragging;
    private boolean drawFailed;
    private final int[] edgeA;
    private boolean edgeArmed;
    private final int[] edgeB;
    private int edgeCapRot;
    private final Runnable edgeCapture;
    private final boolean[] edgeIn;
    private final float[] edgeK;
    private final RectF edgeRect;
    private int edges;
    private final Glass.Spring editChrome;
    private long editEnterMs;
    private long editExitMs;
    private long editPulseT0;
    private final Glass.Spring editT;
    private boolean editing;
    private boolean epAged;
    private final long[] epAtNs;
    private int epCaptures;
    private long epClosedMs;
    private final float[] epDrawMs;
    private long epFirstNs;
    private int epFrames;
    private boolean epHeld;
    private int epKind;
    private boolean epLiquid;
    private long epMaxGapNs;
    private int epMode;
    private int epOver12;
    private int epOver25;
    private long epPrevNs;
    private long epReadyAgoMs;
    private int epReadyMode;
    private int epReadyWhy;
    private long epRecMaxNs;
    private int epRecords;
    private boolean epRows;
    private final int[] epWhy;
    private float expansion;
    private final LinearGradient fade;
    private final Matrix fadeMatrix;
    private final ScreenFit fit;
    float fitLastCenterY;
    float fitLastWidth;
    float fitMaxWidth;
    private int fitNext;
    private final Fit[] fits;
    private final Paint flat;
    private int frameDirtyWhy;
    private float frameH;
    private boolean frameHeld;
    private boolean frameMotion;
    private long frameNs;
    private boolean frameRateBoosted;
    private boolean frameRateResolved;
    private long frameRecAtBefore;
    private int frameRecModeBefore;
    private long frameRecNs;
    private int frameRecWhy;
    private boolean frameRest;
    private boolean frameRows;
    private float frameW;
    private float frameX;
    private float frameY;
    private boolean fwd;
    private final float[] fwdAt;
    private float fwdLastX;
    private float fwdLastY;
    private float fwdX;
    private float fwdY;
    private Glass glass;
    private boolean glassFading;
    private boolean glassFailed;
    private long glassOwnFadeAt;
    private Backdrop.Snapshot glassSnap;
    private int glassTarget;
    private float gridS;
    private final JoinGroup[] groups;
    private int groupsUsed;
    private boolean handover;
    private boolean hiddenQueued;
    private final Runnable hiddenRecord;
    private boolean hostSizeLogged;
    private boolean insetsFailed;
    private float joinBaseK;
    private float joinBaseTx;
    private float joinBaseTy;
    private boolean joinMeasure;
    private final RectF joinTmp;
    private float laidEdit;
    private float laidFrameH;
    private float laidFrameX;
    private float laidFrameY;
    private int laidH;
    private int laidInsetL;
    private int laidInsetR;
    private float laidLift;
    private int laidNav;
    private int laidOrientation;
    private float laidPt;
    private float laidS;
    private int laidW;
    private boolean landscape;
    private long lastDrawAt;
    private boolean lastDrawnContent;
    private long lastFrame;
    private float lastX;
    private float lastY;
    private Layout layout;
    private boolean layoutFailed;
    private float lift;
    private long liquidAt;
    private float liquidT;
    private final int[] loc;
    private int loggedH;
    private final Rect loggedInsets;
    private int loggedNav;
    private int loggedOrientation;
    private int loggedW;
    private boolean longDone;
    private final Runnable longPress;
    private float lpX;
    private float lpY;
    private float moduleAlpha;
    private boolean moved;
    private int navBottom;
    private boolean noDrag;
    private boolean nodeFailed;
    private boolean notifMode;
    private long openShowNs;
    private int orientationSerial;
    private float originX;
    private float originY;
    private float overPull;
    private int page;
    private final Glass.Spring pageDy;
    private float pageStart;
    private final Glass.Spring pageZ;
    private final Glass.Spring pageZa;
    private final List<List<Module>> pages;
    private boolean paging;
    private final List<Panel> panels;
    private boolean panelsMoved;
    private final Path path;
    private final Path path2;
    private float peakHz;
    private int pfHidden;
    private long pfHiddenMaxNs;
    private int pfMotion;
    private long pfMotionMaxNs;
    private int pfRest;
    private final int[] pfWhy;
    private float pivotX;
    private float pivotY;
    private final Glass.Press plusPress;
    private final RectF plusR;
    private final Glass.Press powerPress;
    private final RectF powerR;
    private float presentedF;
    private final Runnable prewarm;
    private float prog;
    private long progAt;
    private float progV;
    private float pt;
    private int pullDir;
    private boolean pullFinger;
    private long pullFromNs;
    private long pullMs;
    private boolean pullNew;
    private int pullUpdates;
    private float pushSx;
    private float pushSy;
    private float pushTx;
    private float pushTy;
    private boolean recAnim;
    private long recAtMs;
    private long recAtNs;
    private float recEdit;
    private float recExpanded;
    private int recH;
    private int recMode;
    private float recScroll;
    private int recSerial;
    private int recSoon;
    private int recTurn;
    private int recW;
    private final Runnable recordLater;
    private boolean recordLaterQueued;
    private long restSlotEnd;
    private final Paint rim;
    private final Matrix rimMatrix;
    private final Paint ringPaint;
    private final float[] rowA;
    private Canvas[] rowCanvas;
    private final Canvas[] rowCanvases;
    private final RenderNode[] rowNodes;
    private boolean rowRecAnim;
    private long rowRecAtMs;
    private long rowRecAtNs;
    private int rowRecContent;
    private float rowRecEdit;
    private float rowRecExpanded;
    private int rowRecH;
    private int rowRecMode;
    private float rowRecScroll;
    private int rowRecSerial;
    private int rowRecSoon;
    private int rowRecTurn;
    private int rowRecW;
    private final int[] rowSave;
    private final boolean[] rowUsed;
    private final float[] rowV;
    private final float[] rowX;
    private long rowsAt;
    private boolean rowsCatch;
    private boolean rowsFailed;
    private final Runnable rowsIdle;
    private boolean rowsIdleQueued;
    private boolean rowsSettled;
    private boolean rowsTracked;
    private boolean rowsUrgent;
    private int rowsUrgentWhy;
    private boolean rowsValid;
    private final Rect safeInsets;
    private int screenH;
    private int screenW;
    private final Paint scrim;
    private final Glass.Spring scroll;
    private long segAt;
    private float segFrom;
    private long segIntervalNs;
    private long segLastAt;
    private float segTo;
    private int serial;
    private boolean serialUrgent;
    private int serialWhy;
    private Method setFrameRateM;
    private int shownFrames;
    private float slide;
    private int soonCount;
    private int statusInset;
    private final StatusRow statusRow;
    private boolean statusTwo;
    private float stretch;
    private float stretchV;
    private final Glass.Spring swipe;
    private boolean swipeAsked;
    private final Runnable swipeBack;
    private float swipeSign;
    private boolean swipeTaken;
    private final Runnable switchNow;
    private boolean switchPending;
    private Module tModule;
    private int tPage;
    private Panel tPanel;
    private String tPart;
    private boolean tPower;
    private boolean tablet;
    private int target;
    private final TextPaint text;
    private final RectF tmp;
    private final RectF tmp2;
    private final int touchSlop;
    private boolean tracking;
    private final int[] ufGroup;
    private final int[] ufParent;
    private final boolean[] ufPlaced;
    private final int[] ufSize;
    private final Handler ui;
    private int urgentWhy;
    private VelocityTracker velocity;
    private long vsyncNs;
    private final Runnable warmTiles;
    private boolean wasRest;
    private boolean wide;
    private float wideColumnX;
    private final Paint.FontMetrics wrapFm;
    private int wrapNext;
    private final Wrap[] wraps;
    private final float[] xf;
    static final Glass.Look LOOK_MODULE = Glass.Look.module();
    static final Glass.Look LOOK_SELECTED = Glass.Look.selectedWhite();
    static final Glass.Look LOOK_MENU = Glass.Look.menu();
    static final Glass.Look LOOK_CHROME = Glass.Look.chrome();
    static final Glass.Look LOOK_SEARCH = Glass.Look.searchField();
    private static boolean edgeRefract = false;
    private static final Rect NO_CUTOUT = new Rect();
    private static boolean iosMotion = true;
    private static final float ROW_DAMPED = (float) Math.sqrt(0.5100000166893004d);
    private static final float STATUS_DAMPED = (float) Math.sqrt(0.5100000166893004d);
    private static final float STRETCH_DAMPED = (float) Math.sqrt(0.5100000166893004d);
    private static final String[] REC_NAMES = {"controls", "refresh", "layout", "touch", "glass input", "glass liquid", "glass fade", "language", "new or resized", "own animation", "asked for frames", "pages, edit or panel moved", "rows behind the content at rest"};
    private static long saidCold = -4611686018427387904L;
    private static long saidWarm = -4611686018427387904L;
    private static long saidClose = -4611686018427387904L;
    private static final LinearGradient RIM = new LinearGradient(0.0f, 0.0f, 0.0f, 1.0f, new int[]{-1275068417, 654311423, 352321535, -2130706433}, new float[]{0.0f, 0.22f, 0.78f, 1.0f}, Shader.TileMode.CLAMP);
    static final String[] BARS = {"cellular.bar1", "cellular.bar2", "cellular.bar3", "cellular.bar4"};

    static /* synthetic */ void lambda$new$4(CCView cCView) {
        cCView.recordLaterQueued = false;
        cCView.invalidate();
    }

    CCView(Context context) {
        super(context);
        this.bdMode = 2;
        this.dimPaint = new Paint();
        this.backdrop = new BackdropPainter(this, CCView$$Lambda$1.lambdaFactory$(this), CCView$$Lambda$2.lambdaFactory$(this));
        this.edgeCapRot = -1;
        this.edgeRect = new RectF();
        this.edgeCapture = CCView$$Lambda$3.lambdaFactory$(this);
        this.prewarm = CCView$$Lambda$4.lambdaFactory$(this);
        this.glassTarget = 28;
        this.pt = 2.748f;
        this.screenW = 1080;
        this.screenH = 2340;
        this.frameW = 1080.0f;
        this.frameH = 2340.0f;
        this.fit = new ScreenFit();
        this.cutout = new Rect();
        this.laidW = -1;
        this.laidH = -1;
        this.loc = new int[2];
        this.safeInsets = new Rect();
        this.gridS = 1.0f;
        this.laidOrientation = -1;
        this.laidS = 1.0f;
        this.loggedOrientation = -1;
        this.loggedNav = -1;
        this.loggedInsets = new Rect();
        this.pages = new ArrayList();
        this.scroll = new Glass.Spring(COL_IN_SCALE, Style.stiffness(COL_IN_RESPONSE), JOIN_MIN_ALPHA);
        this.laidEdit = -1.0f;
        this.panels = new ArrayList();
        this.editT = new Glass.Spring(1.0f, Style.stiffness(BAND_SPREAD), ROW_SETTLE);
        this.expansion = 1.0f;
        this.tracking = true;
        this.moduleAlpha = 1.0f;
        this.segIntervalNs = 16666667L;
        this.vsyncNs = 8333333L;
        this.peakHz = 120.0f;
        this.recSerial = Integer.MIN_VALUE;
        this.recTurn = -1;
        this.recMode = -1;
        this.restSlotEnd = -1L;
        this.recordLater = CCView$$Lambda$5.lambdaFactory$(this);
        this.hiddenRecord = CCView$$Lambda$6.lambdaFactory$(this);
        this.ui = new Handler(Looper.getMainLooper());
        this.rowX = new float[9];
        this.rowV = new float[9];
        this.rowsTracked = true;
        this.rowsSettled = true;
        this.rowNodes = new RenderNode[11];
        this.rowCanvases = new Canvas[11];
        this.rowSave = new int[11];
        this.rowUsed = new boolean[11];
        this.rowA = new float[11];
        this.rowRecSerial = Integer.MIN_VALUE;
        this.rowRecTurn = -1;
        this.rowRecMode = -1;
        this.rowsUrgent = true;
        this.rowsUrgentWhy = 2;
        this.rowsIdle = CCView$$Lambda$7.lambdaFactory$(this);
        this.serialWhy = 2;
        this.serialUrgent = true;
        this.urgentWhy = 2;
        this.pfWhy = new int[REC_N];
        this.epDrawMs = new float[5];
        this.epAtNs = new long[5];
        this.epWhy = new int[REC_N];
        this.frameRecWhy = -1;
        this.frameDirtyWhy = -1;
        this.pullMs = -1L;
        this.swipe = new Glass.Spring(1.0f, Style.stiffness(BAND_SPREAD), JOIN_MIN_ALPHA);
        this.swipeSign = 1.0f;
        this.fwdAt = new float[2];
        this.switchNow = CCView$$Lambda$8.lambdaFactory$(this);
        this.plusR = new RectF();
        this.powerR = new RectF();
        this.plusPress = new Glass.Press();
        this.powerPress = new Glass.Press();
        this.tmp = new RectF();
        this.tmp2 = new RectF();
        this.xf = new float[4];
        this.flat = new Paint(1);
        this.scrim = new Paint();
        this.rim = new Paint(1);
        this.rimMatrix = new Matrix();
        this.text = new TextPaint(1);
        this.fade = new LinearGradient(0.0f, 0.0f, 1.0f, 0.0f, -1, 0, Shader.TileMode.CLAMP);
        this.fadeMatrix = new Matrix();
        this.path = new Path();
        this.path2 = new Path();
        this.art = new Paint(3);
        this.artMatrix = new Matrix();
        this.pageZ = new Glass.Spring(1.0f, Style.stiffness(0.12f), 5.0E-4f);
        this.pageZa = new Glass.Spring(1.0f, Style.stiffness(EDIT_CHROME_IN), ROW_SETTLE);
        this.colOv = new Glass.Spring(1.0f, Style.stiffness(0.12f), ROW_SETTLE);
        this.pageZ.snap(1.0f);
        this.pageZa.snap(1.0f);
        this.pageDy = new Glass.Spring(0.7f, Style.stiffness(COL_SLIDE_RESPONSE), 0.05f);
        this.editChrome = new Glass.Spring(1.0f, Style.stiffness(0.05f), ROW_SETTLE);
        this.colHeld = new Glass.Spring(1.0f, Style.stiffness(JOIN_BAND), ROW_SETTLE);
        this.colDim = new Glass.Spring(1.0f, Style.stiffness(COL_DIM_IN), ROW_SETTLE);
        this.colAct = new Glass.Spring(COL_ACT_DAMPING, Style.stiffness(0.68f), ROW_SETTLE);
        this.colAct.snap(1.0f);
        this.colDx = new Glass.Spring(0.7f, Style.stiffness(COL_GROW_RESPONSE), 0.05f);
        this.colMag = new Glass.Spring[0];
        this.colLit = new Glass.Spring[0];
        this.colDy = new Glass.Spring[0];
        this.colMix = new Glass.Spring(1.0f, Style.stiffness(EDIT_CHROME_IN), ROW_SETTLE);
        this.target = 0;
        this.longPress = CCView$$Lambda$9.lambdaFactory$(this);
        this.warmTiles = CCView$$Lambda$10.lambdaFactory$(this);
        this.frameRecModeBefore = -1;
        this.curSx = 1.0f;
        this.curSy = 1.0f;
        this.joinBaseK = 1.0f;
        this.joinTmp = new RectF();
        this.groups = makeGroups();
        this.ufParent = new int[JOIN_CAP];
        this.ufSize = new int[JOIN_CAP];
        this.ufGroup = new int[JOIN_CAP];
        this.ufPlaced = new boolean[JOIN_CAP];
        this.edgeA = new int[EDGE_CAP];
        this.edgeB = new int[EDGE_CAP];
        this.edgeK = new float[EDGE_CAP];
        this.edgeIn = new boolean[EDGE_CAP];
        this.statusRow = new StatusRow();
        this.ringPaint = new Paint(1);
        this.ringPaint.setStyle(Paint.Style.STROKE);
        this.pushSx = 1.0f;
        this.pushSy = 1.0f;
        this.cuts = new Cut[16];
        this.fits = new Fit[24];
        this.wraps = new Wrap[32];
        this.wrapFm = new Paint.FontMetrics();
        this.swipeBack = CCView$$Lambda$11.lambdaFactory$(this);
        this.density = context.getResources().getDisplayMetrics().density;
        if (this.density <= 0.0f) {
            this.density = 2.625f;
        }
        this.touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        this.rim.setStyle(Paint.Style.STROKE);
        setWillNotDraw(false);
        setClickable(true);
        setHapticFeedbackEnabled(true);
        try {
            DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
            this.screenW = displayMetrics.widthPixels;
            this.screenH = displayMetrics.heightPixels;
            applyFit(this.screenW, this.screenH, 0, 0, 0, 0, 0);
            this.glass = new Glass(this.pt);
        } catch (Throwable th) {
            this.glass = null;
            this.glassFailed = true;
            XLog.e("glass shader: the flat look instead", th);
        }
        Modules.ensureRegistered();
        this.layout = Layout.load(context);
        buildModules();
        this.scroll.snap(0.0f);
        this.editT.snap(0.0f);
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        try {
            readPeakHz();
            Controls.listen(this);
            if (this.laidOrientation >= 0 && StatusRow.twoLines(Controls.now) != this.statusTwo) {
                try {
                    layoutModules();
                } catch (Throwable th) {
                    XLog.e("status lines", th);
                }
            }
            this.backdrop.attach();
            Backdrop.listenEdge(this);
            followMode();
            this.glassTarget = Math.max(this.glassTarget, glassNeed());
            removeCallbacks(this.prewarm);
            postDelayed(this.prewarm, 200L);
            postDelayed(this.warmTiles, 3000L);
            scheduleHidden();
        } catch (Throwable th2) {
            XLog.e("attach", th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void prewarmGlass() {
        try {
            if (this.glass != null && !followMode()) {
                if (motionNow) {
                    postDelayed(this.prewarm, RECORD_GAP_MS);
                } else if (this.glass.prewarm(this.glassTarget)) {
                    postDelayed(this.prewarm, 16L);
                }
            }
        } catch (Throwable th) {
            XLog.e("glass prewarm", th);
        }
    }

    static /* synthetic */ void lambda$new$9(CCView cCView) {
        for (int i = 0; i < cCView.pages.size(); i++) {
            try {
                List<Module> list = cCView.pages.get(i);
                for (int i2 = 0; i2 < list.size(); i2++) {
                    Module module = list.get(i2);
                    if (module instanceof EditTileModule) {
                        EditTiles.warm(((EditTileModule) module).mirror);
                    }
                }
            } catch (Throwable th) {
                XLog.e("tiles warm", th);
                return;
            }
        }
    }

    private int glassNeed() {
        return Math.max(Math.max(glassNeed(false), glassNeed(true)), glassNeedLandscape());
    }

    private int glassNeedLandscape() {
        int i;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (i2 < this.pages.size()) {
            List<Module> list = this.pages.get(i2);
            int i5 = 0;
            for (int i6 = 0; i6 < list.size(); i6++) {
                Module module = list.get(i6);
                if (module.spot != null && !module.spot.hidden) {
                    try {
                        i = Math.max(1, module.glassCount());
                    } catch (Throwable th) {
                        Features.failed("module glass count", th);
                        i = 1;
                    }
                    i5 += i;
                }
            }
            int max = Math.max(i4, i3 + i5);
            i2++;
            i3 = i5;
            i4 = max;
        }
        return i4 + 14;
    }

    private int glassNeed(boolean z) {
        int i;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (i2 < this.pages.size()) {
            List<Module> list = this.pages.get(i2);
            int i5 = 0;
            for (int i6 = 0; i6 < list.size(); i6++) {
                Module module = list.get(i6);
                try {
                    i = Math.max(1, module.glassCount());
                } catch (Throwable th) {
                    Features.failed("module glass count", th);
                    i = 1;
                }
                i5 += i;
                if (z) {
                    i5 += (hasEditTab(module.info) ? 1 : 0) + 1;
                }
            }
            int max = Math.max(i4, i3 + i5);
            i2++;
            i3 = i5;
            i4 = max;
        }
        return (z ? 4 : 14) + i4 + 2;
    }

    private static boolean hasEditTab(Modules.Info info) {
        return (info == null || info.sizes == null || info.sizes.length <= 1 || info.sizes == Modules.SLIDER) ? false : true;
    }

    private void warmGlass() {
        try {
            int max = Math.max(this.glassTarget, glassNeed());
            if (max > this.glassTarget) {
                this.glassTarget = max;
                if (isAttachedToWindow()) {
                    removeCallbacks(this.prewarm);
                    postDelayed(this.prewarm, 16L);
                }
            }
        } catch (Throwable th) {
            XLog.e("glass warm", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onBackdropDropped() {
        this.glassSnap = null;
        this.glassFading = false;
        this.liquidT = 0.0f;
        if (this.glass != null) {
            this.glass.clearBackdrop();
        }
        if (this.bdMode == 2) {
            bumpSerial(4);
            scheduleHidden();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onBackdropArrived() {
        scheduleHidden();
    }

    private boolean followMode() {
        int i;
        int mode = SystemBlur.mode();
        if (mode == this.bdMode) {
            return false;
        }
        this.bdMode = mode;
        dropEdge("mode change");
        if (this.glass != null) {
            Glass glass = this.glass;
            if (mode == 0) {
                i = 1;
            } else {
                i = mode == 1 ? 2 : 0;
            }
            glass.setMode(i);
            if (mode != 2) {
                this.glassSnap = null;
                this.glassFading = false;
                this.glassOwnFadeAt = 0L;
                this.liquidT = 0.0f;
                this.glass.clearBackdrop();
            }
            if (isAttachedToWindow()) {
                removeCallbacks(this.prewarm);
                postDelayed(this.prewarm, 16L);
            }
        }
        bumpSerial(4);
        return true;
    }

    void backdropModeChanged() {
        try {
            followMode();
            invalidate();
            scheduleHidden();
        } catch (Throwable th) {
            XLog.e("backdrop mode", th);
        }
    }

    float pageShare() {
        return 1.0f - Math.max(this.slide, ((this.tablet && PopNotif.possible()) ? 1.0f : COL_ACT_DAMPING) * Style.clamp01((this.swipe.value * this.swipeSign) / Math.max(1.0f, getWidth())));
    }

    void prepareOpen() {
        scheduleHidden();
    }

    private void scheduleHidden() {
        try {
            if (!this.hiddenQueued && !this.nodeFailed && hiddenNow() && isAttachedToWindow()) {
                this.hiddenQueued = true;
                Message obtain = Message.obtain(this.ui, this.hiddenRecord);
                obtain.setAsynchronous(true);
                this.ui.sendMessage(obtain);
            }
        } catch (Throwable th) {
            this.hiddenQueued = false;
            XLog.e("content: schedule", th);
        }
    }

    private boolean hiddenNow() {
        return getVisibility() != 0 || this.expansion <= 0.0f || this.notifMode;
    }

    private boolean turnPending() {
        boolean z = false;
        try {
            Context applicationContext = getContext().getApplicationContext();
            if (applicationContext != null) {
                int i = applicationContext.getResources().getConfiguration().orientation;
                if (i == 2) {
                    z = this.landscape ? false : true;
                } else if (i == 1) {
                    z = this.landscape;
                }
            }
        } catch (Throwable th) {
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void recordHidden() {
        this.hiddenQueued = false;
        try {
            if (!this.nodeFailed && isAttachedToWindow() && getWidth() > 0 && hiddenNow() && !this.pages.isEmpty() && isHardwareAccelerated() && !turnPending()) {
                followMode();
                if (this.glass != null) {
                    if (this.bdMode == 2) {
                        glassInput(this.backdrop.usable(), 2);
                    }
                    this.glass.beginFrame(this);
                }
                RenderNode node = node();
                float expandedProgress = expandedProgress();
                if (!iosMotion && this.rowsValid) {
                    discardRows();
                }
                if (rowsWanted()) {
                    try {
                        int rowsWhy = rowsWhy(expandedProgress, 0);
                        if (rowsWhy >= 0) {
                            settleShown();
                            recordRows(0, rowsWhy, 0.008333334f, System.nanoTime(), expandedProgress, 0.0f);
                            return;
                        }
                        return;
                    } catch (Throwable th) {
                        failRows("content rows: hidden record", th);
                        if (this.glass != null) {
                            this.glass.beginFrame(this);
                        }
                    }
                }
                int recordWhy = recordWhy(node, expandedProgress, false);
                if (recordWhy >= 0) {
                    settleShown();
                    record(node, 0, recordWhy, 0.008333334f, System.nanoTime(), expandedProgress, 0.0f);
                }
            }
        } catch (Throwable th2) {
            failNode("content: hidden record", th2);
        }
    }

    private void settleShown() {
        float pageHeight = pageHeight();
        for (int i = 0; i < this.pages.size(); i++) {
            float pageOffset = pageOffset(i);
            if (pageOffset > (-pageHeight) && pageOffset < pageHeight) {
                List<Module> list = this.pages.get(i);
                for (int i2 = 0; i2 < list.size(); i2++) {
                    list.get(i2).settle();
                }
            }
        }
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        try {
            boostFrameRate(false);
            this.backdrop.detach();
            this.backdrop.onBackdrop(null);
            Controls.unlisten(this);
            Backdrop.unlistenEdge(this);
            dropEdge("detached");
            removeCallbacks(this.longPress);
            removeCallbacks(this.prewarm);
            removeCallbacks(this.warmTiles);
            removeCallbacks(this.switchNow);
            removeCallbacks(this.swipeBack);
            removeCallbacks(this.recordLater);
            this.recordLaterQueued = false;
            this.ui.removeCallbacks(this.hiddenRecord);
            this.hiddenQueued = false;
            this.ui.removeCallbacks(this.rowsIdle);
            this.rowsIdleQueued = false;
            this.switchPending = false;
            motionNow = false;
            if (this.contentNode != null) {
                this.contentNode.discardDisplayList();
            }
            this.recSerial = Integer.MIN_VALUE;
            discardRows();
            endForward();
        } catch (Throwable th) {
            XLog.e("detach", th);
        }
        super.onDetachedFromWindow();
    }

    @Override // dev.flexy.controlcenter.Controls.Listener
    public void onControlsChanged() {
        if (!Controls.unchanged()) {
            if (this.laidOrientation >= 0 && StatusRow.twoLines(Controls.now) != this.statusTwo) {
                try {
                    layoutModules();
                } catch (Throwable th) {
                    XLog.e("status lines", th);
                }
            }
            bumpSerial(0);
            invalidate();
            scheduleHidden();
        }
    }

    void refresh() {
        bumpSerial(1);
        invalidate();
        scheduleHidden();
    }

    private void bumpSerial(int i) {
        this.serial++;
        this.serialWhy = i;
        if (i != 0 && i != 1) {
            this.serialUrgent = true;
            this.urgentWhy = i;
            this.rowsUrgent = true;
            this.rowsUrgentWhy = i;
        }
    }

    void perfBegin() {
        Arrays.fill(this.pfWhy, 0);
        this.pfMotion = 0;
        this.pfHidden = 0;
        this.pfRest = 0;
        this.pfMotionMaxNs = 0L;
        this.pfHiddenMaxNs = 0L;
    }

    String perfNote() {
        StringBuilder append = new StringBuilder("content recorded in the motion ").append(this.pfMotion);
        appendWhy(append, this.pfWhy, this.pfMotion, this.pfMotionMaxNs);
        append.append(", while hidden ").append(this.pfHidden);
        if (this.pfHidden > 0) {
            append.append(" (slowest ").append(Math.round(this.pfHiddenMaxNs / 100000.0d) / 10.0f).append(" ms)");
        }
        append.append(", at rest ").append(this.pfRest);
        return append.toString();
    }

    private static void appendWhy(StringBuilder sb, int[] iArr, int i, long j) {
        if (i != 0) {
            sb.append(" (");
            boolean z = true;
            for (int i2 = 0; i2 < REC_N; i2++) {
                if (iArr[i2] != 0) {
                    sb.append(z ? "" : ", ").append(REC_NAMES[i2]).append(' ').append(iArr[i2]);
                    z = false;
                }
            }
            sb.append(z ? "" : "; ").append("slowest ").append(Math.round(j / 100000.0d) / 10.0f).append(" ms)");
        }
    }

    void languageChanged() {
        bumpSerial(7);
        try {
            Arrays.fill(this.fits, (Object) null);
            Arrays.fill(this.cuts, (Object) null);
            this.statusRow.languageChanged();
            endGesture(true);
            for (int size = this.panels.size() - 1; size >= 0; size--) {
                removePanel(this.panels.get(size));
            }
            if (this.editing) {
                setEditing(false);
            }
            if (this.layout != null) {
                this.pages.clear();
                relayout();
            }
        } catch (Throwable th) {
            XLog.e("language changed", th);
        }
        invalidate();
    }

    void setExpansion(float f, float f2, boolean z) {
        if (f != this.expansion || f2 != this.slide || z != this.tracking) {
            boolean z2 = this.expansion > 0.0f;
            float f3 = this.expansion;
            this.expansion = f;
            this.slide = f2;
            if (z != this.tracking) {
                this.tracking = z;
                if (z && f3 > 0.0f && Math.abs(f - this.prog) > ROW_SETTLE) {
                    this.catchUp = true;
                }
                if (z && f3 > 0.0f) {
                    this.rowsCatch = true;
                }
            }
            if (f3 <= 0.0f && f > 0.0f) {
                this.swipeSign = PanelSwitch.sign();
                readVsync();
                this.segAt = 0L;
                this.segLastAt = 0L;
                this.segIntervalNs = 2 * this.vsyncNs;
            }
            if (f != f3) {
                this.pullNew = true;
            }
            if (z2 && f <= 0.0f) {
                onClosed();
            }
            invalidate();
        }
    }

    private void trackPull(float f, float f2) {
        if (f2 != f) {
            if ((f <= 0.0f && f2 > 0.0f) || (f >= 1.0f && f2 < 1.0f)) {
                this.pullFromNs = System.nanoTime();
                this.pullDir = f <= 0.0f ? 1 : -1;
                this.pullUpdates = 0;
                this.pullMs = -1L;
            }
            this.pullUpdates++;
            if (this.pullMs < 0) {
                if ((this.pullDir > 0 && f2 >= 1.0f) || (this.pullDir < 0 && f2 <= 0.0f)) {
                    this.pullMs = (System.nanoTime() - this.pullFromNs) / 1000000;
                    this.pullFinger = this.tracking;
                }
            }
        }
    }

    float expansion() {
        return this.expansion;
    }

    private boolean stepProgress(long j) {
        boolean z;
        float f = this.progAt == 0 ? 0.008333334f : (j - this.progAt) / 1.0E9f;
        this.progAt = j;
        if (this.expansion <= 0.0f) {
            this.prog = 0.0f;
            this.progV = 0.0f;
            this.catchUp = false;
            this.segAt = 0L;
            this.pullNew = false;
            this.presentedF = 0.0f;
            return false;
        }
        float presentedPull = presentedPull(j);
        this.presentedF = presentedPull;
        boolean rampRunning = rampRunning(j);
        float f2 = this.prog;
        if (this.tracking) {
            if (this.catchUp) {
                this.prog = ((1.0f - ((float) Math.exp((-Math.max(0.0f, Math.min(f, 0.06666667f))) / CATCH_TAU))) * (presentedPull - this.prog)) + this.prog;
                if (Math.abs(presentedPull - this.prog) < ROW_SETTLE) {
                    this.catchUp = false;
                    this.prog = presentedPull;
                    z = rampRunning;
                } else {
                    z = true;
                }
            } else {
                this.prog = presentedPull;
                z = rampRunning;
            }
            if (f > 5.0E-4f && f < 0.05f) {
                this.progV = (JOIN_MIN_ALPHA * this.progV) + ((JOIN_MIN_ALPHA * (this.prog - f2)) / f);
            } else if (f >= 0.05f) {
                this.progV = 0.0f;
            }
        } else {
            this.catchUp = false;
            float max = f <= 0.05f ? Math.max(0.0f, f) : 0.008333334f;
            float f3 = this.prog - presentedPull;
            if (f3 < 0.0f && this.progV < 0.0f) {
                this.progV = 0.0f;
            }
            float exp = (float) Math.exp((-13.333333f) * max);
            float f4 = this.progV + (13.333333f * f3);
            float f5 = (f3 + (f4 * max)) * exp;
            float f6 = (this.progV - (max * (13.333333f * f4))) * exp;
            if (Math.abs(f5) < STRETCH_SETTLE_V && Math.abs(f6) < 0.05f) {
                this.prog = presentedPull;
                this.progV = 0.0f;
                z = rampRunning;
            } else {
                this.prog = f5 + presentedPull;
                this.progV = f6;
                z = true;
            }
        }
        if (this.prog >= presentedPull) {
            this.prog = presentedPull;
            if (!this.tracking) {
                this.progV = (!rampRunning || f <= 5.0E-4f || f >= 0.05f) ? 0.0f : Math.max(0.0f, (presentedPull - f2) / f);
                z = rampRunning;
            }
        }
        if (this.prog < 0.0f) {
            this.prog = 0.0f;
            return z;
        }
        return z;
    }

    private float presentedPull(long j) {
        float f = this.expansion;
        if (this.pullNew) {
            this.pullNew = false;
            float max = this.segAt == 0 ? Math.max(0.0f, Math.min(this.prog, f)) : rampAt(j);
            if (this.segLastAt != 0) {
                long j2 = j - this.segLastAt;
                if (j2 > 0 && j2 <= 50000000) {
                    this.segIntervalNs = (j2 + this.segIntervalNs) / 2;
                }
            }
            this.segLastAt = j;
            this.segFrom = max;
            this.segTo = f;
            this.segAt = j;
        }
        return this.segAt == 0 ? f : rampAt(j);
    }

    private float rampAt(long j) {
        if (this.segAt == 0 || this.segTo <= this.segFrom) {
            return this.segTo;
        }
        float max = ((j - this.segAt) + this.vsyncNs) / Math.max(this.vsyncNs, Math.min(4 * this.vsyncNs, this.segIntervalNs));
        if (max >= 1.0f) {
            return this.segTo;
        }
        if (max <= 0.0f) {
            return this.segFrom;
        }
        return (max * (this.segTo - this.segFrom)) + this.segFrom;
    }

    private boolean rampRunning(long j) {
        return this.segAt != 0 && this.segTo > this.segFrom && rampAt(j) < this.segTo;
    }

    private void readVsync() {
        try {
            long frameIntervalNanos = Choreographer.getInstance().getFrameIntervalNanos();
            if (frameIntervalNanos < 4000000 || frameIntervalNanos > 34000000) {
                return;
            }
            this.vsyncNs = frameIntervalNanos;
        } catch (Throwable th) {
        }
    }

    private void boostFrameRate(boolean z) {
        if (z != this.frameRateBoosted) {
            if (!this.frameRateResolved) {
                this.frameRateResolved = true;
                try {
                    this.setFrameRateM = View.class.getMethod("setRequestedFrameRate", Float.TYPE);
                } catch (Throwable th) {
                    this.setFrameRateM = null;
                }
            }
            if (this.setFrameRateM != null) {
                this.frameRateBoosted = z;
                try {
                    Method method = this.setFrameRateM;
                    Object[] objArr = new Object[1];
                    objArr[0] = Float.valueOf(z ? this.peakHz : 0.0f);
                    method.invoke(this, objArr);
                } catch (Throwable th2) {
                    this.setFrameRateM = null;
                }
            }
        }
    }

    private void readPeakHz() {
        try {
            Display display = getDisplay();
            if (display != null) {
                float f = 0.0f;
                Display.Mode[] supportedModes = display.getSupportedModes();
                for (Display.Mode mode : supportedModes) {
                    if (mode.getRefreshRate() > f) {
                        f = mode.getRefreshRate();
                    }
                }
                if (f < COL_RUBBER_LIMIT || f > 240.0f) {
                    return;
                }
                this.peakHz = f;
            }
        } catch (Throwable th) {
        }
    }

    private void onClosed() {
        try {
            endGesture(true);
            dropEdge("closed");
            for (int size = this.panels.size() - 1; size >= 0; size--) {
                removePanel(this.panels.get(size));
            }
            if (this.editing) {
                setEditing(false);
            }
            this.editT.snap(0.0f);
            this.page = 0;
            this.scroll.snap(0.0f);
            this.colTouch = false;
            for (int i = 0; i < this.colMag.length; i++) {
                this.colMag[i].snap(1.0f);
                this.colLit[i].snap(0.0f);
                this.colDy[i].snap(0.0f);
            }
            this.colMix.snap(0.0f);
            this.colDx.snap(0.0f);
            this.pageZ.snap(1.0f);
            this.pageZa.snap(1.0f);
            this.colOv.snap(0.0f);
            this.colHeld.snap(0.0f);
            this.colAct.snap(1.0f);
            this.colDim.snap(0.0f);
            this.pageDy.snap(0.0f);
            this.colSwitches = 0;
            this.colEmpty = false;
            this.colLastNs = 0L;
            this.editChrome.snap(0.0f);
            this.editExitMs = 0L;
            this.openShowNs = 0L;
            this.prog = Math.max(0.0f, this.expansion);
            this.progV = 0.0f;
            this.catchUp = false;
            this.progAt = 0L;
            this.segAt = 0L;
            this.segLastAt = 0L;
            this.pullNew = false;
            for (int i2 = 0; i2 < 9; i2++) {
                this.rowX[i2] = this.prog;
                this.rowV[i2] = 0.0f;
            }
            this.stretch = 0.0f;
            this.stretchV = 0.0f;
            this.rowsTracked = true;
            this.rowsAt = 0L;
            this.rowsSettled = this.prog >= 1.0f;
            this.rowsCatch = false;
            this.lastDrawnContent = false;
            this.ui.removeCallbacks(this.rowsIdle);
            this.rowsIdleQueued = false;
            this.panelsMoved = false;
            this.swipe.snap(0.0f);
            this.switchPending = false;
            removeCallbacks(this.switchNow);
            motionNow = false;
            this.lastFrame = 0L;
            this.wasRest = false;
            this.shownFrames = 0;
            bumpSerial(2);
            scheduleHidden();
        } catch (Throwable th) {
            XLog.e("closed", th);
        }
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        if (view != this || i == 0 || this.panels == null) {
            return;
        }
        onClosed();
    }

    static boolean inMotion() {
        return motionNow;
    }

    boolean shown() {
        return getVisibility() == 0 && isAttachedToWindow() && this.expansion > 0.0f && !this.notifMode;
    }

    float pt() {
        return this.pt;
    }

    float sx(float f) {
        return ((this.pt * f) + this.frameX) - this.originX;
    }

    float sy(float f) {
        return ((this.pt * f) + this.frameY) - this.originY;
    }

    int screenWidth() {
        return Math.round(this.frameW);
    }

    int screenHeight() {
        return Math.round(this.frameH);
    }

    boolean tablet() {
        return this.tablet;
    }

    int statusInset() {
        return this.statusInset;
    }

    Rect cutout() {
        return this.tablet ? NO_CUTOUT : this.cutout;
    }

    boolean landscape() {
        return this.landscape;
    }

    int orientationSerial() {
        return this.orientationSerial;
    }

    float screenWPt() {
        return this.frameW / this.pt;
    }

    float screenHPt() {
        return this.frameH / this.pt;
    }

    Rect safeInsets() {
        return this.safeInsets;
    }

    int navBottom() {
        return this.navBottom;
    }

    RectF contentArea(RectF rectF) {
        float sx = sx(0.0f);
        float sy = sy(0.0f);
        float sx2 = sx(this.frameW / this.pt);
        float sy2 = sy(this.frameH / this.pt);
        if (!this.landscape) {
            rectF.set(sx + (this.pt * 16.0f), sy + Math.max(this.statusInset, 54.0f * this.pt), sx2 - (this.pt * 16.0f), sy2 - (34.0f * this.pt));
        } else {
            rectF.set(sx + Math.max(this.pt * 16.0f, this.safeInsets.left + (this.pt * 8.0f)), sy + (this.pt * 16.0f), sx2 - Math.max(this.pt * 16.0f, this.safeInsets.right + (this.pt * 8.0f)), sy2 - Math.max(21.0f * this.pt, this.navBottom + (this.pt * 8.0f)));
        }
        return rectF;
    }

    int gridCols() {
        return this.landscape ? 8 : 4;
    }

    int gridRows() {
        return this.landscape ? 4 : 8;
    }

    float gridScale() {
        if (this.landscape) {
            return this.gridS;
        }
        return 1.0f;
    }

    float u() {
        return this.landscape ? this.pt * U * this.gridS : this.pt * U;
    }

    float gap() {
        return this.landscape ? this.pt * GAP * this.gridS : this.pt * GAP;
    }

    float gridShift() {
        return (!this.statusTwo || this.landscape) ? 0.0f : 21.5f;
    }

    boolean statusTwoLines() {
        return this.statusTwo && !this.landscape;
    }

    float gridTop() {
        if (this.landscape) {
            return sy(L_ROW1 - this.lift);
        }
        float clamp01 = Style.clamp01(this.editT.value);
        float row1 = row1() + gridShift();
        return sy((clamp01 * (EDIT_ROW1 - row1)) + row1);
    }

    float gridRestTop() {
        return this.landscape ? sy(L_ROW1 - this.lift) : sy(row1() + gridShift());
    }

    private float row1() {
        if (this.tablet) {
            return 112.2f;
        }
        return ROW1;
    }

    float gridRightGap() {
        return this.screenW - ((((L_GRID_H * this.pt) + this.frameW) / 2.0f) + this.frameX);
    }

    float gridLeft() {
        if (this.landscape) {
            return ((this.screenW - (((r0 - 1) * gap()) + (gridCols() * u()))) / 2.0f) - this.originX;
        }
        return (((this.frameW - (L_GRID_H * this.pt)) / 2.0f) + this.frameX) - this.originX;
    }

    float gridRight() {
        return ((r0 - 1) * gap()) + gridLeft() + (gridCols() * u());
    }

    float gridBottom() {
        return ((r0 - 1) * gap()) + gridTop() + (gridRows() * u());
    }

    RectF gridRect(RectF rectF) {
        int gridRows = gridRows();
        float gridRestTop = gridRestTop();
        rectF.set(gridLeft(), gridRestTop, gridRight(), ((gridRows - 1) * gap()) + (gridRows * u()) + gridRestTop);
        return rectF;
    }

    RectF cellRect(int i, int i2, int i3, int i4, RectF rectF) {
        float u = u();
        float gap = gap();
        float gridLeft = gridLeft() + (i * (u + gap));
        float gridTop = gridTop() + (i2 * (u + gap));
        rectF.set(gridLeft, gridTop, (i3 * u) + gridLeft + ((i3 - 1) * gap), (u * i4) + gridTop + (gap * (i4 - 1)));
        return rectF;
    }

    int[] cellAt(float f, float f2) {
        float u = u() + gap();
        int floor = (int) Math.floor(((f - gridLeft()) + (gap() / 2.0f)) / u);
        int floor2 = (int) Math.floor(((f2 - gridTop()) + (gap() / 2.0f)) / u);
        if (floor < 0 || floor2 < 0 || floor >= gridCols() || floor2 >= gridRows()) {
            return null;
        }
        return new int[]{floor, floor2};
    }

    boolean chromeShown() {
        return !this.landscape;
    }

    RectF plusRect() {
        return this.plusR;
    }

    RectF powerRect() {
        return this.powerR;
    }

    float statusRowY() {
        if (this.landscape) {
            return sy(31.5f - this.lift);
        }
        return sy(this.tablet ? 81.5f : STATUS_Y);
    }

    float pageColumnX() {
        return this.tablet ? gridRight() + (ROW_DROP * this.pt) : (!this.wide || this.landscape) ? !this.landscape ? sx(PAGES_X) : Math.min(gridRight() + (L_PAGES_DX * this.pt), ((this.screenW - this.originX) - this.safeInsets.right) - (22.0f * this.pt)) : this.wideColumnX - this.originX;
    }

    Layout layout() {
        return this.layout;
    }

    void setLayout(Layout layout) {
        if (layout != null) {
            this.layout = layout;
            relayout();
        }
    }

    void relayout() {
        try {
            buildModules();
            warmGlass();
            this.laidW = -1;
            layoutModules();
            float pageHeight = this.page * pageHeight();
            if (this.scroll.target != pageHeight || this.scroll.value != pageHeight) {
                this.scroll.animateTo(pageHeight, COL_IN_RESPONSE, COL_IN_SCALE);
            }
        } catch (Throwable th) {
            XLog.e("relayout", th);
        }
        invalidate();
    }

    void saveLayout() {
        if (this.layout != null) {
            this.layout.save(getContext());
        }
    }

    private void buildModules() {
        ArrayList arrayList = new ArrayList(this.pages);
        this.pages.clear();
        for (int i = 0; i < this.layout.pageCount(); i++) {
            ArrayList arrayList2 = new ArrayList();
            for (Layout.Placement placement : this.layout.page(i)) {
                Module reuse = reuse(arrayList, placement, i);
                if (reuse == null) {
                    reuse = Modules.create(placement.id);
                }
                if (reuse != null) {
                    reuse.page = i;
                    reuse.col = placement.col;
                    reuse.row = placement.row;
                    reuse.w = placement.w;
                    reuse.h = placement.h;
                    arrayList2.add(reuse);
                }
            }
            this.pages.add(arrayList2);
        }
        if (this.pages.isEmpty()) {
            this.pages.add(new ArrayList());
        }
        this.page = Math.max(0, Math.min(this.page, this.pages.size() - 1));
        computeSpots();
    }

    private void computeSpots() {
        Layout.Spot[] spotArr;
        for (int i = 0; i < this.pages.size(); i++) {
            List<Module> list = this.pages.get(i);
            try {
                ArrayList arrayList = new ArrayList(list.size());
                for (int i2 = 0; i2 < list.size(); i2++) {
                    Module module = list.get(i2);
                    arrayList.add(new Layout.Placement(module.id, module.col, module.row, module.w, module.h));
                }
                spotArr = Layout.landscape(arrayList);
            } catch (Throwable th) {
                XLog.e("landscape spots, page " + (i + 1), th);
                spotArr = null;
            }
            int i3 = 0;
            while (i3 < list.size()) {
                list.get(i3).spot = (spotArr == null || i3 >= spotArr.length) ? null : spotArr[i3];
                i3++;
            }
        }
    }

    private static Module reuse(List<List<Module>> list, Layout.Placement placement, int i) {
        if (i >= list.size()) {
            return null;
        }
        List<Module> list2 = list.get(i);
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 >= list2.size()) {
                return null;
            }
            Module module = list2.get(i3);
            if (!module.id.equals(placement.id)) {
                i2 = i3 + 1;
            } else {
                list2.remove(i3);
                return module;
            }
        }
    }

    int pageCount() {
        return this.pages.size();
    }

    int page() {
        return this.page;
    }

    float pageHeight() {
        return Math.max(1, getHeight());
    }

    float pageOffset(int i) {
        return (i * pageHeight()) - this.scroll.value;
    }

    void goToPage(int i, boolean z) {
        int max = Math.max(0, Math.min(this.pages.size() - 1, i));
        if (max != this.page) {
            haptic(4);
        }
        this.page = max;
        if (z) {
            this.scroll.animateTo(max * pageHeight(), COL_IN_RESPONSE, COL_IN_SCALE);
        } else {
            this.scroll.snap(max * pageHeight());
        }
        invalidate();
    }

    List<Module> modules(int i) {
        return (i < 0 || i >= this.pages.size()) ? new ArrayList() : this.pages.get(i);
    }

    Module module(String str) {
        for (int i = 0; i < this.pages.size(); i++) {
            List<Module> list = this.pages.get(i);
            for (int i2 = 0; i2 < list.size(); i2++) {
                Module module = list.get(i2);
                if (module.id.equals(str)) {
                    return module;
                }
            }
        }
        return null;
    }

    Module moduleAt(float f, float f2) {
        float pageOffset = f2 - pageOffset(this.page);
        List<Module> modules = modules(this.page);
        for (int size = modules.size() - 1; size >= 0; size--) {
            Module module = modules.get(size);
            if (!module.hidden && !module.offGrid && module.bounds.contains(f, pageOffset)) {
                return module;
            }
        }
        return null;
    }

    float toPageY(int i, float f) {
        return f - pageOffset(i);
    }

    String pageGlyph(int i) {
        if (i == 0) {
            return "heart";
        }
        if (i < 0 || i >= this.pages.size()) {
            return "circle.fill";
        }
        List<Module> list = this.pages.get(i);
        int i2 = 0;
        while (true) {
            int i3 = i2;
            if (i3 < list.size()) {
                Module module = list.get(i3);
                if (module.info.pageGlyph != null) {
                    return module.info.pageGlyph;
                }
                i2 = i3 + 1;
            } else {
                return "circle.fill";
            }
        }
    }

    void open(Panel panel) {
        if (panel != null && !this.panels.contains(panel)) {
            try {
                this.panels.add(panel);
                panel.attach(this);
                disallowShade();
            } catch (Throwable th) {
                this.panels.remove(panel);
                XLog.e("open panel", th);
            }
            invalidate();
        }
    }

    void close(Panel panel) {
        if (panel != null && this.panels.contains(panel)) {
            panel.beginClose();
            invalidate();
        }
    }

    void closeAll() {
        Iterator it = new ArrayList(this.panels).iterator();
        while (it.hasNext()) {
            close((Panel) it.next());
        }
    }

    Panel topPanel() {
        for (int size = this.panels.size() - 1; size >= 0; size--) {
            if (!this.panels.get(size).closing) {
                return this.panels.get(size);
            }
        }
        return null;
    }

    boolean hasPanel() {
        return topPanel() != null;
    }

    private void removePanel(Panel panel) {
        this.panels.remove(panel);
        try {
            panel.detach(this);
        } catch (Throwable th) {
            XLog.e("panel closed", th);
        }
    }

    float expandedProgress() {
        float f = 0.0f;
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.panels.size()) {
                Panel panel = this.panels.get(i2);
                if (panel.kind == 1) {
                    f = Math.max(f, Style.clamp01(panel.restGone()));
                }
                i = i2 + 1;
            } else {
                return f;
            }
        }
    }

    boolean onBack() {
        Panel panel = topPanel();
        if (panel != null) {
            if (panel.onBack(this)) {
                return true;
            }
            close(panel);
            return true;
        }
        if (!this.editing) {
            return false;
        }
        setEditing(false);
        return true;
    }

    boolean isEditing() {
        return this.editing;
    }

    void setEditing(boolean z) {
        if (z != this.editing) {
            if (!z || !this.landscape) {
                this.editing = z;
                this.editT.animateTo(z ? 1.0f : 0.0f, z ? 0.3f : EDIT_OUT_RESPONSE, z ? EDIT_IN_DAMPING : 1.0f);
                long uptimeMillis = SystemClock.uptimeMillis();
                if (z) {
                    this.editPulseT0 = EDIT_PULSE_PEAK_MS + uptimeMillis;
                    this.editEnterMs = uptimeMillis;
                    this.editExitMs = 0L;
                } else {
                    this.editExitMs = uptimeMillis;
                }
                if (z) {
                    warmGlass();
                }
                endGesture(true);
                try {
                    FeatureEdit.onEditingChanged(this, z);
                } catch (Throwable th) {
                    XLog.e("edit changed", th);
                }
                invalidate();
            }
        }
    }

    float editPulse() {
        if (this.editing) {
            return (float) ((Math.cos(((SystemClock.uptimeMillis() - this.editPulseT0) / 1390.0d) * 6.283185307179586d) + 1.0d) / 2.0d);
        }
        return 0.0f;
    }

    float colExtraT() {
        if (!this.editing || this.landscape) {
            return 0.0f;
        }
        float clamp01 = Style.clamp01((SystemClock.uptimeMillis() - this.editEnterMs) / 220.0f);
        return (3.0f - (clamp01 * 2.0f)) * clamp01 * clamp01;
    }

    float editProgress() {
        return Style.clamp01(this.editT.value);
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        WindowInsets rootWindowInsets;
        try {
            if (isAttachedToWindow() && (rootWindowInsets = getRootWindowInsets()) != null) {
                Insets insetsIgnoringVisibility = rootWindowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                int i = rootWindowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars()).bottom;
                if (insetsIgnoringVisibility.left != this.safeInsets.left || insetsIgnoringVisibility.right != this.safeInsets.right || insetsIgnoringVisibility.top != this.safeInsets.top || insetsIgnoringVisibility.bottom != this.safeInsets.bottom || i != this.navBottom) {
                    requestLayout();
                }
            }
        } catch (Throwable th) {
            if (!this.insetsFailed) {
                this.insetsFailed = true;
                XLog.e("insets", th);
            }
        }
        try {
            return super.onApplyWindowInsets(windowInsets);
        } catch (Throwable th2) {
            return windowInsets;
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        layoutSafely(z, i, i2, i3, i4);
    }

    private void layoutSafely(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        try {
            measureScreen();
            int i5 = (this.landscape ? 1 : 0) + (this.tablet ? 2 : 0);
            boolean z2 = this.laidOrientation >= 0 && i5 != this.laidOrientation;
            boolean z3 = this.landscape && !(this.lift == this.laidLift && this.gridS == this.laidS && this.safeInsets.left == this.laidInsetL && this.safeInsets.right == this.laidInsetR && this.navBottom == this.laidNav);
            boolean z4 = (this.pt == this.laidPt && this.frameX == this.laidFrameX && this.frameY == this.laidFrameY && this.frameH == this.laidFrameH) ? false : true;
            if (z2 || this.laidOrientation < 0 || z3 || z4 || i3 - i != this.laidW || i4 - i2 != this.laidH) {
                if (z2) {
                    rotateBegin();
                }
                this.laidOrientation = i5;
                this.laidW = i3 - i;
                this.laidH = i4 - i2;
                this.scroll.snap(this.page * pageHeight());
                layoutModules();
                if (z2) {
                    rotateEnd();
                }
                if (z2 && this.shownFrames > 0) {
                    try {
                        CCHost.rotated();
                    } catch (Throwable th) {
                        XLog.e("rotated", th);
                    }
                }
            }
        } catch (Throwable th2) {
            if (!this.layoutFailed) {
                this.layoutFailed = true;
                XLog.e("layout", th2);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x0046  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0049 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void rotateBegin() {
        boolean z;
        this.orientationSerial++;
        if (this.paging) {
            this.paging = false;
            this.overPull = 0.0f;
        }
        try {
            endGesture(true);
        } catch (Throwable th) {
            XLog.e("rotation: gesture", th);
        }
        boolean z2 = this.editing;
        if (this.editing) {
            try {
                setEditing(false);
            } catch (Throwable th2) {
                XLog.e("rotation: edit mode", th2);
            }
        }
        this.editT.snap(0.0f);
        for (int size = this.panels.size() - 1; size >= 0; size--) {
            Panel panel = this.panels.get(size);
            if (!z2) {
                try {
                } catch (Throwable th3) {
                    z = false;
                }
                if (!panel.closing && panel.keepsOnRotation()) {
                    z = true;
                    if (z) {
                        removePanel(panel);
                    }
                }
            }
            z = false;
            if (z) {
            }
        }
        computeSpots();
    }

    private void rotateEnd() {
        for (int i = 0; i < this.pages.size(); i++) {
            List<Module> list = this.pages.get(i);
            for (int i2 = 0; i2 < list.size(); i2++) {
                Module module = list.get(i2);
                module.shape.set(module.bounds);
            }
        }
        for (int i3 = 0; i3 < this.panels.size(); i3++) {
            Panel panel = this.panels.get(i3);
            if (!panel.closing) {
                try {
                    panel.onOrientationChanged(this);
                } catch (Throwable th) {
                    XLog.e("panel rotation", th);
                }
            }
        }
        warmGlass();
        invalidate();
    }

    private void measureScreen() {
        int i;
        int i2;
        int i3;
        View rootView = getRootView();
        int width = (rootView == null || rootView.getWidth() <= 0) ? this.screenW : rootView.getWidth();
        int height = (rootView == null || rootView.getHeight() <= 0) ? this.screenH : rootView.getHeight();
        this.screenW = width;
        this.screenH = height;
        try {
            float f = getResources().getDisplayMetrics().density;
            if (f > 0.0f) {
                this.density = f;
            }
        } catch (Throwable th) {
        }
        getLocationOnScreen(this.loc);
        this.originX = this.loc[0] - getTranslationX();
        this.originY = this.loc[1] - getTranslationY();
        WindowInsets rootWindowInsets = getRootWindowInsets();
        if (rootWindowInsets != null) {
            this.statusInset = rootWindowInsets.getInsets(WindowInsets.Type.statusBars()).top;
            DisplayCutout displayCutout = rootWindowInsets.getDisplayCutout();
            this.cutout.setEmpty();
            if (displayCutout != null) {
                int i4 = 0;
                int i5 = 0;
                i3 = 0;
                for (Rect rect : displayCutout.getBoundingRects()) {
                    if (rect.top <= 0) {
                        i3 = rect.left;
                        i5 = rect.right;
                        i4 = rect.bottom;
                        this.cutout.set(rect);
                        this.cutout.offset(-Math.round(this.originX), -Math.round(this.originY));
                    }
                    i4 = i4;
                }
                i = i4;
                i2 = i5;
            } else {
                i = 0;
                i2 = 0;
                i3 = 0;
            }
            try {
                Insets insetsIgnoringVisibility = rootWindowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                this.safeInsets.set(insetsIgnoringVisibility.left, insetsIgnoringVisibility.top, insetsIgnoringVisibility.right, insetsIgnoringVisibility.bottom);
                this.navBottom = rootWindowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars()).bottom;
            } catch (Throwable th2) {
                if (!this.insetsFailed) {
                    this.insetsFailed = true;
                    XLog.e("insets", th2);
                }
            }
        } else {
            i = 0;
            i2 = 0;
            i3 = 0;
        }
        applyFit(width, height, this.navBottom, this.safeInsets.right, i3, i2, i);
        if (this.glass != null) {
            this.glass.setPointScale(this.pt);
        }
        Backdrop.setPointScale(this.pt);
        SystemBlur.setPointScale(this.pt);
        landGeometry();
        if (!this.hostSizeLogged && getWidth() > 0 && getHeight() > 0) {
            if (getWidth() < width - 1 || getHeight() < height - 1) {
                this.hostSizeLogged = true;
                XLog.i("host " + getWidth() + "x" + getHeight() + " at " + Math.round(this.originX) + "," + Math.round(this.originY) + " on a " + width + "x" + height + " screen: the Control Center is clipped to it");
            }
        }
    }

    private void applyFit(int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        this.fit.fit(i, i2, this.density, i3, i4, i5, i6, i7);
        this.pt = this.fit.pt;
        this.frameX = this.fit.frameX;
        this.frameY = this.fit.frameY;
        this.frameW = this.fit.frameW;
        this.frameH = this.fit.frameH;
        this.tablet = this.fit.tablet;
        this.landscape = this.fit.landscape;
        this.wide = this.fit.wide;
        this.wideColumnX = this.fit.columnX;
    }

    private void landGeometry() {
        if (!this.landscape) {
            this.lift = 0.0f;
            this.gridS = 1.0f;
            return;
        }
        float f = this.screenW / this.pt;
        float f2 = this.screenH / this.pt;
        float max = Math.max(L_BOTTOM, (this.navBottom / this.pt) + 8.0f);
        this.lift = Math.max(0.0f, Math.min(L_MAX_LIFT, max - L_BOTTOM));
        float min = Math.min(Math.min(1.0f, ((f2 - max) - (L_ROW1 - this.lift)) / L_GRID_H), (f - (2.0f * (Math.max(this.safeInsets.left, this.safeInsets.right) / this.pt))) / L_GRID_W_ZONES);
        float f3 = min <= 0.9995f ? min : 1.0f;
        if (f3 < JOIN_MIN_ALPHA) {
            f3 = 0.5f;
        }
        this.gridS = f3;
    }

    private void layoutModules() {
        bumpSerial(2);
        this.statusTwo = StatusRow.twoLines(Controls.now);
        this.laidEdit = this.editT.value;
        this.laidLift = this.lift;
        this.laidS = this.gridS;
        this.laidInsetL = this.safeInsets.left;
        this.laidInsetR = this.safeInsets.right;
        this.laidNav = this.navBottom;
        this.laidPt = this.pt;
        this.laidFrameX = this.frameX;
        this.laidFrameY = this.frameY;
        this.laidFrameH = this.frameH;
        boolean z = this.landscape;
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= this.pages.size()) {
                break;
            }
            List<Module> list = this.pages.get(i2);
            int i3 = 0;
            while (true) {
                int i4 = i3;
                if (i4 < list.size()) {
                    Module module = list.get(i4);
                    Layout.Spot spot = module.spot;
                    if (!z) {
                        module.dcol = module.col;
                        module.drow = module.row;
                        module.dw = module.w;
                        module.dh = module.h;
                        module.landFull = false;
                        module.offGrid = false;
                    } else if (spot != null) {
                        module.dcol = spot.col;
                        module.drow = spot.row;
                        module.dw = spot.w;
                        module.dh = spot.h;
                        module.landFull = spot.full;
                        module.offGrid = spot.hidden;
                    } else {
                        module.offGrid = true;
                        module.landFull = false;
                    }
                    if (module.offGrid) {
                        module.bounds.setEmpty();
                        module.shape.setEmpty();
                    } else {
                        cellRect(module.dcol, module.drow, module.dw, module.dh, module.bounds);
                        try {
                            module.layout(this);
                        } catch (Throwable th) {
                            if (!module.layoutLogged) {
                                module.layoutLogged = true;
                                XLog.e("module layout " + module.id, th);
                            }
                        }
                    }
                    i3 = i4 + 1;
                }
            }
            i = i2 + 1;
        }
        if (z) {
            this.plusR.setEmpty();
            this.powerR.setEmpty();
        } else {
            float f = CHROME_D * this.pt;
            this.plusR.set(sx(PLUS_X) - (f / 2.0f), sy(CHROME_Y) - (f / 2.0f), sx(PLUS_X) + (f / 2.0f), sy(CHROME_Y) + (f / 2.0f));
            this.powerR.set(sx(POWER_X) - (f / 2.0f), sy(CHROME_Y) - (f / 2.0f), sx(POWER_X) + (f / 2.0f), (f / 2.0f) + sy(CHROME_Y));
        }
        int i5 = 0;
        while (true) {
            int i6 = i5;
            if (i6 < this.panels.size()) {
                Panel panel = this.panels.get(i6);
                if (!panel.closing) {
                    try {
                        panel.relayout(this);
                    } catch (Throwable th2) {
                        XLog.e("panel layout", th2);
                    }
                }
                i5 = i6 + 1;
            } else {
                scheduleHidden();
                return;
            }
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        try {
            drawSafely(canvas);
        } catch (Throwable th) {
            if (!this.drawFailed) {
                this.drawFailed = true;
                XLog.e("draw", th);
            }
        }
    }

    private static long frameTime() {
        try {
            return Choreographer.getInstance().getFrameTimeNanos();
        } catch (Throwable th) {
            return System.nanoTime();
        }
    }

    private void frameDone(long j) {
        if (this.frameNs != 0) {
            long uptimeMillis = SystemClock.uptimeMillis();
            if (this.frameMotion && this.epKind == 0) {
                beginEpisode(uptimeMillis);
            }
            if (this.epKind != 0) {
                int i = this.epFrames;
                this.epFrames = i + 1;
                if (i == 0) {
                    this.epFirstNs = this.frameNs;
                } else {
                    long j2 = this.frameNs - this.epPrevNs;
                    if (j2 > 0 && j2 < 250000000) {
                        if (j2 > this.epMaxGapNs) {
                            this.epMaxGapNs = j2;
                        }
                        if (j2 > 12500000) {
                            this.epOver12++;
                        }
                        if (j2 > 25000000) {
                            this.epOver25++;
                        }
                    }
                }
                this.epPrevNs = this.frameNs;
                if (i < 5) {
                    this.epAtNs[i] = this.frameNs;
                    this.epDrawMs[i] = (System.nanoTime() - j) / 1000000.0f;
                }
                if (this.frameMotion && this.frameHeld) {
                    this.epHeld = true;
                }
                if (this.frameMotion && this.frameRecWhy >= 0) {
                    this.epRecords++;
                    int[] iArr = this.epWhy;
                    int i2 = this.frameRecWhy;
                    iArr[i2] = iArr[i2] + 1;
                    if (this.frameRecNs > this.epRecMaxNs) {
                        this.epRecMaxNs = this.frameRecNs;
                    }
                }
                if (this.frameRest) {
                    endEpisode(uptimeMillis, false);
                }
            }
            this.wasRest = this.frameRest;
            this.lastDrawAt = uptimeMillis;
        }
    }

    private void beginEpisode(long j) {
        this.epKind = this.wasRest ? 2 : 1;
        this.epFrames = 0;
        this.epMaxGapNs = 0L;
        this.epOver12 = 0;
        this.epOver25 = 0;
        this.epRecords = 0;
        Arrays.fill(this.epWhy, 0);
        this.epRecMaxNs = 0L;
        this.epHeld = false;
        this.epClosedMs = this.lastDrawAt == 0 ? -1L : j - this.lastDrawAt;
        this.epReadyWhy = this.frameRecWhy >= 0 ? this.frameRecWhy : this.frameDirtyWhy;
        this.epReadyMode = this.frameRecModeBefore;
        this.epReadyAgoMs = this.frameRecAtBefore != 0 ? j - this.frameRecAtBefore : -1L;
        this.epLiquid = this.glassSnap != null && this.liquidT >= 1.0f;
        this.epAged = Backdrop.aged(this.glassSnap);
        this.epMode = this.bdMode;
        this.epCaptures = Backdrop.captures();
        this.epRows = this.frameRows;
    }

    private void endEpisode(long j, boolean z) {
        long j2;
        String str;
        String str2;
        int i = this.epKind;
        this.epKind = 0;
        if (this.epFrames != 0) {
            boolean z2 = i == 1;
            boolean z3 = z2 && (this.epClosedMs < 0 || this.epClosedMs >= 10000);
            if (z2) {
                j2 = z3 ? saidCold : saidWarm;
            } else {
                j2 = saidClose;
            }
            if (j - j2 >= 60000) {
                if (!z2) {
                    saidClose = j;
                } else if (z3) {
                    saidCold = j;
                } else {
                    saidWarm = j;
                }
                StringBuilder sb = new StringBuilder(480);
                if (z2) {
                    sb.append("open (").append(z3 ? "cold" : "warm").append(", closed ");
                    if (this.epClosedMs < 0) {
                        sb.append("since attach");
                    } else if (this.epClosedMs >= 10000) {
                        sb.append(this.epClosedMs / 1000).append(" s");
                    } else {
                        sb.append(this.epClosedMs).append(" ms");
                    }
                    if (z) {
                        sb.append(", closed again before it was open");
                    }
                } else {
                    sb.append("close (").append(z ? "closed" : "back to open");
                }
                sb.append("; content ");
                if (this.epReadyWhy < 0) {
                    StringBuilder append = sb.append("ready (recorded ");
                    if (this.epReadyMode == 0) {
                        str2 = "while hidden";
                    } else {
                        str2 = this.epReadyMode == 2 ? "at rest" : "in a motion";
                    }
                    append.append(str2);
                    if (this.epReadyAgoMs >= 0) {
                        sb.append(' ').append(this.epReadyAgoMs).append(" ms before");
                    }
                    sb.append(')');
                } else {
                    sb.append("not ready (").append(REC_NAMES[this.epReadyWhy]).append(')');
                }
                sb.append("; backdrop ").append(SystemBlur.name(this.epMode)).append(", captures ").append(Backdrop.captures() - this.epCaptures).append("; glass ");
                if (this.epMode != 2) {
                    if (liveGlass()) {
                        str = this.epMode == 1 ? "solid" : "live";
                    } else {
                        str = "flat";
                    }
                    sb.append(str);
                } else {
                    sb.append(this.epLiquid ? "liquid" : "flat").append((this.epLiquid && this.epAged) ? " (kept capture)" : "");
                }
                sb.append("; motion ").append(this.epRows ? "iOS (rows)" : "simple");
                sb.append("): ").append(this.epFrames).append(" frames over ");
                ms(sb, this.epPrevNs - this.epFirstNs);
                sb.append(" ms, longest gap ");
                ms(sb, this.epMaxGapNs);
                sb.append(" ms, ").append(this.epOver12).append(" gaps over 12.5 ms, ").append(this.epOver25).append(" over 25 ms; first frames drawn in ");
                int min = Math.min(this.epFrames, 5);
                for (int i2 = 0; i2 < min; i2++) {
                    if (i2 > 0) {
                        sb.append(", ");
                    }
                    sb.append(Math.round(this.epDrawMs[i2] * 10.0f) / 10.0f);
                }
                sb.append(" ms");
                if (min > 1) {
                    sb.append(", ");
                    for (int i3 = 1; i3 < min; i3++) {
                        if (i3 > 1) {
                            sb.append(", ");
                        }
                        ms(sb, this.epAtNs[i3] - this.epAtNs[i3 - 1]);
                    }
                    sb.append(" ms apart");
                }
                sb.append("; content recorded in the motion ").append(this.epRecords);
                appendWhy(sb, this.epWhy, this.epRecords, this.epRecMaxNs);
                if (this.epHeld) {
                    sb.append(", Controls or a refresh held for rest");
                }
                if (this.pullMs >= 0 && (!z2 ? this.pullDir < 0 : this.pullDir > 0)) {
                    sb.append("; One UI's pull ").append(z2 ? "0 -> 1" : "1 -> 0").append(" in ").append(this.pullMs).append(" ms, ").append(this.pullUpdates).append(" updates, finger ").append(this.pullFinger ? "on" : "up");
                }
                XLog.debug(sb.toString());
            }
        }
    }

    private static void ms(StringBuilder sb, long j) {
        if (j < 0) {
            j = 0;
        }
        long j2 = (50000 + j) / 100000;
        sb.append(j2 / 10).append('.').append(j2 % 10);
    }

    private void drawSafely(Canvas canvas) {
        boolean z;
        int i;
        boolean z2;
        int width = getWidth();
        if (width > 0) {
            if (this.notifMode) {
                this.lastFrame = 0L;
                drawNotifBand(canvas);
                return;
            }
            long frameTime = frameTime();
            float max = this.lastFrame == 0 ? 0.008333334f : Math.max(0.001f, Math.min(0.06666667f, (frameTime - this.lastFrame) / 1.0E9f));
            this.lastFrame = frameTime;
            this.shownFrames++;
            getLocationOnScreen(this.loc);
            float translationX = this.loc[0] - getTranslationX();
            float translationY = this.loc[1] - getTranslationY();
            if (translationX != this.originX || translationY != this.originY) {
                this.originX = translationX;
                this.originY = translationY;
                layoutModules();
            }
            boolean step = false | this.editT.step(max);
            if (Math.abs(this.editT.value - this.laidEdit) > 1.0E-4f) {
                layoutModules();
            }
            boolean z3 = this.editing || (this.editExitMs != 0 && SystemClock.uptimeMillis() - this.editExitMs < EDIT_CHROME_DELAY_MS);
            this.editChrome.animateTo(z3 ? 1.0f : 0.0f, z3 ? 0.05f : EDIT_CHROME_IN, 1.0f);
            boolean step2 = ((!z3 || this.editing) ? this.editChrome.step(max) | step : true) | this.scroll.step(max) | stepSwipe(max) | stepProgress(frameTime);
            if (this.expansion <= 0.0f || this.prog <= 0.0f) {
                this.openShowNs = 0L;
            } else if (this.openShowNs == 0) {
                this.openShowNs = this.prog >= 0.99f ? frameTime - OPEN_TIMED_NS : frameTime;
            }
            boolean z4 = (this.openShowNs == 0 || frameTime - this.openShowNs >= OPEN_TIMED_NS) ? step2 : true;
            boolean rowsWanted = rowsWanted();
            boolean stepRows = z4 | stepRows(frameTime, rowsWanted);
            float f = this.prog;
            boolean z5 = f >= 1.0f && !(rowsWanted && !this.rowsSettled);
            motionNow = !z5 && this.expansion > 0.0f;
            float max2 = Math.max(this.slide, Style.clamp01((this.swipe.value * this.swipeSign) / Math.max(1.0f, width)));
            float f2 = this.swipe.value + (this.slide * width * this.swipeSign);
            this.moduleAlpha = openAlpha(openSeconds(frameTime), f) * (1.0f - max2);
            float expandedProgress = expandedProgress();
            float pageShare = pageShare();
            float easeOut = Style.easeOut(f / 0.3f);
            float clamp01 = Style.clamp01(easeOut / COL_IN_RESPONSE) * pageShare;
            float clamp012 = Style.clamp01((easeOut - 0.3f) / 0.7f) * pageShare;
            float easeOut2 = Style.easeOut(f / DIM_END) * pageShare;
            float clamp013 = Style.clamp01(f / 0.3f) * pageShare;
            followMode();
            if (this.bdMode != 2) {
                if (this.glass != null) {
                    this.glass.beginFrame(this);
                }
                float f3 = (this.bdMode == 0 ? JOIN_MIN_ALPHA : 0.86f) * easeOut2;
                if (f3 > ROW_SETTLE) {
                    this.dimPaint.setColor(-16777216);
                    this.dimPaint.setAlpha(Math.round(Math.min(1.0f, f3) * 255.0f));
                    canvas.drawRect(0.0f, 0.0f, width, getHeight(), this.dimPaint);
                }
                z = stepRows;
            } else {
                Backdrop.Snapshot usable = this.backdrop.usable();
                if (this.glass != null) {
                    boolean glassInput = glassInput(usable, z5 ? 0 : 1) | stepRows;
                    this.glass.beginFrame(this);
                    z = glassInput;
                } else {
                    z = stepRows;
                }
                float appear = this.backdrop.appear();
                if (appear < 1.0f && clamp013 > 0.0f) {
                    this.scrim.setColor(SCRIM);
                    this.scrim.setAlpha(Math.round((1.0f - appear) * clamp013 * Color.alpha(SCRIM)));
                    canvas.drawRect(0.0f, 0.0f, width, getHeight(), this.scrim);
                }
                if (this.tablet) {
                    this.backdrop.drawBand(canvas, clamp01, clamp012, easeOut2, sx(0.0f), T_BAND_FEATHER * this.pt, true);
                } else {
                    this.backdrop.drawBackground(canvas, clamp01, clamp012, easeOut2);
                }
            }
            updateEdge(z5, max2);
            this.pivotX = this.swipeSign > 0.0f ? gridRight() : gridLeft();
            this.pivotY = gridRestTop();
            if (!rowsWanted || z5) {
                i = -1;
            } else {
                i = drawRowsLayer(canvas, f >= 1.0f, f2, max2, max, frameTime, expandedProgress);
            }
            if (i >= 0) {
                z2 = (i > 0) | z;
            } else {
                boolean drawContentLayer = drawContentLayer(canvas, z5, this.moduleAlpha, 1.0f + (0.0f * f), f2, (-25.0f) * this.pt * (1.0f - f), max, frameTime, expandedProgress) | z;
                this.lastDrawnContent = true;
                z2 = drawContentLayer;
            }
            boolean z6 = false;
            if (this.glass != null) {
                this.glass.setCover(this.panels.isEmpty() ? 0 : 1);
            }
            int i2 = 0;
            while (true) {
                int i3 = i2;
                if (i3 >= this.panels.size()) {
                    break;
                }
                Panel panel = this.panels.get(i3);
                try {
                    z6 |= panel.step(this, max);
                    if (panel.closing && panel.closed()) {
                        removePanel(panel);
                        z6 = true;
                        i3--;
                    } else {
                        panel.draw(canvas, this, this.moduleAlpha);
                    }
                } catch (Throwable th) {
                    XLog.e("panel", th);
                    if (this.panels.remove(panel)) {
                        i3--;
                        try {
                            panel.detach(this);
                        } catch (Throwable th2) {
                        }
                    }
                }
                i2 = i3 + 1;
            }
            if (this.glass != null) {
                this.glass.setCover(0);
            }
            this.panelsMoved = z6;
            boolean z7 = z2 | z6;
            SystemBlur.update(true);
            if (z7) {
                boostFrameRate(true);
                postInvalidateOnAnimation();
                return;
            }
            boostFrameRate(false);
            this.lastFrame = 0L;
            if (!z5 || !rowsWanted || this.expansion <= 0.0f) {
                return;
            }
            scheduleRowsIdle();
        }
    }

    private boolean drawContentLayer(Canvas canvas, boolean z, float f, float f2, float f3, float f4, float f5, long j, float f6) {
        if (!this.nodeFailed && canvas.isHardwareAccelerated()) {
            try {
                RenderNode node = node();
                boolean z2 = false;
                boolean z3 = false;
                if (!z) {
                    int recordWhy = recordWhy(node, f6, true);
                    if (recordWhy >= 0 && f > 0.001f) {
                        long j2 = (j - this.recAtNs) / 1000000;
                        if (recordWhy == 8 || j2 >= RECORD_GAP_MS) {
                            record(node, 1, recordWhy, this.recAtNs == 0 ? f5 : Math.max(0.001f, Math.min(0.06666667f, (j - this.recAtNs) / 1.0E9f)), j, f6, f3);
                            z2 = true;
                            if (this.recAnim) {
                                recordAfter(RECORD_GAP_MS);
                            }
                        } else {
                            recordAfter(RECORD_GAP_MS - Math.max(0L, j2));
                        }
                    }
                } else if (f > 0.001f) {
                    record(node, 2, -1, f5, j, f6, f3);
                    z2 = true;
                    z3 = this.recAnim;
                }
                if (f > 0.001f && node.hasDisplayList()) {
                    node.setPivotX(this.pivotX);
                    node.setPivotY(this.pivotY);
                    node.setScaleX(f2);
                    node.setScaleY(f2);
                    node.setTranslationX(f3);
                    node.setTranslationY(f4);
                    node.setAlpha(Math.min(1.0f, f));
                    canvas.drawRenderNode(node);
                }
                if (z2 || this.glass == null || this.restSlotEnd < 0) {
                    return z3;
                }
                this.glass.seek(this.restSlotEnd);
                return z3;
            } catch (Throwable th) {
                failNode("content node", th);
            }
        }
        if (f <= 0.001f) {
            return false;
        }
        int save = canvas.save();
        try {
            canvas.translate(f3, f4);
            canvas.scale(f2, f2, this.pivotX, this.pivotY);
            return drawContent(canvas, f, f2, f3 + (this.pivotX * (1.0f - f2)), f4 + (this.pivotY * (1.0f - f2)), f5, j, f6);
        } finally {
            canvas.restoreToCount(save);
            setGlassTransform(1.0f, 1.0f, 0.0f, 0.0f);
        }
    }

    private RenderNode node() {
        RenderNode renderNode = this.contentNode;
        if (renderNode == null) {
            RenderNode renderNode2 = new RenderNode("ControlCenterContent");
            renderNode2.setHasOverlappingRendering(false);
            renderNode2.setClipToBounds(false);
            this.contentNode = renderNode2;
            return renderNode2;
        }
        return renderNode;
    }

    private void failNode(String str, Throwable th) {
        if (!this.nodeFailed) {
            XLog.e(str + ": drawn directly from now on", th);
        }
        this.nodeFailed = true;
        try {
            if (this.contentNode != null) {
                this.contentNode.discardDisplayList();
            }
        } catch (Throwable th2) {
        }
    }

    static void setIosMotion(boolean z) {
        iosMotion = z;
    }

    static boolean iosMotion() {
        return iosMotion;
    }

    static void setEdgeRefract(boolean z) {
        edgeRefract = z;
    }

    static boolean edgeRefractOn() {
        return edgeRefract;
    }

    private void updateEdge(boolean z, float f) {
        float f2 = 0.0f;
        if (this.glass != null) {
            if (this.bdMode == 0 && edgeRefract) {
                if (this.glass.hasEdgeBackdrop() && getDisplay() != null && getDisplay().getRotation() != this.edgeCapRot) {
                    dropEdge("rotated");
                }
                boolean z2 = z && f < ROW_SETTLE && shown() && !inMotion();
                if (z2 && !this.edgeArmed) {
                    this.edgeArmed = true;
                    removeCallbacks(this.edgeCapture);
                    postDelayed(this.edgeCapture, 150L);
                }
                Glass glass = this.glass;
                if (z2 && this.glass.hasEdgeBackdrop()) {
                    f2 = 1.0f;
                }
                glass.setEdgeStrength(f2);
                return;
            }
            this.glass.setEdgeStrength(0.0f);
            if (this.edgeArmed || this.glass.hasEdgeBackdrop()) {
                dropEdge("not system / off");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void edgeCaptureNow() {
        try {
            if (edgeRefract && this.bdMode == 0 && shown() && !inMotion() && this.prog >= 1.0f) {
                Backdrop.requestEdge(this, "edge refraction");
            }
        } catch (Throwable th) {
            XLog.e("edge capture", th);
        }
    }

    private void dropEdge(String str) {
        try {
            this.edgeArmed = false;
            this.edgeCapRot = -1;
            removeCallbacks(this.edgeCapture);
            if (this.glass != null) {
                this.glass.setEdgeStrength(0.0f);
                this.glass.clearEdgeBackdrop();
            }
            Backdrop.dropEdge(str);
        } catch (Throwable th) {
            XLog.e("edge drop", th);
        }
    }

    @Override // dev.flexy.controlcenter.Backdrop.EdgeListener
    public void onEdge(Backdrop.Snapshot snapshot) {
        try {
            if (this.glass != null) {
                if (snapshot == null || snapshot.blurred == null) {
                    this.glass.setEdgeStrength(0.0f);
                    this.glass.clearEdgeBackdrop();
                    invalidate();
                } else if (this.bdMode == 0 && edgeRefract && isAttachedToWindow() && getDisplay() != null && snapshot.rotation == getDisplay().getRotation() && shown() && !inMotion() && this.prog >= 1.0f) {
                    this.edgeRect.set(0.0f, 0.0f, snapshot.screenW, snapshot.screenH);
                    this.glass.setEdgeBackdrop(snapshot.blurred, this.edgeRect);
                    this.edgeCapRot = snapshot.rotation;
                    bumpSerial(4);
                    invalidate();
                }
            }
        } catch (Throwable th) {
            XLog.e("edge backdrop", th);
        }
    }

    private float openSeconds(long j) {
        if (this.openShowNs == 0) {
            return 0.0f;
        }
        return Math.max(0.0f, (j - this.openShowNs) / 1.0E9f);
    }

    private static float fadeQ(float f) {
        return Style.clamp01((f - (-0.2f)) / 1.0f);
    }

    private static float openAlpha(float f, float f2) {
        float clamp01 = Style.clamp01((1.0f - ((float) Math.exp((-(FADE_LEAD + f)) / FADE_TAU))) * FADE_GAIN);
        return 1.0E9f * f >= 4.5E8f ? Math.min(clamp01, Style.clamp01(f2 / 0.8f)) : Math.min(clamp01, fadeQ(f2));
    }

    private boolean rowsWanted() {
        if (!iosMotion || this.rowsFailed || this.nodeFailed || this.editing || this.editT.value > 0.0f) {
            return false;
        }
        try {
            return ValueAnimator.areAnimatorsEnabled();
        } catch (Throwable th) {
            return true;
        }
    }

    private boolean stepRows(long j, boolean z) {
        boolean z2;
        boolean z3;
        float f;
        float f2 = this.rowsAt == 0 ? 0.008333334f : (j - this.rowsAt) / 1.0E9f;
        this.rowsAt = j;
        if (!z || this.expansion <= 0.0f) {
            for (int i = 0; i < 9; i++) {
                this.rowX[i] = this.prog;
                this.rowV[i] = 0.0f;
            }
            this.stretch = 0.0f;
            this.stretchV = 0.0f;
            this.rowsTracked = this.tracking;
            this.rowsSettled = true;
            return false;
        }
        if (f2 > 0.05f || f2 <= 0.0f) {
            f2 = 0.008333334f;
        }
        int max = Math.max(1, Math.min(8, gridRows()));
        float f3 = this.presentedF;
        boolean z4 = true;
        if (this.tracking) {
            float exp = 1.0f - ((float) Math.exp((-f2) / CATCH_TAU));
            boolean z5 = false;
            int i2 = 0;
            z2 = true;
            z3 = false;
            while (i2 <= max) {
                int i3 = i2 < max ? i2 : 8;
                float f4 = this.rowX[i3];
                if (!this.rowsCatch || Math.abs(this.prog - f4) < ROW_SETTLE) {
                    f = this.prog;
                } else {
                    f = f4 + ((this.prog - f4) * exp);
                    z3 = true;
                    z5 = true;
                }
                this.rowX[i3] = f;
                this.rowV[i3] = (f != this.prog || this.prog < 1.0f) ? this.progV : 0.0f;
                i2++;
                z2 = (f != 1.0f || this.prog < 1.0f) ? false : z2;
            }
            this.rowsCatch = z5;
        } else {
            this.rowsCatch = false;
            if (this.rowsTracked) {
                float min = Math.min(1.0f, Math.max(0.0f, this.rowV[0]) * ROW_DROP * STRETCH_KICK);
                if (min > this.stretchV) {
                    this.stretchV = min;
                }
            }
            int i4 = 0;
            boolean z6 = false;
            while (i4 <= max) {
                int i5 = i4 < max ? i4 : 8;
                boolean z7 = i5 == 8;
                float f5 = 6.2831855f / (z7 ? 0.4f : (((z7 || max <= 1) ? 0.0f : i5 / (max - 1)) * 0.0f) + ROW_RESPONSE);
                float f6 = (z7 ? 0.7f : 0.7f) * f5;
                float f7 = f5 * (z7 ? STATUS_DAMPED : ROW_DAMPED);
                float f8 = this.rowX[i5] - f3;
                float f9 = this.rowV[i5];
                float exp2 = (float) Math.exp((-f6) * f2);
                float cos = (float) Math.cos(f7 * f2);
                float sin = (float) Math.sin(f7 * f2);
                float f10 = (((f8 * cos) + ((((f6 * f8) + f9) / f7) * sin)) * exp2) + f3;
                float f11 = ((cos * f9) - (((((f5 * f5) * f8) + (f6 * f9)) / f7) * sin)) * exp2;
                if (f3 < 1.0f && f10 > f3) {
                    if (f11 > 0.0f) {
                        f11 = 0.0f;
                        f10 = f3;
                    } else {
                        f10 = f3;
                    }
                }
                if (f3 >= 1.0f && Math.abs(f10 - 1.0f) < ROW_SETTLE && Math.abs(f11) < ROW_SETTLE_V) {
                    f10 = 1.0f;
                    f11 = 0.0f;
                } else {
                    z4 = false;
                    if (Math.abs(f10 - f3) > 5.0E-4f || Math.abs(f11) > 0.005f) {
                        z6 = true;
                    }
                }
                this.rowX[i5] = f10;
                this.rowV[i5] = f11;
                i4++;
            }
            z2 = z4;
            z3 = z6;
        }
        this.rowsTracked = this.tracking;
        if (this.stretch != 0.0f || this.stretchV != 0.0f) {
            float f12 = 0.7f * 8.607103f;
            float f13 = STRETCH_DAMPED * 8.607103f;
            float f14 = this.stretch;
            float f15 = this.stretchV;
            float exp3 = (float) Math.exp((-f12) * f2);
            float cos2 = (float) Math.cos(f13 * f2);
            float sin2 = (float) Math.sin(f2 * f13);
            this.stretch = ((f14 * cos2) + ((((f12 * f14) + f15) / f13) * sin2)) * exp3;
            this.stretchV = ((cos2 * f15) - (sin2 * ((((8.607103f * 8.607103f) * f14) + (f12 * f15)) / f13))) * exp3;
            if (Math.abs(this.stretch) < STRETCH_SETTLE && Math.abs(this.stretchV) < STRETCH_SETTLE_V) {
                this.stretch = 0.0f;
                this.stretchV = 0.0f;
            } else {
                z2 = false;
                z3 = true;
            }
        }
        for (int i6 = max; i6 < 8; i6++) {
            this.rowX[i6] = this.rowX[max - 1];
            this.rowV[i6] = 0.0f;
        }
        this.rowsSettled = z2;
        return z3;
    }

    private float rowQ(int i, int i2) {
        if (i >= 8) {
            return this.rowX[0];
        }
        int min = Math.min(i, i2 - 1);
        float f = i2 > 1 ? min / (i2 - 1) : 0.0f;
        float f2 = this.rowX[min];
        return f2 - (f * (0.0f * (1.0f - f2)));
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x02f0  */
    /* JADX WARN: Removed duplicated region for block: B:102:0x02fa A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00e0  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0106  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0119 A[Catch: Throwable -> 0x01dc, TryCatch #1 {Throwable -> 0x01dc, blocks: (B:9:0x0017, B:14:0x004d, B:15:0x0057, B:19:0x0063, B:23:0x006b, B:24:0x007b, B:26:0x0088, B:30:0x009c, B:37:0x0156, B:38:0x00b6, B:41:0x00c2, B:46:0x00da, B:50:0x00e7, B:53:0x0109, B:56:0x0119, B:60:0x016b, B:62:0x0175, B:63:0x01cc, B:69:0x01ed, B:73:0x0206, B:65:0x012e, B:78:0x025b, B:80:0x0261, B:82:0x0299, B:86:0x02cc, B:89:0x02f4, B:90:0x02f9, B:94:0x02d3, B:96:0x02d9, B:98:0x02e3, B:103:0x014d, B:105:0x0132, B:85:0x02be), top: B:8:0x0017, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0261 A[Catch: Throwable -> 0x01dc, TryCatch #1 {Throwable -> 0x01dc, blocks: (B:9:0x0017, B:14:0x004d, B:15:0x0057, B:19:0x0063, B:23:0x006b, B:24:0x007b, B:26:0x0088, B:30:0x009c, B:37:0x0156, B:38:0x00b6, B:41:0x00c2, B:46:0x00da, B:50:0x00e7, B:53:0x0109, B:56:0x0119, B:60:0x016b, B:62:0x0175, B:63:0x01cc, B:69:0x01ed, B:73:0x0206, B:65:0x012e, B:78:0x025b, B:80:0x0261, B:82:0x0299, B:86:0x02cc, B:89:0x02f4, B:90:0x02f9, B:94:0x02d3, B:96:0x02d9, B:98:0x02e3, B:103:0x014d, B:105:0x0132, B:85:0x02be), top: B:8:0x0017, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:92:0x0167  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x02d3 A[Catch: Throwable -> 0x01dc, TryCatch #1 {Throwable -> 0x01dc, blocks: (B:9:0x0017, B:14:0x004d, B:15:0x0057, B:19:0x0063, B:23:0x006b, B:24:0x007b, B:26:0x0088, B:30:0x009c, B:37:0x0156, B:38:0x00b6, B:41:0x00c2, B:46:0x00da, B:50:0x00e7, B:53:0x0109, B:56:0x0119, B:60:0x016b, B:62:0x0175, B:63:0x01cc, B:69:0x01ed, B:73:0x0206, B:65:0x012e, B:78:0x025b, B:80:0x0261, B:82:0x0299, B:86:0x02cc, B:89:0x02f4, B:90:0x02f9, B:94:0x02d3, B:96:0x02d9, B:98:0x02e3, B:103:0x014d, B:105:0x0132, B:85:0x02be), top: B:8:0x0017, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private int drawRowsLayer(Canvas canvas, boolean z, float f, float f2, float f3, long j, float f4) {
        boolean z2;
        int i;
        boolean z3;
        float openAlpha;
        if (this.rowsFailed || this.nodeFailed || !canvas.isHardwareAccelerated()) {
            return -1;
        }
        try {
            int max = Math.max(1, Math.min(8, gridRows()));
            float openSeconds = openSeconds(j);
            float f5 = 1.0f - f2;
            float exp = 1.0f - (0.7f * ((float) Math.exp((-openSeconds) / CHROME_FADE_TAU)));
            float f6 = 0.0f;
            int i2 = 0;
            while (i2 < 11) {
                if (i2 < 8) {
                    openAlpha = openAlpha(openSeconds, rowQ(i2, max));
                } else if (i2 == 8) {
                    openAlpha = Math.min(exp, fadeQ(this.rowX[0]));
                } else {
                    openAlpha = openAlpha(openSeconds, this.rowX[8]);
                }
                float f7 = openAlpha * f5;
                this.rowA[i2] = f7;
                if (f7 <= f6) {
                    f7 = f6;
                }
                i2++;
                f6 = f7;
            }
            boolean z4 = false;
            int rowsWhy = rowsWhy(f4, 2);
            if (rowsWhy >= 0 && f6 > 0.001f) {
                long j2 = (j - this.rowRecAtNs) / 1000000;
                if (rowsWhy == 8 || rowsWhy == REC_BEHIND || z || j2 >= RECORD_GAP_MS) {
                    recordRows(1, rowsWhy, this.rowRecAtNs == 0 ? f3 : Math.max(0.001f, Math.min(0.06666667f, (j - this.rowRecAtNs) / 1.0E9f)), j, f4, f);
                    if (this.rowRecAnim) {
                        if (z) {
                            z3 = true;
                            z4 = z3;
                            z2 = true;
                            if (this.rowsValid && f6 > 0.001f) {
                                this.lastDrawnContent = false;
                                float f8 = this.stretch;
                                float gridLeft = (gridLeft() + gridRight()) / 2.0f;
                                float f9 = this.swipeSign <= 0.0f ? 1.0f : -1.0f;
                                float max2 = Math.max(0.0f, openSeconds - STATUS_DX_HOLD);
                                i = 0;
                                while (i < 11) {
                                    float f10 = this.rowA[i];
                                    if (this.rowUsed[i] && f10 > 0.001f) {
                                        RenderNode renderNode = this.rowNodes[i];
                                        if (i < 8) {
                                            float rowQ = rowQ(i, max);
                                            float min = 1.0f + (0.0f * Math.min(1.0f, rowQ));
                                            renderNode.setPivotX(gridLeft);
                                            renderNode.setPivotY(this.pivotY);
                                            renderNode.setScaleX((1.0f - (STRETCH_SQUEEZE_X * f8)) * min);
                                            renderNode.setScaleY(min * (1.0f + f8));
                                            renderNode.setTranslationY((1.0f - rowQ) * (-27.0f) * this.pt);
                                            renderNode.setTranslationX(f);
                                        } else if (i == 8) {
                                            renderNode.setScaleX(1.0f);
                                            renderNode.setScaleY(1.0f);
                                            renderNode.setTranslationY(0.0f);
                                            renderNode.setTranslationX(f);
                                        } else {
                                            float exp2 = ((float) Math.exp((-max2) / (i == 9 ? 0.05f : STATUS_DX_TAU_R))) * STATUS_DX * f9 * this.pt;
                                            renderNode.setScaleX(1.0f);
                                            renderNode.setScaleY(1.0f);
                                            renderNode.setTranslationY((-27.0f) * this.pt * (1.0f - this.rowX[8]));
                                            renderNode.setTranslationX(exp2 + f);
                                        }
                                        renderNode.setAlpha(Math.min(1.0f, f10));
                                        canvas.drawRenderNode(renderNode);
                                    }
                                    i++;
                                }
                                if (pageColumnShown()) {
                                    float min2 = Math.min(Style.clamp01((1.0f - ((float) Math.exp((-(openSeconds - PAGES_FADE_DELAY)) / PAGES_FADE_TAU))) * PAGES_FADE_GAIN), fadeQ(this.rowX[0])) * f5 * (1.0f - f4);
                                    if (min2 > 0.001f) {
                                        float max3 = 1.0f - (Math.max(0.0f, (((float) Math.exp((-openSeconds) / 0.18f)) - 0.04f) / 0.96f) * PAGES_SPREAD_FROM);
                                        int save = canvas.save();
                                        try {
                                            canvas.translate(f, 0.0f);
                                            drawPageColumn(canvas, min2, max3);
                                        } finally {
                                            canvas.restoreToCount(save);
                                        }
                                    }
                                }
                            }
                            if (!z2 && this.glass != null && this.restSlotEnd >= 0) {
                                this.glass.seek(this.restSlotEnd);
                            }
                            return z4 ? 1 : 0;
                        }
                        recordAfter(RECORD_GAP_MS);
                    }
                    z3 = false;
                    z4 = z3;
                    z2 = true;
                    if (this.rowsValid) {
                        this.lastDrawnContent = false;
                        float f82 = this.stretch;
                        float gridLeft2 = (gridLeft() + gridRight()) / 2.0f;
                        if (this.swipeSign <= 0.0f) {
                        }
                        float max22 = Math.max(0.0f, openSeconds - STATUS_DX_HOLD);
                        i = 0;
                        while (i < 11) {
                        }
                        if (pageColumnShown()) {
                        }
                    }
                    if (!z2) {
                        this.glass.seek(this.restSlotEnd);
                    }
                    if (z4) {
                    }
                } else {
                    recordAfter(RECORD_GAP_MS - Math.max(0L, j2));
                }
            }
            z2 = false;
            if (this.rowsValid) {
            }
            if (!z2) {
            }
            if (z4) {
            }
        } catch (Throwable th) {
            failRows("content rows", th);
            return -1;
        }
    }

    private int rowsWhy(float f, int i) {
        if (!this.rowsValid || this.rowRecW != getWidth() || this.rowRecH != getHeight() || this.rowRecTurn != this.orientationSerial || !this.rowNodes[8].hasDisplayList()) {
            return 8;
        }
        if (i != 0 && this.lastDrawnContent && this.contentRecs != this.rowRecContent) {
            return REC_BEHIND;
        }
        if (this.rowRecSerial != this.serial) {
            if (i != 2) {
                return this.serialWhy;
            }
            if (this.rowsUrgent) {
                return this.rowsUrgentWhy;
            }
        }
        if (i == 0) {
            return -1;
        }
        if (this.scroll.value != this.rowRecScroll || this.editT.value != this.rowRecEdit || f != this.rowRecExpanded) {
            return 11;
        }
        if (i == 1) {
            return -1;
        }
        if (this.rowRecAnim) {
            return 9;
        }
        if (this.soonCount != this.rowRecSoon) {
            return 10;
        }
        return this.panelsMoved ? 11 : -1;
    }

    private void recordRows(int i, int i2, float f, long j, float f2, float f3) {
        RenderNode renderNode;
        int max = Math.max(1, getWidth());
        int max2 = Math.max(1, getHeight());
        this.rowsValid = false;
        int i3 = this.soonCount;
        int i4 = 0;
        int i5 = 0;
        while (i4 < 11) {
            try {
                RenderNode renderNode2 = this.rowNodes[i4];
                if (renderNode2 == null) {
                    RenderNode renderNode3 = new RenderNode(i4 == 8 ? "ControlCenterChrome" : i4 > 8 ? "ControlCenterStatus" : "ControlCenterRow");
                    renderNode3.setHasOverlappingRendering(false);
                    renderNode3.setClipToBounds(false);
                    this.rowNodes[i4] = renderNode3;
                    renderNode = renderNode3;
                } else {
                    renderNode = renderNode2;
                }
                renderNode.setPosition(0, 0, max, max2);
                this.rowUsed[i4] = i4 >= 8;
                this.rowCanvases[i4] = NodeCanvas.begin(renderNode, max, max2);
                int i6 = i4 + 1;
                i4++;
                i5 = i6;
            } catch (Throwable th) {
                this.rowCanvas = null;
                setGlassTransform(1.0f, 1.0f, 0.0f, 0.0f);
                RuntimeException runtimeException = null;
                for (int i7 = 0; i7 < i5; i7++) {
                    this.rowCanvases[i7] = null;
                    try {
                        this.rowNodes[i7].endRecording();
                    } catch (RuntimeException e) {
                        if (runtimeException == null) {
                            runtimeException = e;
                        }
                    }
                }
                if (runtimeException == null) {
                    throw th;
                }
                throw runtimeException;
            }
        }
        this.rowCanvas = this.rowCanvases;
        boolean drawContent = drawContent(this.rowCanvases[8], 1.0f, 1.0f, f3, 0.0f, f, j, f2);
        this.rowCanvas = null;
        setGlassTransform(1.0f, 1.0f, 0.0f, 0.0f);
        RuntimeException runtimeException2 = null;
        for (int i8 = 0; i8 < i5; i8++) {
            this.rowCanvases[i8] = null;
            try {
                this.rowNodes[i8].endRecording();
            } catch (RuntimeException e2) {
                if (runtimeException2 == null) {
                    runtimeException2 = e2;
                }
            }
        }
        if (runtimeException2 != null) {
            throw runtimeException2;
        }
        if (this.glass != null) {
            this.restSlotEnd = this.glass.mark();
        }
        this.rowsValid = true;
        this.rowRecAnim = i != 0 && (drawContent || this.soonCount != i3);
        this.rowRecSoon = this.soonCount;
        this.rowRecSerial = this.serial;
        this.rowsUrgent = false;
        this.rowRecContent = this.contentRecs;
        this.rowRecScroll = this.scroll.value;
        this.rowRecEdit = this.editT.value;
        this.rowRecExpanded = f2;
        this.rowRecW = getWidth();
        this.rowRecH = getHeight();
        this.rowRecTurn = this.orientationSerial;
        this.rowRecAtNs = j;
        this.rowRecAtMs = SystemClock.uptimeMillis();
        this.rowRecMode = i;
    }

    private Canvas rowCanvasOf(Module module) {
        int max = Math.max(0, Math.min(7, module.drow));
        this.rowUsed[max] = true;
        return this.rowCanvas[max];
    }

    private void discardRows() {
        this.rowsValid = false;
        this.rowRecSerial = Integer.MIN_VALUE;
        for (int i = 0; i < 11; i++) {
            RenderNode renderNode = this.rowNodes[i];
            if (renderNode != null) {
                try {
                    renderNode.discardDisplayList();
                } catch (Throwable th) {
                }
            }
        }
    }

    private void failRows(String str, Throwable th) {
        if (!this.rowsFailed) {
            XLog.e(str + ": the simple open motion from now on", th);
        }
        this.rowsFailed = true;
        this.rowCanvas = null;
        discardRows();
        scheduleHidden();
    }

    private void scheduleRowsIdle() {
        try {
            if (!this.rowsIdleQueued && isAttachedToWindow()) {
                this.rowsIdleQueued = true;
                Message obtain = Message.obtain(this.ui, this.rowsIdle);
                obtain.setAsynchronous(true);
                this.ui.sendMessageDelayed(obtain, 150L);
            }
        } catch (Throwable th) {
            this.rowsIdleQueued = false;
            XLog.e("content rows: schedule", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void recordRowsIdle() {
        this.rowsIdleQueued = false;
        try {
            if (rowsWanted() && shown() && getWidth() > 0 && !this.pages.isEmpty() && isHardwareAccelerated() && this.prog >= 1.0f && this.rowsSettled && this.lastFrame == 0 && !turnPending()) {
                float expandedProgress = expandedProgress();
                if (rowsWhy(expandedProgress, 1) >= 0) {
                    if (this.glass != null) {
                        this.glass.beginFrame(this);
                    }
                    recordRows(2, -1, 0.008333334f, System.nanoTime(), expandedProgress, this.swipe.value + (this.slide * getWidth() * this.swipeSign));
                }
            }
        } catch (Throwable th) {
            failRows("content rows: record at rest", th);
        }
    }

    private int recordWhy(RenderNode renderNode, float f, boolean z) {
        if (!renderNode.hasDisplayList() || this.recW != getWidth() || this.recH != getHeight() || this.recTurn != this.orientationSerial) {
            return 8;
        }
        if (this.recSerial != this.serial) {
            if (!z) {
                return this.serialWhy;
            }
            if (this.serialUrgent) {
                return this.urgentWhy;
            }
        }
        if (!z) {
            return -1;
        }
        if (this.recAnim) {
            return 9;
        }
        if (this.soonCount != this.recSoon) {
            return 10;
        }
        return (this.scroll.value == this.recScroll && this.editT.value == this.recEdit && f == this.recExpanded && !this.panelsMoved) ? -1 : 11;
    }

    private void recordAfter(long j) {
        if (!this.recordLaterQueued) {
            this.recordLaterQueued = true;
            postOnAnimationDelayed(this.recordLater, Math.max(1L, j));
        }
    }

    private void record(RenderNode renderNode, int i, int i2, float f, long j, float f2, float f3) {
        int max = Math.max(1, getWidth());
        int max2 = Math.max(1, getHeight());
        renderNode.setPosition(0, 0, max, max2);
        int i3 = this.soonCount;
        this.contentRecs++;
        try {
            boolean drawContent = drawContent(NodeCanvas.begin(renderNode, max, max2), 1.0f, 1.0f, f3, 0.0f, f, j, f2);
            setGlassTransform(1.0f, 1.0f, 0.0f, 0.0f);
            renderNode.endRecording();
            if (this.glass != null) {
                this.restSlotEnd = this.glass.mark();
            }
            this.recAnim = i != 0 && (drawContent || this.soonCount != i3);
            this.recSoon = this.soonCount;
            this.recSerial = this.serial;
            this.serialUrgent = false;
            this.recScroll = this.scroll.value;
            this.recEdit = this.editT.value;
            this.recExpanded = f2;
            this.recW = getWidth();
            this.recH = getHeight();
            this.recTurn = this.orientationSerial;
            this.recAtNs = j;
            this.recAtMs = SystemClock.uptimeMillis();
            this.recMode = i;
        } catch (Throwable th) {
            setGlassTransform(1.0f, 1.0f, 0.0f, 0.0f);
            renderNode.endRecording();
            throw th;
        }
    }

    private boolean drawContent(Canvas canvas, float f, float f2, float f3, float f4, float f5, long j, float f6) {
        float f7;
        float f8;
        int save;
        float f9;
        float f10;
        float f11;
        Module module;
        boolean z = !this.landscape && (this.editing || editProgress() > 0.0f);
        float f12 = f * (1.0f - f6);
        float pageHeight = pageHeight();
        float size = (this.pages.size() - 1) * pageHeight;
        float f13 = this.scroll.value < 0.0f ? -this.scroll.value : 0.0f;
        float f14 = this.scroll.value > size ? this.scroll.value - size : 0.0f;
        float gridTop = gridTop();
        float max = Math.max(1.0f, ((r6 - 1) * gap()) + (gridRows() * u()));
        this.groupsUsed = 0;
        Canvas[] canvasArr = this.rowCanvas;
        float f15 = this.pageZ.value;
        float clamp01 = Style.clamp01(this.pageZa.value);
        float f16 = this.pageDy.value;
        boolean z2 = Math.abs(f15 - 1.0f) > 5.0E-4f || clamp01 < 0.999f || Math.abs(f16) > 0.05f;
        float width = getWidth() / 2.0f;
        float height = getHeight() / 2.0f;
        if (this.tablet) {
            float sx = sx(196.5f);
            f7 = sy((this.frameH / this.pt) / 2.0f);
            f8 = sx;
        } else {
            f7 = height;
            f8 = width;
        }
        float clamp012 = f12 * (1.0f - (COL_DIM * Style.clamp01(this.colDim.value)));
        int i = 0;
        boolean z3 = z && this.editing && shown();
        while (i < this.pages.size() && !this.colEmpty) {
            float pageOffset = pageOffset(i);
            if (pageOffset > (-pageHeight) && pageOffset < pageHeight) {
                save = canvas.save();
                canvas.translate(0.0f, pageOffset);
                if (!z2 || Math.abs(pageOffset) >= JOIN_MIN_ALPHA) {
                    f9 = 0.0f;
                    f10 = 1.0f;
                    f11 = clamp012;
                } else {
                    f11 = clamp012 * clamp01;
                    canvas.translate((1.0f - f15) * f8, ((1.0f - f15) * f7) + f16);
                    canvas.scale(f15, f15);
                    f9 = f16;
                    f10 = f15;
                }
                if (canvasArr != null) {
                    for (int i2 = 0; i2 < 8; i2++) {
                        this.rowSave[i2] = canvasArr[i2].save();
                        canvasArr[i2].translate(0.0f, pageOffset);
                        if (f10 != 1.0f || f9 != 0.0f) {
                            canvasArr[i2].translate((1.0f - f10) * f8, ((1.0f - f10) * f7) + f9);
                            canvasArr[i2].scale(f10, f10);
                        }
                    }
                }
                float f17 = f2 * f8 * (1.0f - f10);
                float f18 = f2 * (((1.0f - f10) * f7) + f9);
                setGlassTransform(f2 * f10, f2 * f10, f3 + f17, (f2 * pageOffset) + f4 + f18);
                if (z) {
                    try {
                        FeatureEdit.drawUnderlay(canvas, this, i, editProgress() * f11);
                    } catch (Throwable th) {
                        Features.failed("edit underlay", th);
                    }
                }
                List<Module> list = this.pages.get(i);
                int i3 = 0;
                while (true) {
                    int i4 = i3;
                    if (i4 >= list.size()) {
                        module = null;
                        break;
                    }
                    Module module2 = list.get(i4);
                    if (module2.editScale > 1.001f) {
                        module = module2;
                        break;
                    }
                    i3 = i4 + 1;
                }
                this.joinBaseK = f2 * f10;
                this.joinBaseTx = f3 + f17;
                this.joinBaseTy = (f2 * pageOffset) + f4 + f18;
                this.joinMeasure = true;
                int i5 = 0;
                boolean z4 = z3;
                while (i5 < list.size()) {
                    try {
                        Module module3 = list.get(i5);
                        i5++;
                        z4 = module3 == module ? z4 : drawModule(canvas, module3, f11, f5, j, band(module3, f13, f14, gridTop, max), false) | z4;
                    } catch (Throwable th2) {
                        this.joinMeasure = false;
                        throw th2;
                    }
                }
                if (module != null) {
                    z4 |= drawModule(canvas, module, f11, f5, j, band(module, f13, f14, gridTop, max), false);
                }
                this.joinMeasure = false;
                int i6 = this.groupsUsed;
                if (canvasArr == null) {
                    try {
                        findJoins(list, module);
                    } catch (Throwable th3) {
                        XLog.e("joins", th3);
                        this.groupsUsed = i6;
                        int i7 = 0;
                        while (true) {
                            int i8 = i7;
                            if (i8 >= list.size()) {
                                break;
                            }
                            list.get(i8).joinGroup = -1;
                            i7 = i8 + 1;
                        }
                    }
                }
                int i9 = this.groupsUsed;
                int i10 = 0;
                while (true) {
                    int i11 = i10;
                    if (i11 >= list.size()) {
                        break;
                    }
                    Module module4 = list.get(i11);
                    if (module4 != module) {
                        if (module4.joinGroup >= 0) {
                            glassSkip();
                        } else {
                            z4 |= drawModule(canvasArr != null ? rowCanvasOf(module4) : canvas, module4, f11, f5, j, band(module4, f13, f14, gridTop, max), true);
                        }
                    }
                    i10 = i11 + 1;
                }
                for (int i12 = i6; i12 < i9; i12++) {
                    if (this.groups[i12].top < 0) {
                        drawJoinGroup(canvas, list, i12, f11);
                    }
                }
                if (module == null) {
                    z3 = z4;
                } else if (module.joinGroup >= 0) {
                    glassSkip();
                    drawJoinGroup(canvas, list, module.joinGroup, f11);
                    z3 = z4;
                } else {
                    z3 = z4 | drawModule(canvasArr != null ? rowCanvasOf(module) : canvas, module, f11, f5, j, band(module, f13, f14, gridTop, max), true);
                }
                if (z) {
                    try {
                        FeatureEdit.drawOverlay(canvas, this, i, editProgress() * f11);
                    } catch (Throwable th4) {
                        Features.failed("edit overlay", th4);
                    }
                }
                if (canvasArr != null) {
                    for (int i13 = 0; i13 < 8; i13++) {
                        canvasArr[i13].restoreToCount(this.rowSave[i13]);
                    }
                }
            }
            i++;
            z3 = z3;
        }
        setGlassTransform(f2, f2, f3, f4);
        boolean step = this.plusPress.step(j) | z3 | this.powerPress.step(j) | stepPageColumn(j);
        float clamp013 = 1.0f - Style.clamp01(this.colOv.value);
        float clamp014 = (1.0f - Style.clamp01(this.editChrome.value)) * f12 * clamp013;
        float editProgress = (1.0f - editProgress()) * f12 * clamp013;
        if (clamp014 > 0.001f && !this.landscape) {
            drawChromeButton(canvas, this.plusR, this.plusPress, "plus", clamp014);
            drawChromeButton(canvas, this.powerR, this.powerPress, "power", clamp014);
        }
        if (editProgress > 0.001f) {
            Canvas canvas2 = canvasArr != null ? canvasArr[9] : canvas;
            Canvas canvas3 = canvasArr != null ? canvasArr[10] : canvas;
            float gridTop2 = z ? gridTop() - gridRestTop() : 0.0f;
            if (gridTop2 != 0.0f) {
                save = canvas.save();
                try {
                    canvas.translate(0.0f, gridTop2);
                    drawStatusRow(canvas, canvas, editProgress);
                } finally {
                    canvas.restoreToCount(save);
                }
            } else {
                drawStatusRow(canvas2, canvas3, editProgress);
            }
        }
        if (f12 > 0.001f && pageColumnShown() && canvasArr == null) {
            drawPageColumn(canvas, f12, 1.0f);
        }
        if (z) {
            try {
                FeatureEdit.drawOverlayTop(canvas, this, editProgress() * f);
            } catch (Throwable th5) {
                Features.failed("edit overlay top", th5);
            }
        }
        setGlassTransform(1.0f, 1.0f, 0.0f, 0.0f);
        return step;
    }

    private boolean glassInput(Backdrop.Snapshot snapshot, int i) {
        float fade;
        boolean z = false;
        if (this.glass == null) {
            return false;
        }
        Backdrop.Snapshot snapshot2 = this.glassSnap;
        boolean z2 = i == 1 && snapshot != null && snapshot2 != null && snapshot != snapshot2 && snapshot.wallpaper == snapshot2.wallpaper && snapshot.rotation == snapshot2.rotation;
        if (snapshot != snapshot2 && !z2) {
            if (snapshot != null) {
                Backdrop.Snapshot snapshot3 = null;
                this.glassOwnFadeAt = 0L;
                if (i == 0 && (snapshot3 = this.backdrop.fadingFrom()) == null && snapshot2 != null && snapshot2.wallpaper == snapshot.wallpaper && snapshot2.rotation == snapshot.rotation) {
                    this.glassOwnFadeAt = SystemClock.uptimeMillis();
                    snapshot3 = snapshot2;
                }
                this.tmp.set(0.0f, 0.0f, snapshot.screenW, snapshot.screenH);
                this.glass.setBackdrop(snapshot.blurred, this.tmp, snapshot3 != null ? snapshot3.blurred : null);
                this.glass.setLuma(snapshot.luma, snapshot3 != null ? snapshot3.luma : null);
                this.glassFading = snapshot3 != null;
                if (snapshot2 == null && this.liquidT <= 0.0f) {
                    this.liquidAt = SystemClock.uptimeMillis();
                }
            } else {
                this.glass.clearBackdrop();
                this.liquidT = 0.0f;
                this.glassFading = false;
                this.glassOwnFadeAt = 0L;
            }
            this.glassSnap = snapshot;
            bumpSerial(4);
        }
        if (this.glassFading && snapshot != null && snapshot == this.glassSnap) {
            if (i != 0) {
                fade = 1.0f;
            } else if (this.glassOwnFadeAt != 0) {
                fade = Style.clamp01((SystemClock.uptimeMillis() - this.glassOwnFadeAt) / 180.0f);
            } else {
                fade = this.backdrop.fadingFrom() != null ? this.backdrop.fade() : 1.0f;
            }
            this.glass.setFade(fade);
            bumpSerial(6);
            if (fade < 1.0f) {
                z = true;
            } else {
                this.glassFading = false;
                this.glassOwnFadeAt = 0L;
            }
        }
        if (this.glassSnap != null && this.liquidT < 1.0f) {
            this.liquidT = i != 0 ? 1.0f : Style.clamp01((SystemClock.uptimeMillis() - this.liquidAt) / 180.0f);
            boolean z3 = this.liquidT >= 1.0f ? z : true;
            bumpSerial(5);
            return z3;
        }
        return z;
    }

    private void setGlassTransform(float f, float f2, float f3, float f4) {
        this.curSx = f;
        this.curSy = f2;
        this.curTx = f3;
        this.curTy = f4;
        if (this.glass != null) {
            this.glass.setLocalTransform(f, f2, f3, f4);
        }
    }

    private static float band(Module module, float f, float f2, float f3, float f4) {
        if (f > 0.0f) {
            return f * BAND_SPREAD * Style.clamp01((module.bounds.top - f3) / f4);
        }
        if (f2 > 0.0f) {
            return (-f2) * BAND_SPREAD * Style.clamp01(((f3 + f4) - module.bounds.bottom) / f4);
        }
        return 0.0f;
    }

    private static final class JoinGroup {
        final float[] k;
        float kMax;
        final Module[] members;
        int n;
        int top;

        private JoinGroup() {
            this.members = new Module[5];
            this.k = new float[5];
        }
    }

    private static JoinGroup[] makeGroups() {
        JoinGroup[] joinGroupArr = new JoinGroup[4];
        for (int i = 0; i < joinGroupArr.length; i++) {
            joinGroupArr[i] = new JoinGroup();
        }
        return joinGroupArr;
    }

    private void measureJoin(Module module, float f, float f2) {
        module.joinGroup = -1;
        module.joinOk = false;
        module.joinMoved = false;
        module.joinExtraTy = f2;
        if (!module.hidden && !module.offGrid && !module.drawsOwnGlass()) {
            float f3 = module.editAlpha * f * module.panelAlpha;
            module.joinAlpha = f3;
            if (f3 >= JOIN_MIN_ALPHA && placeShape(module, f2)) {
                RectF rectF = module.shape;
                float f4 = this.curSx;
                float f5 = this.curSy;
                float f6 = this.curTx;
                float f7 = this.curTy;
                if (f4 > 0.01f && f5 > 0.01f && rectF.width() > 0.0f && rectF.height() > 0.0f) {
                    module.joinRect.set((rectF.left * f4) + f6, (rectF.top * f5) + f7, (rectF.right * f4) + f6, (rectF.bottom * f5) + f7);
                    module.joinRadius = module.radius(this, rectF) * Math.min(f4, f5);
                    module.joinSx = f4;
                    module.joinSy = f5;
                    module.joinTx = f6;
                    module.joinTy = f7;
                    RectF rectF2 = module.bounds;
                    module.joinMoved = Math.abs(f4 - this.joinBaseK) > 5.0E-4f || Math.abs(f5 - this.joinBaseK) > 5.0E-4f || Math.abs(f6 - this.joinBaseTx) > JOIN_MIN_ALPHA || Math.abs(f7 - this.joinBaseTy) > JOIN_MIN_ALPHA || Math.abs(rectF.left - rectF2.left) > JOIN_MIN_ALPHA || Math.abs(rectF.top - rectF2.top) > JOIN_MIN_ALPHA || Math.abs(rectF.right - rectF2.right) > JOIN_MIN_ALPHA || Math.abs(rectF.bottom - rectF2.bottom) > JOIN_MIN_ALPHA;
                    module.joinOk = true;
                }
            }
        }
    }

    private void findJoins(List<Module> list, Module module) {
        float f;
        int i;
        int i2;
        int i3;
        if (this.groupsUsed < 4 && canGroup()) {
            int min = Math.min(list.size(), JOIN_CAP);
            this.edges = 0;
            for (int i4 = 0; i4 < min; i4++) {
                Module module2 = list.get(i4);
                if (module2.joinOk && module2.joinMoved) {
                    for (int i5 = 0; i5 < min; i5++) {
                        if (i5 != i4) {
                            Module module3 = list.get(i5);
                            if (module3.joinOk && (!module3.joinMoved || i5 >= i4)) {
                                float joinK = joinK(module2, module3);
                                if (joinK > JOIN_MIN_ALPHA) {
                                    addEdge(i4, i5, joinK);
                                }
                            }
                        }
                    }
                }
            }
            if (this.edges != 0) {
                for (int i6 = 0; i6 < min; i6++) {
                    this.ufParent[i6] = i6;
                    this.ufSize[i6] = 1;
                    this.ufGroup[i6] = -1;
                    this.ufPlaced[i6] = false;
                }
                for (int i7 = 0; i7 < this.edges; i7++) {
                    int ufFind = ufFind(this.edgeA[i7]);
                    int ufFind2 = ufFind(this.edgeB[i7]);
                    this.edgeIn[i7] = ufFind == ufFind2 || this.ufSize[ufFind] + this.ufSize[ufFind2] <= 5;
                    if (ufFind != ufFind2 && this.edgeIn[i7]) {
                        if (this.ufSize[ufFind] < this.ufSize[ufFind2]) {
                            i2 = ufFind;
                            i3 = ufFind2;
                        } else {
                            i2 = ufFind2;
                            i3 = ufFind;
                        }
                        this.ufParent[i2] = i3;
                        int[] iArr = this.ufSize;
                        iArr[i3] = this.ufSize[i2] + iArr[i3];
                    }
                }
                for (int i8 = 0; i8 < min && this.groupsUsed < 4; i8++) {
                    int ufFind3 = ufFind(i8);
                    if (this.ufSize[ufFind3] >= 2 && this.ufGroup[ufFind3] < 0) {
                        int i9 = this.groupsUsed;
                        this.groupsUsed = i9 + 1;
                        this.ufGroup[ufFind3] = i9;
                        JoinGroup joinGroup = this.groups[i9];
                        joinGroup.n = 0;
                        joinGroup.top = -1;
                        joinGroup.kMax = 0.0f;
                        addMember(joinGroup, i9, list.get(i8), 0.0f, module);
                        this.ufPlaced[i8] = true;
                        while (joinGroup.n < this.ufSize[ufFind3]) {
                            int i10 = 0;
                            while (true) {
                                if (i10 >= this.edges) {
                                    f = 0.0f;
                                    i = -1;
                                    break;
                                }
                                if (this.edgeIn[i10]) {
                                    int i11 = this.edgeA[i10];
                                    i = this.edgeB[i10];
                                    if (this.ufPlaced[i11] != this.ufPlaced[i]) {
                                        if (!this.ufPlaced[i11]) {
                                            i = i11;
                                        }
                                        if (ufFind(i) == ufFind3) {
                                            f = this.edgeK[i10];
                                            break;
                                        }
                                    } else {
                                        continue;
                                    }
                                }
                                i10++;
                            }
                            if (i < 0) {
                                break;
                            }
                            this.ufPlaced[i] = true;
                            addMember(joinGroup, i9, list.get(i), f, module);
                        }
                        if (joinGroup.n < 2) {
                            for (int i12 = 0; i12 < joinGroup.n; i12++) {
                                joinGroup.members[i12].joinGroup = -1;
                            }
                            this.groupsUsed--;
                        }
                    }
                }
            }
        }
    }

    private void addMember(JoinGroup joinGroup, int i, Module module, float f, Module module2) {
        int i2 = joinGroup.n;
        joinGroup.n = i2 + 1;
        joinGroup.members[i2] = module;
        joinGroup.k[i2] = f;
        joinGroup.kMax = Math.max(joinGroup.kMax, f);
        if (module == module2) {
            joinGroup.top = i2;
        }
        module.joinGroup = i;
    }

    private void addEdge(int i, int i2, float f) {
        int i3 = 47;
        int i4 = this.edges;
        if (i4 < EDGE_CAP) {
            this.edges++;
            i3 = i4;
        } else if (f <= this.edgeK[47]) {
            return;
        }
        while (i3 > 0 && this.edgeK[i3 - 1] < f) {
            this.edgeA[i3] = this.edgeA[i3 - 1];
            this.edgeB[i3] = this.edgeB[i3 - 1];
            this.edgeK[i3] = this.edgeK[i3 - 1];
            i3--;
        }
        this.edgeA[i3] = i;
        this.edgeB[i3] = i2;
        this.edgeK[i3] = f;
    }

    private int ufFind(int i) {
        while (this.ufParent[i] != i) {
            this.ufParent[i] = this.ufParent[this.ufParent[i]];
            i = this.ufParent[i];
        }
        return i;
    }

    private boolean canGroup() {
        if (this.glass == null || !this.glass.groupReady()) {
            return false;
        }
        return this.bdMode != 2 ? liveGlass() : this.glass.hasBackdrop() && this.liquidT >= 1.0f;
    }

    private float joinK(Module module, Module module2) {
        float min = JOIN_MIN_ALPHA * (Math.min(module.joinSx, module.joinSy) + Math.min(module2.joinSx, module2.joinSy)) * gap();
        if (min <= 0.0f) {
            return 0.0f;
        }
        float f = JOIN_START * min;
        RectF rectF = module.joinRect;
        RectF rectF2 = module2.joinRect;
        float max = Math.max(0.0f, Math.max(rectF2.left - rectF.right, rectF.left - rectF2.right));
        if (max >= f) {
            return 0.0f;
        }
        float max2 = Math.max(0.0f, Math.max(rectF2.top - rectF.bottom, rectF.top - rectF2.bottom));
        if (max2 >= f) {
            return 0.0f;
        }
        float f2 = (max2 * max2) + (max * max);
        if (f2 >= f * f) {
            return 0.0f;
        }
        return Style.clamp01((f - ((float) Math.sqrt(f2))) / Math.max(0.001f, f - (0.3f * min))) * min * JOIN_K;
    }

    private boolean stepModule(Module module, float f, long j) {
        try {
            return module.step(f, j);
        } catch (Throwable th) {
            return false;
        }
    }

    private boolean placeShape(Module module, float f) {
        float f2;
        if (module.hidden || module.offGrid) {
            return false;
        }
        module.press.apply(module.bounds, module.shape, this.pt, this.xf);
        float f3 = this.xf[0] * module.editScale * module.stretchX;
        float f4 = this.xf[1] * module.editScale * module.stretchY;
        float f5 = this.xf[2] + module.editDx;
        float f6 = this.xf[3] + module.editDy + f;
        if (module.stretchY != 1.0f) {
            float height = (module.bounds.height() * (module.stretchY - 1.0f)) / 2.0f;
            if (module.stretchAnchorBottom) {
                height = -height;
            }
            f2 = height + f6;
        } else {
            f2 = f6;
        }
        float centerX = module.bounds.centerX();
        float centerY = module.bounds.centerY();
        float width = (module.bounds.width() * f3) / 2.0f;
        float height2 = (module.bounds.height() * f4) / 2.0f;
        module.shape.set((centerX + f5) - width, (centerY + f2) - height2, centerX + f5 + width, centerY + f2 + height2);
        this.xf[0] = f3;
        this.xf[1] = f4;
        this.xf[2] = f5;
        this.xf[3] = f2;
        return true;
    }

    private boolean drawModule(Canvas canvas, Module module, float f, float f2, long j, float f3, boolean z) {
        boolean stepModule = z ? false : stepModule(module, f2, j);
        if (this.joinMeasure) {
            try {
                measureJoin(module, f, f3);
            } catch (Throwable th) {
                module.joinOk = false;
            }
        } else if (!module.hidden && !module.offGrid) {
            float f4 = module.editAlpha * f * module.panelAlpha;
            if (f4 > 0.001f) {
                placeShape(module, f3);
                float f5 = this.xf[0];
                float f6 = this.xf[1];
                float f7 = this.xf[2];
                float f8 = this.xf[3];
                boolean z2 = (this.glass == null || this.bdMode == 2 || module.editScale <= 1.001f) ? false : true;
                if (z2) {
                    this.glass.setCover(2);
                }
                try {
                    if (!module.drawsOwnGlass()) {
                        glass(canvas, module.look(this), module.shape, module.radius(this, module.shape), module.continuous(), f4, module.press);
                    }
                    drawContentOn(canvas, module, f4, f5, f6, f7, f8);
                } catch (Throwable th2) {
                    if (!module.drawLogged) {
                        module.drawLogged = true;
                        XLog.e("module draw " + module.id, th2);
                    }
                }
                if (z2 && this.glass != null) {
                    this.glass.setCover(0);
                }
            }
        }
        return stepModule;
    }

    private void drawContentOn(Canvas canvas, Module module, float f, float f2, float f3, float f4, float f5) {
        float centerX = module.bounds.centerX();
        float centerY = module.bounds.centerY();
        int save = canvas.save();
        canvas.translate(f4, f5);
        canvas.scale(f2, f3, centerX, centerY);
        float f6 = this.curSx;
        float f7 = this.curSy;
        float f8 = this.curTx;
        float f9 = this.curTy;
        setGlassTransform(f6 * f2, f7 * f3, (((centerX * (1.0f - f2)) + f4) * f6) + f8, (((centerY * (1.0f - f3)) + f5) * f7) + f9);
        try {
            module.drawContent(canvas, this, f);
        } finally {
            setGlassTransform(f6, f7, f8, f9);
            canvas.restoreToCount(save);
        }
    }

    private void glassSkip() {
        if (this.glass != null) {
            try {
                if (this.bdMode != 2) {
                    if (liveGlass()) {
                        this.glass.skip();
                    }
                } else if (this.glass.hasBackdrop() && this.liquidT > 0.0f) {
                    this.glass.skip();
                }
            } catch (Throwable th) {
                glassDied(th);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x0181  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00d1  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00da  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x012f  */
    /* JADX WARN: Removed duplicated region for block: B:82:0x0109  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x00ba A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void drawJoinGroup(Canvas canvas, List<Module> list, int i, float f) {
        boolean z;
        Throwable th;
        boolean z2;
        int drawGroup;
        JoinGroup joinGroup = this.groups[i];
        int i2 = joinGroup.n;
        float f2 = this.curSx;
        float f3 = this.curSy;
        int i3 = -1;
        if (this.glass == null || !canGroup() || f2 <= 0.01f || f3 <= 0.01f) {
            z = false;
        } else {
            float min = Math.min(f2, f3);
            try {
                this.glass.groupBegin();
                int i4 = 0;
                int i5 = 0;
                while (i5 < i2) {
                    Module module = joinGroup.members[i5];
                    RectF rectF = module.joinRect;
                    this.joinTmp.set((rectF.left - this.curTx) / f2, (rectF.top - this.curTy) / f3, (rectF.right - this.curTx) / f2, (rectF.bottom - this.curTy) / f3);
                    int i6 = this.glass.groupAdd(module.look(this), this.joinTmp, module.joinRadius / min, module.continuous(), joinGroup.k[i5] / min, module.joinAlpha, module.press, i5 == joinGroup.top) ? i4 + 1 : i4;
                    i5++;
                    i4 = i6;
                }
                if (joinGroup.top >= 0) {
                    if (topOverlaps(joinGroup)) {
                        z = true;
                        if (i4 == i2) {
                            drawGroup = -1;
                        } else {
                            try {
                                drawGroup = this.glass.drawGroup(canvas, (JOIN_BAND * joinGroup.kMax) / min, z);
                            } catch (Throwable th2) {
                                th = th2;
                                z2 = z;
                                if (this.glass != null) {
                                    this.glass.groupFailed(th);
                                }
                                i3 = -1;
                                z = z2;
                                if (joinGroup.top < 0) {
                                }
                                if (i3 >= 0) {
                                }
                            }
                        }
                        i3 = drawGroup;
                    }
                }
                z = false;
                if (i4 == i2) {
                }
                i3 = drawGroup;
            } catch (Throwable th3) {
                th = th3;
                z2 = false;
            }
        }
        Module module2 = joinGroup.top < 0 ? joinGroup.members[joinGroup.top] : null;
        if (i3 >= 0) {
            for (int i7 = 0; i7 < list.size(); i7++) {
                Module module3 = list.get(i7);
                if (module3.joinGroup == i && module3 != module2) {
                    drawModule(canvas, module3, f, 0.0f, 0L, module3.joinExtraTy, true);
                }
            }
            if (module2 != null) {
                drawModule(canvas, module2, f, 0.0f, 0L, module2.joinExtraTy, true);
                return;
            }
            return;
        }
        int i8 = 0;
        while (true) {
            int i9 = i8;
            if (i9 >= list.size()) {
                break;
            }
            Module module4 = list.get(i9);
            if (module4.joinGroup == i && module4 != module2) {
                drawJoinedContent(canvas, module4);
            }
            i8 = i9 + 1;
        }
        if (module2 != null) {
            if (z) {
                try {
                    if (this.glass != null) {
                        this.glass.drawGroupCover(canvas, i3);
                    }
                } catch (Throwable th4) {
                    if (this.glass != null) {
                        this.glass.groupFailed(th4);
                    }
                }
            }
            drawJoinedContent(canvas, module2);
        }
    }

    private void drawJoinedContent(Canvas canvas, Module module) {
        try {
            if (placeShape(module, module.joinExtraTy)) {
                drawContentOn(canvas, module, module.joinAlpha, this.xf[0], this.xf[1], this.xf[2], this.xf[3]);
            }
        } catch (Throwable th) {
            if (!module.drawLogged) {
                module.drawLogged = true;
                XLog.e("module draw " + module.id, th);
            }
        }
    }

    private boolean topOverlaps(JoinGroup joinGroup) {
        RectF rectF = joinGroup.members[joinGroup.top].joinRect;
        float f = 3.0f + (0.056f * joinGroup.kMax);
        for (int i = 0; i < joinGroup.n; i++) {
            if (i != joinGroup.top) {
                RectF rectF2 = joinGroup.members[i].joinRect;
                if (rectF.left - f < rectF2.right && rectF2.left < rectF.right + f && rectF.top - f < rectF2.bottom && rectF2.top < rectF.bottom + f) {
                    return true;
                }
            }
        }
        return false;
    }

    private void drawChromeButton(Canvas canvas, RectF rectF, Glass.Press press, String str, float f) {
        press.apply(rectF, this.tmp, this.pt, this.xf);
        glass(canvas, LOOK_CHROME, this.tmp, this.tmp.height() / 2.0f, false, f, press);
        glyphFitPt(canvas, str, this.tmp.centerX(), this.tmp.centerY(), 19.0f, Style.alpha(-1, f));
    }

    private void drawStatusRow(Canvas canvas, Canvas canvas2, float f) {
        try {
            this.statusRow.draw(canvas, canvas2, this, f);
        } catch (Throwable th) {
            Features.failed("status row", th);
        }
    }

    int pageColumnExtra() {
        if (this.landscape) {
            return 0;
        }
        try {
            return Math.max(0, FeatureEdit.extraPageSlots(this));
        } catch (Throwable th) {
            return 0;
        }
    }

    private boolean pageColumnShown() {
        if (this.pages.size() <= 1) {
            return this.editing && pageColumnExtra() > 0;
        }
        return true;
    }

    private int pageColumnItems() {
        return (this.editing ? pageColumnExtra() : 0) + this.pages.size();
    }

    private static float pageGlyphH(String str) {
        return (str == null || "circle.fill".equals(str)) ? PAGE_DOT : ("music.notes".equals(str) || "music".equals(str)) ? PAGE_MUSIC_H : "antenna".equals(str) ? 14.3f : 14.6f;
    }

    private float pageItemH(int i) {
        return i < this.pages.size() ? pageGlyphH(pageGlyph(i)) : PAGE_RING;
    }

    private float pageColumnTop() {
        int size = this.pages.size();
        float max = Math.max(0, size - 1) * PAGES_SPACING;
        for (int i = 0; i < size; i++) {
            max += pageItemH(i);
        }
        return columnMid() - (((((pageColumnExtra() * colExtraT()) * 49.68f) + max) * this.pt) / 2.0f);
    }

    private float columnMid() {
        return this.tablet ? (gridTop() + gridBottom()) / 2.0f : getHeight() / 2.0f;
    }

    float pageColumnY(int i) {
        float f = 0.0f;
        for (int i2 = 0; i2 < i; i2++) {
            f += pageItemH(i2) + PAGES_SPACING;
        }
        return pageColumnTop() + ((f + (pageItemH(i) / 2.0f)) * this.pt);
    }

    private void ensureColSprings(int i) {
        if (this.colMag.length < i) {
            Glass.Spring[] springArr = new Glass.Spring[i];
            Glass.Spring[] springArr2 = new Glass.Spring[i];
            Glass.Spring[] springArr3 = new Glass.Spring[i];
            for (int i2 = 0; i2 < i; i2++) {
                if (i2 < this.colMag.length) {
                    springArr[i2] = this.colMag[i2];
                    springArr2[i2] = this.colLit[i2];
                    springArr3[i2] = this.colDy[i2];
                } else {
                    springArr[i2] = new Glass.Spring(0.7f, Style.stiffness(COL_GROW_RESPONSE), 0.001f);
                    springArr[i2].snap(1.0f);
                    springArr2[i2] = new Glass.Spring(1.0f, Style.stiffness(0.07f), ROW_SETTLE);
                    springArr2[i2].snap(0.0f);
                    springArr3[i2] = new Glass.Spring(0.7f, Style.stiffness(COL_GROW_RESPONSE), 0.05f);
                    springArr3[i2].snap(0.0f);
                }
            }
            this.colMag = springArr;
            this.colLit = springArr2;
            this.colDy = springArr3;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:105:0x02d8  */
    /* JADX WARN: Removed duplicated region for block: B:107:0x02dc  */
    /* JADX WARN: Removed duplicated region for block: B:110:0x02f7  */
    /* JADX WARN: Removed duplicated region for block: B:113:0x02ff  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0333  */
    /* JADX WARN: Removed duplicated region for block: B:119:0x033b  */
    /* JADX WARN: Removed duplicated region for block: B:122:0x0356  */
    /* JADX WARN: Removed duplicated region for block: B:125:0x035e  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0371  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x03d6  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x03d4  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x03cf  */
    /* JADX WARN: Removed duplicated region for block: B:134:0x03cc  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x03c7  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x03c4  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x03bf  */
    /* JADX WARN: Removed duplicated region for block: B:138:0x03bc  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x0384  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0281  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean stepPageColumn(long j) {
        boolean z;
        boolean z2;
        float f;
        boolean step;
        int size = this.pages.size();
        int pageColumnItems = pageColumnItems();
        ensureColSprings(pageColumnItems);
        float f2 = this.colLastNs == 0 ? 0.008333334f : (j - this.colLastNs) / 1.0E9f;
        if (f2 < 0.0f) {
            f2 = 0.0f;
        }
        this.colLastNs = j;
        for (int i = pageColumnItems; i < this.colMag.length; i++) {
            this.colMag[i].snap(1.0f);
            this.colLit[i].snap(0.0f);
            this.colDy[i].snap(0.0f);
        }
        int max = (!this.colEmpty || pageColumnItems <= size) ? Math.max(0, Math.min(size - 1, this.page)) : size;
        if (pageColumnItems <= 0) {
            z = false;
        } else {
            float f3 = 4.0f * this.pt;
            float f4 = this.colFingerY;
            float pageColumnY = pageColumnY(0);
            float pageColumnY2 = pageColumnY(pageColumnItems - 1);
            if (f4 < pageColumnY) {
                f4 = pageColumnY;
            }
            float f5 = f4 > pageColumnY2 ? pageColumnY2 : f4;
            float max2 = pageColumnItems > 1 ? Math.max(1.0f, (pageColumnY2 - pageColumnY) / (pageColumnItems - 1)) : 57.0f * this.pt;
            int i2 = 0;
            boolean z3 = false;
            while (i2 < pageColumnItems) {
                float f6 = 1.0f;
                float f7 = 0.0f;
                if (this.colTouch) {
                    if (i2 == max) {
                        f6 = 2.35f;
                        f7 = (this.colFingerY - pageColumnY(i2)) * 0.0f;
                        if (f7 > f3) {
                            f7 = f3;
                        }
                        if (f7 < (-f3)) {
                            f7 = -f3;
                        }
                    } else {
                        float pageColumnY3 = (pageColumnY(i2) - f5) / max2;
                        f6 = (0.68f / ((pageColumnY3 * (COL_NB_K * pageColumnY3)) + 1.0f)) + 1.0f;
                    }
                }
                if (this.colTouch) {
                    this.colMag[i2].animateTo(f6, COL_GROW_RESPONSE, COL_GROW_DAMPING);
                } else {
                    this.colMag[i2].animateTo(f6, COL_RELEASE_RESPONSE, 1.0f);
                }
                boolean step2 = this.colMag[i2].step(f2) | z3;
                this.colDy[i2].animateTo(f7, COL_GROW_RESPONSE, 0.7f);
                boolean step3 = step2 | this.colDy[i2].step(f2);
                boolean z4 = this.colTouch && i2 == max;
                this.colLit[i2].animateTo(z4 ? 1.0f : 0.0f, z4 ? 0.07f : COL_UNLIT_RESPONSE, 1.0f);
                z3 = step3 | this.colLit[i2].step(f2);
                i2++;
            }
            z = z3;
        }
        float f8 = 0.0f;
        if (this.colTouch) {
            float f9 = this.colFingerX - this.colDownX;
            float f10 = COL_RUBBER_LIMIT * this.pt;
            f8 = f10 * (1.0f - (1.0f / (((Math.abs(f9) * COL_RUBBER_C) / f10) + 1.0f)));
            if (f9 < 0.0f) {
                f8 = -f8;
            }
        }
        this.colDx.animateTo(f8, COL_RUBBER_RESPONSE, 0.7f);
        boolean step4 = z | this.colDx.step(f2);
        float f11 = 1.0f;
        boolean z5 = false;
        if (this.colTouch && pageColumnItems > 0) {
            float pageColumnY4 = pageColumnY(max);
            float f12 = this.colFingerY;
            float pageColumnY5 = pageColumnY(0);
            float pageColumnY6 = pageColumnY(pageColumnItems - 1);
            if (f12 >= pageColumnY5) {
                pageColumnY5 = f12;
            }
            if (pageColumnY5 <= pageColumnY6) {
                pageColumnY6 = pageColumnY5;
            }
            float f13 = pageColumnY6 - pageColumnY4;
            int i3 = f13 < 0.0f ? max - 1 : max + 1;
            float f14 = 0.0f;
            if (i3 >= 0 && i3 < pageColumnItems) {
                float abs = Math.abs(pageColumnY(i3) - pageColumnY4) / 2.0f;
                if (abs > 1.0f) {
                    f14 = Math.min(1.0f, Math.abs(f13) / abs);
                }
            }
            if (this.colSwitches > 0) {
                z5 = SystemClock.uptimeMillis() - this.colDownMs >= COL_OV_DELAY_MS;
                if (!z5) {
                    step4 = true;
                }
            }
            f11 = (z5 ? COL_OV_SCALE : 1.0f) * (1.0f - (f14 * 0.04f));
            if (this.colSwitches > 0 && !this.colEmpty) {
                float f15 = 4.0f * this.pt;
                f = Math.max(-f15, Math.min(f15, 0.07f * (this.colFingerY - pageColumnY4)));
                z2 = z5;
                if (this.colTouch) {
                    this.pageZ.animateTo(f11, COL_PAGE_RELEASE, COL_PAGE_RELEASE_DAMPING);
                } else if (this.colSwitches > 1) {
                    this.pageZ.animateTo(f11, COL_IN_RESPONSE, COL_IN_DAMPING);
                } else if (z2) {
                    this.pageZ.animateTo(f11, 0.32f, COL_FIRST_DAMPING);
                } else {
                    this.pageZ.animateTo(f11, 0.12f, 1.0f);
                }
                boolean step5 = this.pageZ.step(f2) | step4;
                this.pageZa.animateTo(1.0f, 0.12f, 1.0f);
                boolean step6 = step5 | this.pageZa.step(f2);
                this.pageDy.animateTo(f, COL_SLIDE_RESPONSE, 0.7f);
                boolean step7 = step6 | this.pageDy.step(f2);
                boolean z6 = !this.colTouch && this.colSwitches > 0;
                this.colOv.animateTo(!z6 ? 1.0f : 0.0f, !z6 ? COL_HIDE_RESPONSE : 0.18f, 1.0f);
                boolean step8 = step7 | this.colOv.step(f2);
                this.colHeld.animateTo(!this.colTouch ? 1.0f : 0.0f, !this.colTouch ? JOIN_BAND : COL_RELEASE_RESPONSE, 1.0f);
                boolean step9 = this.colHeld.step(f2) | step8;
                this.colAct.animateTo(1.0f, 0.68f, COL_ACT_DAMPING);
                boolean step10 = step9 | this.colAct.step(f2);
                this.colDim.animateTo(!this.colTouch ? 1.0f : 0.0f, !this.colTouch ? COL_DIM_IN : 0.4f, 1.0f);
                boolean step11 = step10 | this.colDim.step(f2);
                this.colMix.animateTo(!this.colTouch ? 1.0f : 0.0f, !this.colTouch ? EDIT_CHROME_IN : 0.32f, 1.0f);
                step = this.colMix.step(f2) | step11;
                if (!step) {
                    this.colLastNs = 0L;
                }
                return step;
            }
        }
        z2 = z5;
        f = 0.0f;
        if (this.colTouch) {
        }
        boolean step52 = this.pageZ.step(f2) | step4;
        this.pageZa.animateTo(1.0f, 0.12f, 1.0f);
        boolean step62 = step52 | this.pageZa.step(f2);
        this.pageDy.animateTo(f, COL_SLIDE_RESPONSE, 0.7f);
        boolean step72 = step62 | this.pageDy.step(f2);
        if (this.colTouch) {
        }
        this.colOv.animateTo(!z6 ? 1.0f : 0.0f, !z6 ? COL_HIDE_RESPONSE : 0.18f, 1.0f);
        boolean step82 = step72 | this.colOv.step(f2);
        this.colHeld.animateTo(!this.colTouch ? 1.0f : 0.0f, !this.colTouch ? JOIN_BAND : COL_RELEASE_RESPONSE, 1.0f);
        boolean step92 = this.colHeld.step(f2) | step82;
        this.colAct.animateTo(1.0f, 0.68f, COL_ACT_DAMPING);
        boolean step102 = step92 | this.colAct.step(f2);
        this.colDim.animateTo(!this.colTouch ? 1.0f : 0.0f, !this.colTouch ? COL_DIM_IN : 0.4f, 1.0f);
        boolean step112 = step102 | this.colDim.step(f2);
        this.colMix.animateTo(!this.colTouch ? 1.0f : 0.0f, !this.colTouch ? EDIT_CHROME_IN : 0.32f, 1.0f);
        step = this.colMix.step(f2) | step112;
        if (!step) {
        }
        return step;
    }

    private void drawPageColumn(Canvas canvas, float f, float f2) {
        int size = this.pages.size();
        int pageColumnExtra = pageColumnExtra();
        float pageColumnX = pageColumnX();
        float pageHeight = this.scroll.value / pageHeight();
        float clamp01 = Style.clamp01(this.colMix.value);
        float columnMid = columnMid();
        float pageColumnTop = pageColumnTop();
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 >= size) {
                break;
            }
            float clamp012 = Style.clamp01(1.0f - Math.abs(pageHeight - i2));
            if (clamp01 > 0.0f && i2 < this.colLit.length) {
                clamp012 += (Style.clamp01(this.colLit[i2].value) - clamp012) * clamp01;
            }
            int alpha = Style.alpha(Style.mix(1476395007, -1, clamp012), f);
            String pageGlyph = pageGlyph(i2);
            float pageGlyphH = pageGlyphH(pageGlyph) * this.pt;
            float f3 = pageColumnTop + (pageGlyphH / 2.0f) + (i2 < this.colDy.length ? this.colDy[i2].value : 0.0f);
            if (f2 != 1.0f) {
                f3 = columnMid + ((f3 - columnMid) * f2);
            }
            float max = (((i2 < this.colMag.length ? Math.max(JOIN_MIN_ALPHA, this.colMag[i2].value) : 1.0f) - 1.0f) * Math.max(0.0f, this.colAct.value)) + 1.0f;
            float f4 = ((pageColumnX - (((max - 1.0f) * 31.5f) * this.pt)) - ((0.0f * this.pt) * this.colHeld.value)) + this.colDx.value;
            if ("circle.fill".equals(pageGlyph)) {
                fillCircle(canvas, f4, f3, ((PAGE_DOT * this.pt) / 2.0f) * max, alpha);
            } else if ("music.notes".equals(pageGlyph) || "music".equals(pageGlyph)) {
                Glyphs.drawInkFit(canvas, "page.music", f4, f3, PAGE_MUSIC_W * this.pt * max, PAGE_MUSIC_H * this.pt * max, alpha);
            } else {
                Glyphs.drawFit(canvas, pageGlyph, f4, f3, Glyphs.boxPt(pageGlyph, 17.0f) * this.pt * max, alpha);
            }
            pageColumnTop += (PAGES_SPACING * this.pt) + pageGlyphH;
            i = i2 + 1;
        }
        float colExtraT = this.editing ? colExtraT() * f : 0.0f;
        if (pageColumnExtra > 0 && colExtraT > 0.001f) {
            int i3 = 0;
            float f5 = pageColumnTop;
            while (i3 < pageColumnExtra) {
                int i4 = size + i3;
                float max2 = 1.0f + (((i4 < this.colMag.length ? Math.max(JOIN_MIN_ALPHA, this.colMag[i4].value) : 1.0f) - 1.0f) * Math.max(0.0f, this.colAct.value));
                float clamp013 = i4 < this.colLit.length ? Style.clamp01(this.colLit[i4].value) : 0.0f;
                float f6 = (i4 < this.colDy.length ? this.colDy[i4].value : 0.0f) + ((PAGE_RING * this.pt) / 2.0f) + f5;
                if (f2 != 1.0f) {
                    f6 = ((f6 - columnMid) * f2) + columnMid;
                }
                float f7 = ((pageColumnX - (((max2 - 1.0f) * 31.5f) * this.pt)) - ((0.0f * this.pt) * this.colHeld.value)) + this.colDx.value;
                this.ringPaint.setStrokeWidth(PAGE_RING_STROKE * this.pt * max2);
                this.ringPaint.setColor(Style.alpha(Style.mix(-1711276033, -1, clamp013), colExtraT));
                canvas.drawCircle(f7, f6, ((9.91f * this.pt) / 2.0f) * max2, this.ringPaint);
                i3++;
                f5 += 49.68f * this.pt;
            }
        }
    }

    int pageColumnAt(float f, float f2) {
        float max;
        float f3;
        if (!pageColumnShown()) {
            return -1;
        }
        int pageColumnItems = pageColumnItems();
        float pageColumnX = pageColumnX();
        if (this.landscape) {
            max = Math.max(pageColumnX - (this.pt * 22.0f), gridRight() + (gap() / 4.0f));
            f3 = Math.min(pageColumnX + (this.pt * 22.0f), (this.screenW - this.originX) - this.safeInsets.right);
        } else {
            max = Math.max(pageColumnX - (this.pt * 22.0f), gridLeft() + (u() * 4.0f) + (3.0f * gap()) + (gap() / 4.0f));
            f3 = pageColumnX + (this.pt * 22.0f);
        }
        if (f < max || f > f3) {
            return -1;
        }
        float f4 = (PAGES_SPACING * this.pt) / 2.0f;
        float pageColumnTop = pageColumnTop();
        for (int i = 0; i < pageColumnItems; i++) {
            float pageItemH = pageItemH(i) * this.pt;
            if (f2 >= pageColumnTop - f4 && f2 <= pageColumnTop + pageItemH + f4) {
                return i;
            }
            pageColumnTop += pageItemH + (2.0f * f4);
        }
        return -1;
    }

    void glass(Canvas canvas, Glass.Look look, RectF rectF, float f, boolean z, float f2, Glass.Press press) {
        if (f2 > 0.001f && !rectF.isEmpty()) {
            if (this.bdMode != 2) {
                if (!liveGlass()) {
                    flatGlass(canvas, look, rectF, f, z, f2);
                    return;
                }
                try {
                    this.glass.draw(canvas, look, rectF, f, z, f2, press);
                    return;
                } catch (Throwable th) {
                    glassDied(th);
                    flatGlass(canvas, look, rectF, f, z, f2);
                    return;
                }
            }
            float f3 = (this.glass == null || !this.glass.hasBackdrop()) ? 0.0f : this.liquidT;
            if (f3 < 1.0f) {
                flatGlass(canvas, look, rectF, f, z, f2 * (1.0f - f3));
            }
            if (f3 > 0.0f) {
                try {
                    this.glass.draw(canvas, look, rectF, f, z, f2 * f3, press);
                } catch (Throwable th2) {
                    this.glass = null;
                    this.glassFailed = true;
                    XLog.e("glass draw: the flat look from now on", th2);
                    flatGlass(canvas, look, rectF, f, z, f2 * f3);
                }
            }
        }
    }

    boolean glassLive() {
        return liveGlass();
    }

    private boolean liveGlass() {
        return this.glass != null && this.glass.nativeReady();
    }

    private void glassDied(Throwable th) {
        this.glass = null;
        this.glassFailed = true;
        XLog.e("glass draw: the flat look from now on", th);
    }

    void glassMerged(Canvas canvas, Glass.Look look, RectF rectF, float f, boolean z, RectF rectF2, float f2, boolean z2, float f3, float f4, Glass.Press press) {
        if (f4 > 0.001f && !rectF.isEmpty()) {
            boolean z3 = (rectF2 == null || rectF2.isEmpty() || f3 <= 0.0f) ? false : true;
            if (this.bdMode != 2) {
                if (!liveGlass()) {
                    flatGlass(canvas, look, rectF, f, z, f4);
                    if (z3) {
                        flatGlass(canvas, look, rectF2, f2, z2, f4);
                        return;
                    }
                    return;
                }
                try {
                    if (z3) {
                        this.glass.drawMerged(canvas, look, rectF, f, z, rectF2, f2, z2, f3, f4, press);
                    } else {
                        this.glass.draw(canvas, look, rectF, f, z, f4, press);
                    }
                    return;
                } catch (Throwable th) {
                    glassDied(th);
                    flatGlass(canvas, look, rectF, f, z, f4);
                    if (z3) {
                        flatGlass(canvas, look, rectF2, f2, z2, f4);
                        return;
                    }
                    return;
                }
            }
            float f5 = (this.glass == null || !this.glass.hasBackdrop()) ? 0.0f : this.liquidT;
            if (f5 < 1.0f) {
                flatGlass(canvas, look, rectF, f, z, f4 * (1.0f - f5));
                if (z3) {
                    flatGlass(canvas, look, rectF2, f2, z2, f4 * (1.0f - f5));
                }
            }
            if (f5 > 0.0f) {
                try {
                    if (z3) {
                        this.glass.drawMerged(canvas, look, rectF, f, z, rectF2, f2, z2, f3, f4 * f5, press);
                    } else {
                        this.glass.draw(canvas, look, rectF, f, z, f4 * f5, press);
                    }
                } catch (Throwable th2) {
                    this.glass = null;
                    this.glassFailed = true;
                    XLog.e("glass draw: the flat look from now on", th2);
                    flatGlass(canvas, look, rectF, f, z, f4 * f5);
                    if (z3) {
                        flatGlass(canvas, look, rectF2, f2, z2, f4 * f5);
                    }
                }
            }
        }
    }

    void glassUnderlay(RectF rectF, int i, float f, float f2) {
        if (this.glass == null || this.bdMode != 2) {
            return;
        }
        this.glass.setUnderlay(rectF, i, f, f2);
    }

    boolean glassSamples() {
        return this.bdMode == 2 && hasBackdrop();
    }

    void glassTranslate(float f, float f2) {
        this.pushSx = this.curSx;
        this.pushSy = this.curSy;
        this.pushTx = this.curTx;
        this.pushTy = this.curTy;
        setGlassTransform(this.curSx, this.curSy, this.curTx + (this.curSx * f), this.curTy + (this.curSy * f2));
    }

    void glassTranslateEnd() {
        setGlassTransform(this.pushSx, this.pushSy, this.pushTx, this.pushTy);
    }

    boolean liquid() {
        return this.glass != null;
    }

    boolean hasBackdrop() {
        return this.glass != null && this.glass.hasBackdrop();
    }

    boolean glassReady() {
        return this.bdMode != 2 ? liveGlass() : hasBackdrop();
    }

    private void flatGlass(Canvas canvas, Glass.Look look, RectF rectF, float f, boolean z, float f2) {
        int i;
        if (Color.alpha(look.surface) >= 128) {
            i = look.surface;
        } else if (Color.alpha(look.tint) > 0) {
            i = Style.alpha(look.tint, JOIN_START);
        } else {
            i = (look.veil != 0 || Color.alpha(look.surface) > 63) ? 1392508927 : 1040187391;
        }
        this.flat.setShader(null);
        this.flat.setColor(Style.alpha(i, f2));
        float max = Math.max(1.0f, this.density * 0.9f);
        if (z) {
            ContinuousCorners.path(this.path, rectF, f);
            canvas.drawPath(this.path, this.flat);
        } else {
            canvas.drawRoundRect(rectF, f, f, this.flat);
        }
        this.rimMatrix.setScale(1.0f, Math.max(1.0f, rectF.height()));
        this.rimMatrix.postTranslate(0.0f, rectF.top);
        RIM.setLocalMatrix(this.rimMatrix);
        this.rim.setShader(RIM);
        this.rim.setStrokeWidth(max);
        this.rim.setAlpha(Math.round(255.0f * f2));
        this.tmp2.set(rectF.left + (max / 2.0f), rectF.top + (max / 2.0f), rectF.right - (max / 2.0f), rectF.bottom - (max / 2.0f));
        if (z) {
            ContinuousCorners.path(this.path, this.tmp2, f - (max / 2.0f));
            canvas.drawPath(this.path, this.rim);
        } else {
            canvas.drawRoundRect(this.tmp2, f - (max / 2.0f), f - (max / 2.0f), this.rim);
        }
        this.rim.setShader(null);
        this.rim.setAlpha(255);
    }

    void glyph(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Glyphs.drawPt(canvas, str, f, f2, this.pt, f3, i);
    }

    void glyphPx(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Glyphs.draw(canvas, str, f, f2, f3, i);
    }

    void glyphFit(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Glyphs.drawFit(canvas, str, f, f2, f3, i);
    }

    void glyphFitPt(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Glyphs.drawFit(canvas, str, f, f2, Glyphs.boxPt(str, f3) * this.pt, i);
    }

    TextPaint text(float f, int i, int i2) {
        return Style.text(this.text, this.pt * f, f, i, i2);
    }

    float drawText(Canvas canvas, CharSequence charSequence, float f, float f2, float f3, int i, int i2, float f4, boolean z) {
        if (charSequence == null || charSequence.length() == 0) {
            return 0.0f;
        }
        TextPaint text = text(f3, i, i2);
        float measureText = text.measureText(charSequence, 0, charSequence.length());
        if (measureText <= f4 || f4 <= 0.0f) {
            canvas.drawText(charSequence, 0, charSequence.length(), f, f2, text);
            return measureText;
        }
        if (z && (16777215 & i2) == 16777215) {
            float min = Math.min(0.3f * f4, 18.0f * this.pt);
            this.fadeMatrix.setScale(min, 1.0f);
            this.fadeMatrix.postTranslate((f + f4) - min, 0.0f);
            this.fade.setLocalMatrix(this.fadeMatrix);
            text.setShader(this.fade);
            int save = canvas.save();
            canvas.clipRect(f, f2 - ((this.pt * f3) * JOIN_K), f + f4, (this.pt * f3) + f2);
            canvas.drawText(charSequence, 0, charSequence.length(), f, f2, text);
            canvas.restoreToCount(save);
            text.setShader(null);
            return f4;
        }
        CharSequence cut = cut(charSequence, text, (int) f4, f3, i);
        canvas.drawText(cut, 0, cut.length(), f, f2, text);
        return f4;
    }

    private static final class Cut {
        CharSequence cut;
        Typeface face;
        int maxWidth;
        float size;
        float sizePx;
        String text;
        int weight;

        private Cut() {
        }
    }

    private CharSequence cut(CharSequence charSequence, TextPaint textPaint, int i, float f, int i2) {
        float textSize = textPaint.getTextSize();
        Typeface typeface = textPaint.getTypeface();
        for (int i3 = 0; i3 < this.cuts.length; i3++) {
            Cut cut = this.cuts[i3];
            if (cut != null && cut.maxWidth == i && cut.size == f && cut.weight == i2 && cut.sizePx == textSize && cut.face == typeface && TextUtils.equals(cut.text, charSequence)) {
                return cut.cut;
            }
        }
        Cut cut2 = new Cut();
        cut2.text = charSequence.toString();
        cut2.maxWidth = i;
        cut2.size = f;
        cut2.sizePx = textSize;
        cut2.weight = i2;
        cut2.face = typeface;
        cut2.cut = TextUtils.ellipsize(cut2.text, textPaint, i, TextUtils.TruncateAt.END).toString();
        this.cuts[this.cutNext] = cut2;
        this.cutNext = (this.cutNext + 1) % this.cuts.length;
        return cut2.cut;
    }

    static Layout.Alignment leftAligned(CharSequence charSequence) {
        return Lang.rtlText(charSequence) ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
    }

    private static final class Fit {
        Typeface face;
        StaticLayout layout;
        int maxWidth;
        float size;
        CharSequence text;
        int weight;

        private Fit() {
        }
    }

    private StaticLayout fitLayout(CharSequence charSequence, int i, float f, int i2, TextPaint textPaint) {
        Typeface typeface = textPaint.getTypeface();
        for (Fit fit : this.fits) {
            if (fit != null && fit.maxWidth == i && fit.size == f && fit.weight == i2 && fit.face == typeface && TextUtils.equals(fit.text, charSequence)) {
                return fit.layout;
            }
        }
        Fit fit2 = new Fit();
        fit2.text = charSequence.toString();
        fit2.maxWidth = i;
        fit2.size = f;
        fit2.weight = i2;
        fit2.face = typeface;
        fit2.layout = StaticLayout.Builder.obtain(charSequence, 0, charSequence.length(), new TextPaint(textPaint), Math.max(1, i)).setAlignment(leftAligned(charSequence)).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setHyphenationFrequency(2).setIncludePad(false).setLineSpacing(0.0f, 0.92f).build();
        this.fits[this.fitNext] = fit2;
        this.fitNext = (this.fitNext + 1) % this.fits.length;
        return fit2.layout;
    }

    void drawTextFit(Canvas canvas, CharSequence charSequence, float f, float f2, float f3, float f4, int i, int i2, float f5) {
        this.fitLastWidth = 0.0f;
        this.fitLastCenterY = f2;
        if (charSequence != null && charSequence.length() != 0 && f5 > 0.0f) {
            TextPaint text = text(f3, i, i2);
            float measureText = text.measureText(charSequence, 0, charSequence.length());
            float f6 = f3;
            while (measureText > f5 && f6 > f4) {
                f6 = Math.max(f4, f6 - JOIN_MIN_ALPHA);
                text = text(f6, i, i2);
                measureText = text.measureText(charSequence, 0, charSequence.length());
            }
            if (measureText <= f5) {
                canvas.drawText(charSequence, 0, charSequence.length(), f, f2 + (text.getTextSize() * COL_NB_K), text);
                this.fitLastWidth = measureText;
                return;
            }
            StaticLayout fitLayout = fitLayout(charSequence, (int) f5, f6, i, text);
            fitLayout.getPaint().setColor(i2);
            int save = canvas.save();
            float height = f2 - (fitLayout.getHeight() / 2.0f);
            canvas.translate(f, height);
            fitLayout.draw(canvas);
            canvas.restoreToCount(save);
            this.fitLastWidth = fitLayout.getLineWidth(fitLayout.getLineCount() - 1);
            this.fitLastCenterY = ((fitLayout.getLineBottom(r3) + fitLayout.getLineTop(r3)) / 2.0f) + height;
        }
    }

    private static final class Wrap {
        Typeface face;
        StaticLayout layout;
        float maxLine;
        int maxWidth;
        float pitchPx;
        float sizePx;
        String text;
        int weight;

        private Wrap() {
        }
    }

    private Wrap wrapLayout(CharSequence charSequence, int i, int i2, float f, TextPaint textPaint) {
        float textSize = textPaint.getTextSize();
        Typeface typeface = textPaint.getTypeface();
        for (Wrap wrap : this.wraps) {
            if (wrap != null && wrap.maxWidth == i && wrap.sizePx == textSize && wrap.weight == i2 && wrap.pitchPx == f && wrap.face == typeface && TextUtils.equals(wrap.text, charSequence)) {
                return wrap;
            }
        }
        Wrap wrap2 = new Wrap();
        wrap2.text = charSequence.toString();
        wrap2.maxWidth = i;
        wrap2.sizePx = textSize;
        wrap2.weight = i2;
        wrap2.pitchPx = f;
        wrap2.face = typeface;
        TextPaint textPaint2 = new TextPaint(textPaint);
        textPaint2.getFontMetrics(this.wrapFm);
        wrap2.layout = StaticLayout.Builder.obtain(wrap2.text, 0, wrap2.text.length(), textPaint2, Math.max(1, i)).setAlignment(leftAligned(wrap2.text)).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setBreakStrategy(2).setHyphenationFrequency(2).setIncludePad(false).setLineSpacing(f - (this.wrapFm.descent - this.wrapFm.ascent), 1.0f).build();
        float f2 = 0.0f;
        for (int i3 = 0; i3 < wrap2.layout.getLineCount(); i3++) {
            f2 = Math.max(f2, wrap2.layout.getLineWidth(i3));
        }
        wrap2.maxLine = f2;
        this.wraps[this.wrapNext] = wrap2;
        this.wrapNext = (this.wrapNext + 1) % this.wraps.length;
        return wrap2;
    }

    void drawTextWrap(Canvas canvas, CharSequence charSequence, float f, float f2, float f3, float f4, int i, int i2, float f5, float f6) {
        float f7;
        this.fitLastWidth = 0.0f;
        this.fitMaxWidth = 0.0f;
        this.fitLastCenterY = f2;
        if (charSequence != null && charSequence.length() != 0 && f5 > 0.0f) {
            TextPaint text = text(f3, i, i2);
            float measureText = text.measureText(charSequence, 0, charSequence.length());
            if (measureText <= f5) {
                f7 = measureText;
            } else if (text(f4, i, i2).measureText(charSequence, 0, charSequence.length()) <= f5) {
                while (measureText > f5 && f3 > f4) {
                    f3 = Math.max(f4, f3 - JOIN_MIN_ALPHA);
                    text = text(f3, i, i2);
                    measureText = text.measureText(charSequence, 0, charSequence.length());
                }
                f7 = measureText;
            } else {
                text = text(f3, i, i2);
                f7 = measureText;
            }
            if (f7 <= f5) {
                canvas.drawText(charSequence, 0, charSequence.length(), f, f2 + (text.getTextSize() * COL_NB_K), text);
                this.fitLastWidth = f7;
                this.fitMaxWidth = f7;
                return;
            }
            float textSize = text.getTextSize();
            Wrap wrapLayout = wrapLayout(charSequence, (int) f5, i, f6 * textSize, text);
            StaticLayout staticLayout = wrapLayout.layout;
            staticLayout.getPaint().setColor(i2);
            int lineCount = staticLayout.getLineCount() - 1;
            float lineBaseline = ((COL_NB_K * textSize) + f2) - ((staticLayout.getLineBaseline(0) + staticLayout.getLineBaseline(lineCount)) / 2.0f);
            int save = canvas.save();
            canvas.translate(f, lineBaseline);
            staticLayout.draw(canvas);
            canvas.restoreToCount(save);
            this.fitMaxWidth = wrapLayout.maxLine;
            this.fitLastWidth = staticLayout.getLineWidth(lineCount);
            this.fitLastCenterY = (staticLayout.getLineBaseline(lineCount) + lineBaseline) - (textSize * COL_NB_K);
        }
    }

    void drawTextCentered(Canvas canvas, CharSequence charSequence, float f, float f2, float f3, int i, int i2) {
        if (charSequence != null) {
            TextPaint text = text(f3, i, i2);
            canvas.drawText(charSequence, 0, charSequence.length(), f - (text.measureText(charSequence, 0, charSequence.length()) / 2.0f), f2, text);
        }
    }

    Paint flat(int i) {
        this.flat.setShader(null);
        this.flat.setStyle(Paint.Style.FILL);
        this.flat.setColor(i);
        return this.flat;
    }

    void fillCircle(Canvas canvas, float f, float f2, float f3, int i) {
        canvas.drawCircle(f, f2, f3, flat(i));
    }

    void fillRoundRect(Canvas canvas, RectF rectF, float f, int i, boolean z) {
        if (z) {
            ContinuousCorners.path(this.path, rectF, f);
            canvas.drawPath(this.path, flat(i));
        } else {
            canvas.drawRoundRect(rectF, f, f, flat(i));
        }
    }

    void sliderFill(Canvas canvas, RectF rectF, float f, float f2, boolean z, int i) {
        if (z) {
            ContinuousCorners.path(this.path, rectF, f2);
        } else {
            this.path.rewind();
            this.path.addRoundRect(rectF, f2, f2, Path.Direction.CW);
        }
        this.path2.rewind();
        this.path2.addRect(rectF.left - 1.0f, rectF.bottom - (Style.clamp01(f) * rectF.height()), rectF.right + 1.0f, rectF.bottom + 1.0f, Path.Direction.CW);
        this.path2.op(this.path, Path.Op.INTERSECT);
        canvas.drawPath(this.path2, flat(i));
    }

    void drawArtwork(Canvas canvas, Bitmap bitmap, RectF rectF, float f, float f2) {
        if (bitmap == null || bitmap.isRecycled()) {
            if (this.artOf != null) {
                this.artShader = null;
                this.artOf = null;
                this.art.setShader(null);
            }
            fillRoundRect(canvas, rectF, f, Style.alpha(452984831, f2), true);
            return;
        }
        if (this.artShader == null || this.artOf != bitmap) {
            this.artShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            this.artOf = bitmap;
        }
        float max = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        this.artMatrix.setScale(max, max);
        this.artMatrix.postTranslate(rectF.left + ((rectF.width() - (bitmap.getWidth() * max)) / 2.0f), ((rectF.height() - (max * bitmap.getHeight())) / 2.0f) + rectF.top);
        this.artShader.setLocalMatrix(this.artMatrix);
        this.art.setShader(this.artShader);
        this.art.setAlpha(Math.round(255.0f * Style.clamp01(f2)));
        ContinuousCorners.path(this.path, rectF, f);
        canvas.drawPath(this.path, this.art);
    }

    void haptic(int i) {
        try {
            performHapticFeedback(i);
        } catch (Throwable th) {
        }
    }

    void invalidateSoon() {
        if (this.expansion > 0.0f && getVisibility() == 0) {
            this.soonCount++;
        }
        boostFrameRate(true);
        postInvalidateOnAnimation();
    }

    float moduleAlpha() {
        return this.moduleAlpha;
    }

    void disallowShade() {
        int i = 0;
        ViewParent parent = getParent();
        while (parent != null) {
            int i2 = i + 1;
            if (i < 3) {
                parent.requestDisallowInterceptTouchEvent(true);
                parent = parent.getParent();
                i = i2;
            } else {
                return;
            }
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z = true;
        int i = this.target;
        try {
            try {
                this.dispatching = true;
                z = touch(motionEvent);
            } catch (Throwable th) {
                XLog.e("touch", th);
                this.dispatching = false;
                try {
                    endGesture(true);
                } catch (Throwable th2) {
                    clearGesture();
                }
                this.dispatching = false;
                if (onContent(i) || onContent(this.target)) {
                    bumpSerial(3);
                }
            }
            return z;
        } finally {
            this.dispatching = false;
            if (onContent(i) || onContent(this.target)) {
                bumpSerial(3);
            }
        }
    }

    private static boolean onContent(int i) {
        return i == 3 || i == 5 || i == 2 || i == 6;
    }

    private boolean touch(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            endGesture(true);
            endForward();
            if (!shown() || this.moduleAlpha < JOIN_MIN_ALPHA) {
                return false;
            }
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            this.activeId = motionEvent.getPointerId(0);
            this.downX = x;
            this.downY = y;
            this.lastX = x;
            this.lastY = y;
            this.moved = false;
            this.longDone = false;
            this.dragging = false;
            this.noDrag = false;
            this.paging = false;
            this.closing = false;
            this.handover = false;
            this.armed = false;
            this.velocity = VelocityTracker.obtain();
            this.velocity.addMovement(motionEvent);
            return down(motionEvent, x, y);
        }
        if (actionMasked == 6) {
            int actionIndex = motionEvent.getActionIndex();
            if (motionEvent.getPointerId(actionIndex) == this.activeId) {
                int i = actionIndex == 0 ? 1 : 0;
                if (i < motionEvent.getPointerCount()) {
                    float x2 = motionEvent.getX(i);
                    float y2 = motionEvent.getY(i);
                    this.downX += x2 - this.lastX;
                    this.downY += y2 - this.lastY;
                    this.lpX += x2 - this.lastX;
                    this.lpY += y2 - this.lastY;
                    this.lastX = x2;
                    this.lastY = y2;
                    this.activeId = motionEvent.getPointerId(i);
                }
                if (this.velocity != null) {
                    this.velocity.clear();
                }
            }
            if (this.velocity != null) {
                this.velocity.addMovement(motionEvent);
            }
            if (this.target == 1 && this.tPanel != null && (!this.handover || this.armed)) {
                this.tPanel.onTouch(this, motionEvent, this.lastX, this.lastY);
                return true;
            }
            if (this.target != 2) {
                return true;
            }
            FeatureEdit.onTouch(this, motionEvent, this.lastX, this.lastY);
            return true;
        }
        int findPointerIndex = motionEvent.findPointerIndex(this.activeId);
        if (findPointerIndex < 0) {
            findPointerIndex = 0;
        }
        float x3 = motionEvent.getX(findPointerIndex);
        float y3 = motionEvent.getY(findPointerIndex);
        this.lastX = x3;
        this.lastY = y3;
        if (this.velocity != null) {
            this.velocity.addMovement(motionEvent);
        }
        float f = x3 - this.downX;
        float f2 = y3 - this.downY;
        boolean z = Math.hypot((double) f, (double) f2) > ((double) this.touchSlop);
        if (this.fwd) {
            forward(motionEvent, actionMasked);
        }
        switch (actionMasked) {
            case 1:
                up(motionEvent, x3, y3, false);
                return true;
            case 2:
                move(motionEvent, x3, y3, f, f2, z);
                return true;
            case 3:
                up(motionEvent, x3, y3, true);
                return true;
            default:
                if (this.target == 1 && this.tPanel != null && (!this.handover || this.armed)) {
                    this.tPanel.onTouch(this, motionEvent, x3, y3);
                    return true;
                }
                if (this.target != 2) {
                    return true;
                }
                FeatureEdit.onTouch(this, motionEvent, x3, y3);
                return true;
        }
    }

    private boolean down(MotionEvent motionEvent, float f, float f2) {
        Panel panel = topPanel();
        if (panel != null) {
            if (panel.contains(f, f2)) {
                this.target = 1;
                this.tPanel = panel;
                disallowShade();
                panel.onTouch(this, motionEvent, f, f2);
            } else {
                this.target = 7;
                disallowShade();
                if (panel.closesOnOutsideTap()) {
                    close(panel);
                }
            }
        } else if (this.editing && !this.landscape) {
            if (FeatureEdit.onTouch(this, motionEvent, f, f2)) {
                this.target = 2;
                disallowShade();
            } else {
                int pageColumnAt = pageColumnAt(f, f2);
                if (pageColumnAt >= 0 && pageColumnAt <= this.pages.size()) {
                    this.target = 6;
                    this.tPage = pageColumnAt;
                    disallowShade();
                    columnPage(pageColumnAt);
                    columnDown(f, f2);
                } else {
                    this.target = 4;
                }
            }
        } else if (inflate(this.plusR, f, f2) || inflate(this.powerR, f, f2)) {
            this.target = 5;
            this.tPower = inflate(this.powerR, f, f2);
            (this.tPower ? this.powerPress : this.plusPress).down(f, f2);
            disallowShade();
            if (this.tPower) {
                postDelayed(this.longPress, 700L);
            }
            invalidate();
        } else {
            Module moduleAt = moduleAt(f, f2);
            if (moduleAt != null) {
                this.target = 3;
                this.tModule = moduleAt;
                float pageY = toPageY(this.page, f2);
                this.tPart = moduleAt.hit(f, pageY);
                Module.Part part = this.tPart != null ? moduleAt.part(this.tPart) : null;
                if (part != null) {
                    part.down = true;
                    part.press.animateTo(1.0f, JOIN_BAND, 0.8f);
                } else {
                    moduleAt.press.down(f, pageY);
                }
                if (moduleAt.draggable() || this.page > 0) {
                    disallowShade();
                }
                if (moduleAt.longPressable(this.tPart)) {
                    postDelayed(this.longPress, 350L);
                }
                invalidate();
            } else {
                int pageColumnAt2 = pageColumnAt(f, f2);
                if (pageColumnAt2 >= 0 && pageColumnAt2 < this.pages.size()) {
                    this.target = 6;
                    this.tPage = pageColumnAt2;
                    disallowShade();
                    columnPage(pageColumnAt2);
                    columnDown(f, f2);
                } else {
                    this.target = 4;
                    if (this.page > 0 && f2 < getHeight() - (48.0f * this.density)) {
                        disallowShade();
                    }
                    if (!this.landscape) {
                        postDelayed(this.longPress, 350L);
                    }
                }
            }
        }
        return true;
    }

    private static boolean inflate(RectF rectF, float f, float f2) {
        if (rectF.isEmpty()) {
            return false;
        }
        float width = rectF.width() * BAND_SPREAD;
        return f >= rectF.left - width && f <= rectF.right + width && f2 >= rectF.top - width && f2 <= width + rectF.bottom;
    }

    private void move(MotionEvent motionEvent, float f, float f2, float f3, float f4, boolean z) {
        switch (this.target) {
            case 1:
                if (this.tPanel != null) {
                    if (this.handover && !this.armed) {
                        if (Math.hypot(f - this.lpX, f2 - this.lpY) > this.touchSlop) {
                            this.armed = true;
                        }
                    }
                    this.tPanel.onTouch(this, motionEvent, f, f2);
                    break;
                }
                break;
            case 2:
                FeatureEdit.onTouch(this, motionEvent, f, f2);
                break;
            case 3:
                Module module = this.tModule;
                if (module != null && !this.longDone) {
                    if (this.paging) {
                        pageDrag(f4);
                        break;
                    } else {
                        if (!this.noDrag && module.draggable() && this.tPart == null) {
                            if (!this.dragging && z) {
                                if (dragsAlong(module, f3, f4)) {
                                    this.dragging = true;
                                    removeCallbacks(this.longPress);
                                    disallowShade();
                                    module.onDragStart(this);
                                } else {
                                    this.noDrag = true;
                                }
                            }
                            if (this.dragging) {
                                module.press.move(f, toPageY(this.page, f2));
                                module.onDrag(this, f3, f4);
                                invalidate();
                            }
                            if (!this.noDrag) {
                            }
                        }
                        if (!this.moved && z) {
                            this.moved = true;
                            removeCallbacks(this.longPress);
                            release(module);
                            if (Math.abs(f4) > Math.abs(f3) && canPage(f4)) {
                                startPaging();
                            } else if (canSwipe(f3, f4)) {
                                startSwipe(motionEvent, f3);
                                break;
                            }
                        }
                        if (!this.paging) {
                            collapseIfSwipedUp(f3, f4);
                            break;
                        }
                    }
                }
                break;
            case 4:
                if (!this.moved && z) {
                    this.moved = true;
                    removeCallbacks(this.longPress);
                    if (Math.abs(f4) > Math.abs(f3) && canPage(f4)) {
                        startPaging();
                    } else if (canSwipe(f3, f4)) {
                        startSwipe(motionEvent, f3);
                        break;
                    }
                }
                if (!this.paging) {
                    collapseIfSwipedUp(f3, f4);
                    break;
                } else {
                    pageDrag(f4);
                    break;
                }
            case 5:
                if (!this.moved && z) {
                    this.moved = true;
                    removeCallbacks(this.longPress);
                    (this.tPower ? this.powerPress : this.plusPress).up();
                    invalidate();
                    break;
                }
                break;
            case 6:
                this.colFingerY = f2;
                this.colFingerX = f;
                invalidate();
                int pageColumnAt = pageColumnAt(pageColumnX(), f2);
                int size = (!this.editing || this.landscape || pageColumnExtra() <= 0) ? this.pages.size() - 1 : this.pages.size();
                if (pageColumnAt >= 0 && pageColumnAt <= size && pageColumnAt != this.tPage) {
                    this.tPage = pageColumnAt;
                    columnPage(pageColumnAt);
                    break;
                }
                break;
            case 8:
                swipeMove(motionEvent, f3);
                break;
        }
    }

    private static boolean dragsAlong(Module module, float f, float f2) {
        try {
            return module.dragsAlong(f, f2);
        } catch (Throwable th) {
            Features.failed("module dragsAlong", th);
            return true;
        }
    }

    private boolean canSwipe(float f, float f2) {
        return Math.abs(f) > Math.abs(f2) * 1.2f && !this.editing && editProgress() <= 0.0f && !hasPanel() && !this.longDone && !this.closing && this.expansion >= 0.99f && this.slide <= 0.0f && ControlCenter.splitState == 0;
    }

    private void startSwipe(MotionEvent motionEvent, float f) {
        this.target = 8;
        this.tModule = null;
        this.tPart = null;
        disallowShade();
        this.swipeSign = PanelSwitch.sign();
        this.swipeAsked = false;
        this.swipeTaken = false;
        this.switchPending = false;
        removeCallbacks(this.switchNow);
        if (this.swipeSign * f > 0.0f && PanelSwitch.canSlide()) {
            PanelSwitch.safePoint(this.downY, getWidth(), getHeight(), this.fwdAt);
            this.fwdX = this.fwdAt[0] - this.downX;
            this.fwdY = this.fwdAt[1] - this.downY;
            this.swipeAsked = PanelSwitch.begin(motionEvent.getDownTime(), motionEvent.getEventTime(), this.fwdAt[0], this.fwdAt[1]);
        }
        swipeMove(motionEvent, f);
    }

    private void swipeMove(MotionEvent motionEvent, float f) {
        if (!this.swipeTaken) {
            if (this.swipeAsked && PanelSwitch.intercept(motionEvent, this.fwdX, this.fwdY)) {
                this.swipeAsked = false;
                this.swipeTaken = true;
                this.fwd = true;
                this.swipe.snap(0.0f);
                forward(motionEvent, 2);
                invalidate();
                return;
            }
            float f2 = this.swipeSign * f;
            if (f2 < 0.0f) {
                f2 = Glass.rubberBand(f2, getWidth() * EDIT_CHROME_IN);
            }
            this.swipe.snap(f2 * this.swipeSign);
            invalidate();
        }
    }

    private void endSwipe(MotionEvent motionEvent, float f, boolean z) {
        float f2;
        boolean z2 = false;
        if (this.swipeTaken) {
            this.swipe.snap(0.0f);
            return;
        }
        if (this.swipeAsked) {
            PanelSwitch.intercept(motionEvent, this.fwdX, this.fwdY);
            this.swipeAsked = false;
        }
        if (this.velocity != null) {
            this.velocity.computeCurrentVelocity(1000);
            f2 = this.velocity.getXVelocity(this.activeId);
        } else {
            f2 = 0.0f;
        }
        float f3 = (f - this.downX) * this.swipeSign;
        float f4 = this.swipeSign * f2;
        if (!z && f3 > this.touchSlop * 3.0f && ((f3 > getWidth() / 3.0f || f4 > 650.0f * this.density) && f4 > (-200.0f) * this.density && PanelSwitch.canJump())) {
            z2 = true;
        }
        this.swipe.velocity = f2;
        if (z2) {
            this.swipe.animateTo(this.swipeSign * getWidth(), 0.32f, 1.0f);
            this.switchPending = true;
        } else {
            this.swipe.animateTo(0.0f, 0.42f, COL_PAGE_RELEASE_DAMPING);
        }
        invalidate();
    }

    private boolean stepSwipe(float f) {
        boolean step = this.swipe.step(f);
        if (this.switchPending && (!step || Math.abs(this.swipe.value) >= getWidth() * 0.8f)) {
            this.switchPending = false;
            removeCallbacks(this.switchNow);
            post(this.switchNow);
        }
        return step;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void switchToNotifications() {
        try {
            if (PanelSwitch.jump()) {
                removeCallbacks(this.swipeBack);
                postDelayed(this.swipeBack, EDIT_PULSE_PEAK_MS);
                return;
            }
        } catch (Throwable th) {
            XLog.e("panel switch", th);
        }
        this.swipeBack.run();
    }

    static /* synthetic */ void lambda$new$10(CCView cCView) {
        if (cCView.swipe.target != 0.0f || cCView.swipe.value != 0.0f) {
            cCView.swipe.animateTo(0.0f, 0.42f, COL_PAGE_RELEASE_DAMPING);
            cCView.invalidate();
        }
    }

    void setNotifMode(boolean z) {
        if (z != this.notifMode) {
            this.notifMode = z;
            removeCallbacks(this.swipeBack);
            removeCallbacks(this.switchNow);
            this.switchPending = false;
            if (z) {
                onClosed();
            }
            invalidate();
        }
    }

    void enterFromSide() {
        this.swipeSign = PanelSwitch.sign();
        this.swipe.snap(this.swipeSign * getWidth());
        this.swipe.animateTo(0.0f, 0.42f, COL_PAGE_RELEASE_DAMPING);
        invalidate();
    }

    private void drawNotifBand(Canvas canvas) {
        followMode();
        if (this.bdMode == 2) {
            float clamp01 = Style.clamp01(PopNotif.in()) * Style.clamp01(this.expansion);
            if (clamp01 > 0.0f) {
                float columnRight = PopNotif.columnRight();
                getLocationOnScreen(this.loc);
                float width = columnRight < 0.0f ? getWidth() * COL_IN_RESPONSE : (columnRight - this.loc[0]) + (20.0f * this.pt);
                float easeOut = Style.easeOut(clamp01 / 0.3f);
                float clamp012 = Style.clamp01(easeOut / COL_IN_RESPONSE);
                float clamp013 = Style.clamp01((easeOut - 0.3f) / 0.7f);
                float easeOut2 = Style.easeOut(clamp01 / DIM_END);
                float appear = this.backdrop.appear();
                if (appear < 1.0f) {
                    this.scrim.setColor(SCRIM);
                    this.scrim.setAlpha(Math.round((1.0f - appear) * Style.clamp01(clamp01 / 0.3f) * Color.alpha(SCRIM)));
                    canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.scrim);
                }
                this.backdrop.drawBand(canvas, clamp012, clamp013, easeOut2, 0.0f, Math.max(0.0f, width), T_BAND_FEATHER * this.pt, true);
            }
        }
    }

    private void forward(MotionEvent motionEvent, int i) {
        if (i == 2 || i == 1 || i == 3) {
            this.fwdLastX = motionEvent.getX() + this.fwdX;
            this.fwdLastY = motionEvent.getY() + this.fwdY;
            if (i != 2) {
                this.fwd = false;
            }
            PanelSwitch.touch(motionEvent, this.fwdX, this.fwdY);
        }
    }

    private void endForward() {
        boolean z = this.swipeAsked;
        this.swipeAsked = false;
        if (this.fwd || z) {
            boolean z2 = this.fwd;
            this.fwd = false;
            try {
                PanelSwitch.cancel(z2, z2 ? this.fwdLastX : this.lastX + this.fwdX, z2 ? this.fwdLastY : this.lastY + this.fwdY);
            } catch (Throwable th) {
                XLog.e("panel switch cancel", th);
            }
        }
    }

    private void collapseIfSwipedUp(float f, float f2) {
        if (this.page == 0 && !this.closing && !this.editing && !this.longDone && f2 < (-6.0f) * this.touchSlop && (-f2) > Math.abs(f)) {
            this.closing = true;
            Launch.collapse();
        }
    }

    private boolean canPage(float f) {
        if (this.pages.size() < 2) {
            return false;
        }
        return f > 0.0f || this.page > 0;
    }

    private void startPaging() {
        this.paging = true;
        this.pageStart = this.scroll.value;
        this.overPull = 0.0f;
        disallowShade();
    }

    private void pageDrag(float f) {
        float pageHeight = pageHeight();
        float size = (this.pages.size() - 1) * pageHeight;
        float f2 = this.pageStart - f;
        this.overPull = f2 < 0.0f ? -f2 : 0.0f;
        this.scroll.snap(f2 < 0.0f ? Glass.rubberBand(f2, pageHeight * JOIN_MIN_ALPHA) : f2 > size ? Glass.rubberBand(f2 - size, pageHeight * JOIN_MIN_ALPHA) + size : f2);
        invalidate();
    }

    private void settlePages() {
        float f;
        int round;
        float pageHeight = pageHeight();
        if (this.velocity != null) {
            this.velocity.computeCurrentVelocity(1000);
            f = this.velocity.getYVelocity(this.activeId);
        } else {
            f = 0.0f;
        }
        if (this.overPull > 0.0f) {
            round = this.overPull > 0.25f * pageHeight ? 1 : 0;
        } else {
            float f2 = this.scroll.value / pageHeight;
            round = Math.round(f2);
            if (Math.abs(f) > 300.0f * this.density) {
                round = f < 0.0f ? ((int) Math.floor(f2)) + 1 : ((int) Math.ceil(f2)) - 1;
            }
        }
        int max = Math.max(0, Math.min(this.pages.size() - 1, round));
        if (max != this.page) {
            haptic(4);
        }
        this.page = max;
        this.scroll.velocity = this.overPull > 0.0f ? 0.0f : -f;
        this.scroll.animateTo(max * pageHeight, COL_IN_RESPONSE, COL_IN_SCALE);
        this.paging = false;
        this.overPull = 0.0f;
        invalidate();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void up(MotionEvent motionEvent, float f, float f2, boolean z) {
        removeCallbacks(this.longPress);
        try {
            switch (this.target) {
                case 1:
                    if (this.tPanel != null && (!this.handover || this.armed)) {
                        this.tPanel.onTouch(this, motionEvent, f, f2);
                    }
                    return;
                case 2:
                    FeatureEdit.onTouch(this, motionEvent, f, f2);
                    return;
                case 3:
                    Module module = this.tModule;
                    if (module != null) {
                        if (this.paging) {
                            settlePages();
                        } else if (this.dragging) {
                            module.onDragEnd(this, z);
                        } else if (!z && !this.moved && !this.longDone) {
                            module.onTap(this, this.tPart);
                        }
                        release(module);
                    }
                    return;
                case 4:
                    if (this.paging) {
                        settlePages();
                    } else if (!z && !this.moved && !this.longDone) {
                        if (!this.editing || this.landscape) {
                            Launch.collapse();
                        } else {
                            try {
                                FeatureEdit.onEmptyTap(this, motionEvent.getEventTime() - motionEvent.getDownTime());
                            } catch (Throwable th) {
                                Features.failed("edit empty tap", th);
                            }
                        }
                    }
                    return;
                case 5:
                    (this.tPower ? this.powerPress : this.plusPress).up();
                    if (!z && !this.moved && !this.longDone) {
                        try {
                            if (this.tPower) {
                                FeatureLaunchers.onPowerTap(this);
                            } else {
                                FeatureEdit.onPlus(this);
                            }
                        } catch (Throwable th2) {
                            Features.failed(this.tPower ? "power tap" : "plus tap", th2);
                        }
                    }
                    return;
                case 6:
                case 7:
                default:
                    return;
                case 8:
                    endSwipe(motionEvent, f, z);
                    return;
            }
        } finally {
            clearGesture();
            invalidate();
        }
        clearGesture();
        invalidate();
    }

    private void release(Module module) {
        module.press.up();
        for (int i = 0; i < module.parts.size(); i++) {
            Module.Part part = module.parts.get(i);
            if (part.down) {
                part.down = false;
                part.press.animateTo(0.0f, BAND_SPREAD, COL_ACT_DAMPING);
            }
        }
        invalidate();
    }

    private void endGesture(boolean z) {
        try {
            removeCallbacks(this.longPress);
            if (this.target == 3 && this.tModule != null) {
                try {
                    if (this.dragging) {
                        this.tModule.onDragEnd(this, true);
                    }
                } catch (Throwable th) {
                    Features.failed("module drag end", th);
                }
                release(this.tModule);
            }
            if (!this.dispatching && ((this.target == 1 && this.tPanel != null && (!this.handover || this.armed)) || this.target == 2)) {
                long uptimeMillis = SystemClock.uptimeMillis();
                MotionEvent obtain = MotionEvent.obtain(uptimeMillis, uptimeMillis, 3, this.lastX, this.lastY, 0);
                try {
                    if (this.target == 1) {
                        this.tPanel.onTouch(this, obtain, this.lastX, this.lastY);
                    } else {
                        FeatureEdit.onTouch(this, obtain, this.lastX, this.lastY);
                    }
                } catch (Throwable th2) {
                    XLog.e("cancel gesture", th2);
                } finally {
                    obtain.recycle();
                }
            }
            if (this.paging) {
                settlePages();
            }
            if (this.target == 5) {
                this.plusPress.up();
                this.powerPress.up();
            }
            if (this.target == 8) {
                if (!this.swipeTaken) {
                    this.swipe.animateTo(0.0f, 0.42f, COL_PAGE_RELEASE_DAMPING);
                }
                if (!this.dispatching) {
                    endForward();
                }
            }
        } catch (Throwable th3) {
            Features.failed("end gesture", th3);
        } finally {
            clearGesture();
        }
    }

    private void columnPage(int i) {
        boolean z;
        int size = this.pages.size();
        int i2 = this.colEmpty ? size : this.page;
        if (i >= size) {
            z = !this.colEmpty;
            if (z) {
                haptic(4);
            }
            this.colEmpty = true;
        } else {
            boolean z2 = this.colEmpty;
            z = z2 || i != this.page || Math.abs(this.scroll.value - (((float) i) * pageHeight())) > JOIN_MIN_ALPHA;
            this.colEmpty = false;
            if (z2 && i == this.page) {
                haptic(4);
            }
            goToPage(i, false);
        }
        if (z) {
            this.colSwitches++;
            if (this.colSwitches > 1) {
                this.pageZ.snap(COL_IN_SCALE);
                this.pageZa.snap(0.0f);
                this.pageDy.snap((-(i > i2 ? 1.0f : -1.0f)) * 8.0f * this.pt);
            }
        }
        invalidate();
    }

    private void columnDown(float f, float f2) {
        boolean z = true;
        for (int i = 0; i < this.colMag.length; i++) {
            if (Math.abs(this.colMag[i].value - 1.0f) > 0.01f) {
                z = false;
            }
        }
        if (z) {
            this.colAct.snap(0.0f);
        }
        this.colDownMs = SystemClock.uptimeMillis();
        this.colTouch = true;
        this.colFingerY = f2;
        this.colFingerX = f;
        this.colDownX = f;
        invalidate();
    }

    private void clearGesture() {
        if (this.colTouch) {
            this.colTouch = false;
            this.colSwitches = 0;
            if (this.colEmpty) {
                this.colEmpty = false;
                this.pageZ.snap(COL_IN_SCALE);
                this.pageZa.snap(0.0f);
            }
            invalidate();
        }
        this.target = 0;
        this.tModule = null;
        this.tPart = null;
        this.tPanel = null;
        this.dragging = false;
        this.noDrag = false;
        this.paging = false;
        this.handover = false;
        this.armed = false;
        this.swipeTaken = false;
        VelocityTracker velocityTracker = this.velocity;
        this.velocity = null;
        if (velocityTracker != null) {
            velocityTracker.recycle();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onLongPressSafely() {
        try {
            onLongPress();
        } catch (Throwable th) {
            XLog.e("long press", th);
        }
    }

    private void onLongPress() {
        if (!this.moved && !this.dragging && !this.paging) {
            switch (this.target) {
                case 3:
                    Module module = this.tModule;
                    if (module != null) {
                        this.longDone = true;
                        release(module);
                        haptic(0);
                        disallowShade();
                        Panel panel = topPanel();
                        module.onLongPress(this, this.tPart);
                        Panel panel2 = topPanel();
                        if (panel2 != null && panel2 != panel) {
                            this.target = 1;
                            this.tPanel = panel2;
                            this.tModule = null;
                            this.tPart = null;
                            this.handover = true;
                            this.armed = false;
                            this.lpX = this.lastX;
                            this.lpY = this.lastY;
                            break;
                        }
                    } else {
                        return;
                    }
                    break;
                case 4:
                    if (!this.landscape && FeatureEdit.onLongPressEmpty(this, this.downX, this.downY)) {
                        this.longDone = true;
                        haptic(0);
                        break;
                    }
                    break;
                case 5:
                    if (this.tPower) {
                        this.longDone = true;
                        this.powerPress.up();
                        haptic(0);
                        try {
                            FeatureLaunchers.onPowerLongPress(this);
                            break;
                        } catch (Throwable th) {
                            Features.failed("power hold", th);
                            break;
                        }
                    }
                    break;
            }
            invalidate();
        }
    }
}
