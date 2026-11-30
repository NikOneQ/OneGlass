package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RenderNode;

/* loaded from: classes.dex */
final class NodeCanvas {
    private NodeCanvas() {
    }

    static Canvas begin(RenderNode renderNode, int i, int i2) {
        return renderNode.beginRecording(i, i2);
    }
}
