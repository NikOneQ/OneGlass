package dev.flexy.controlcenter;

import android.os.Looper;
import android.view.Choreographer;
import android.view.InputEvent;
import android.view.MotionEvent;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/**
 * 3.09. The notification center closes from the very bottom too. The bottom strip of the screen belongs to One UI's
 * gesture window (the launcher's SGestureOverlayWindow, 100 px on the Fold's cover screen): every touch there went to
 * it (with the shade open it only starts Circle to Search) and never reached the notification center. As System UI's
 * own back gesture does, a gesture monitor (InputMonitorCompat: a spy on every touch of the display) watches that
 * strip while the notification center is shown; a swipe up from it is taken from the launcher (pilferPointers, it
 * gets a cancel) and handed to the notification center as a pull on its bar (NotifCenter.bottomEvent).
 */
final class BottomGrip {
    private static Object monitor;
    private static Object receiver;
    private static int display = -1;
    private static boolean failed;

    private BottomGrip() {
    }

    static void install(View v) {
        if (failed || v == null || v.getDisplay() == null) {
            return;
        }
        int id = v.getDisplay().getDisplayId();
        if (monitor != null && id == display) {
            return;
        }
        dispose();
        try {
            ClassLoader cl = v.getContext().getClassLoader();
            Class<?> mc = Class.forName("com.android.systemui.shared.system.InputMonitorCompat", false, cl);
            Class<?> lc = Class.forName("com.android.systemui.shared.system.InputChannelCompat$InputEventListener", false, cl);
            Object m = mc.getConstructor(String.class, int.class).newInstance("cc-bottom-grip", id);
            Object listener = Proxy.newProxyInstance(cl, new Class<?>[] {lc}, new InvocationHandler() {
                @Override
                public Object invoke(Object proxy, Method method, Object[] args) {
                    String n = method.getName();
                    if ("onInputEvent".equals(n) && args != null && args.length == 1) {
                        InputEvent e = (InputEvent) args[0];
                        if (e instanceof MotionEvent) {
                            try {
                                NotifCenter.bottomEvent((MotionEvent) e);
                            } catch (Throwable th) {
                                XLog.e("bottom grip event", th);
                            }
                        }
                        return null;
                    }
                    if ("hashCode".equals(n)) return System.identityHashCode(proxy);
                    if ("equals".equals(n)) return proxy == args[0];
                    if ("toString".equals(n)) return "BottomGrip";
                    return null;
                }
            });
            Object r = mc.getMethod("getInputReceiver", Looper.class, Choreographer.class, lc)
                    .invoke(m, Looper.getMainLooper(), Choreographer.getInstance(), listener);
            monitor = m;
            receiver = r;
            display = id;
            XLog.i("bottom grip: watching display " + id);
        } catch (Throwable th) {
            failed = true;
            XLog.e("bottom grip: no gesture monitor", th);
        }
    }

    static void dispose() {
        try {
            if (receiver != null) receiver.getClass().getMethod("dispose").invoke(receiver);
        } catch (Throwable ignored) {
            // gone already
        }
        try {
            if (monitor != null) monitor.getClass().getMethod("dispose").invoke(monitor);
        } catch (Throwable ignored) {
            // gone already
        }
        receiver = null;
        monitor = null;
        display = -1;
    }

    /** The touch is ours from here: the window under it (the launcher's gesture strip) gets a cancel. */
    static void pilfer() {
        try {
            Field f = monitor.getClass().getField("mInputMonitor");
            Object im = f.get(monitor);
            im.getClass().getMethod("pilferPointers").invoke(im);
        } catch (Throwable th) {
            XLog.e("bottom grip: pilfer", th);
        }
    }
}
