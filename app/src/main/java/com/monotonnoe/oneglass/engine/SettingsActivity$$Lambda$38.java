package com.monotonnoe.oneglass.engine;

import android.graphics.ImageDecoder;

final /* synthetic */ class SettingsActivity$$Lambda$38 implements ImageDecoder.OnHeaderDecodedListener {
    static final SettingsActivity$$Lambda$38 instance = new SettingsActivity$$Lambda$38();

    private SettingsActivity$$Lambda$38() {
    }

    @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
    public void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        SettingsActivity.lam$storePicture$41(imageDecoder, imageInfo, source);
    }
}
