package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnWifi;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$$Lambda$4 implements InvocationHandler {
    private final ConnWifi.Net arg$1;

    private ConnWifi$$Lambda$4(ConnWifi.Net net) {
        this.arg$1 = net;
    }

    public static InvocationHandler lambdaFactory$(ConnWifi.Net net) {
        return new ConnWifi$$Lambda$4(net);
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) {
        return ConnWifi.lambda$connectCallback$5(this.arg$1, obj, method, objArr);
    }
}
