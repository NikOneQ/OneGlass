package dev.flexy.controlcenter;
final class Backdrop {
    static Snapshot current() { return null; }
    static final class Snapshot {
        final android.graphics.Bitmap blurred = null;
        android.graphics.Matrix toView(android.view.View v, android.graphics.Matrix m) { return m; }
    }
}
final class ControlCenter { static int splitState; static float expansion; static float slide; static CCView current() { return null; } }
class CCView extends android.view.View { final Glass.Spring swipe = null; CCView(android.content.Context c) { super(c); } float pt() { return 0; } float statusRowY() { return 0; } float sx(float f) { return 0; } boolean landscape() { return false; } float gridLeft() { return 0; } float gridRight() { return 0; } float pageShare() { return 1; } void setExpansion(float a, float b, boolean c) {} }
final class SystemBlur { static boolean live() { return false; } static float dimDrive(float f) { return f; } }
final class XLog { static void debug(String s) {} static void i(String s) {} static void e(String s, Throwable t) {} }
final class CCHost { static android.view.ViewGroup container() { return null; } }
final class NotifCenter extends android.view.View { NotifCenter(android.content.Context c) { super(c); } static float ncShare() { return 1; } }
final class PanelSwitch {
    static boolean begin(long a, long b, float c, float d) { return false; }
    static boolean canSlide() { return false; }
    static float sign() { return 1; }
    static void cancel(boolean a, float b, float c) {}
    static boolean intercept(android.view.MotionEvent e, float a, float b) { return false; }
    static boolean jumpTo(int i) { return false; }
    static void safePoint(float f, int i, int j, float[] o) {}
    static void touch(android.view.MotionEvent e, float a, float b) {}
}
final class StatusRow { StatusRow() {} void draw(android.graphics.Canvas c, CCView v, float f) {} }
final class Glass { static final class Look { int tint; int surface; int veil; int solid; float ringAlpha; float ringFade; float ringWidth; float rimAlpha; float gain; float erase; Look() {} Look set(Look l) { return this; } } static final class Spring { float value; float velocity; float target; void animateTo(float a, float b, float c) {} void snap(float f) {} } }
final class GlassToggle { interface Listener { void onChanged(boolean z); } }
final class Lang { static String t(String a, String b) { return a; } }
final class GlassSlider extends android.view.View { interface Listener { void onChanged(int v, boolean done); } GlassSlider(android.content.Context c) { super(c); } void setListener(Listener l) {} }
