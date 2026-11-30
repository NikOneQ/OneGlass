package dev.flexy.controlcenter;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$6 implements InvocationHandler {
    private static final ConnState$$Lambda$6 instance = new ConnState$$Lambda$6();

    private ConnState$$Lambda$6() {
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) {
        return ConnState.lambda$setHotspot$10(obj, method, objArr);
    }
}
