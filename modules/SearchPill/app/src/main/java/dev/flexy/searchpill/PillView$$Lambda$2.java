package dev.flexy.searchpill;

import android.view.View;

final /* synthetic */ class PillView$$Lambda$2 implements View.OnClickListener {
    private final PillView arg$1;

    private PillView$$Lambda$2(PillView pillView) {
        this.arg$1 = pillView;
    }

    public static View.OnClickListener lambdaFactory$(PillView pillView) {
        return new PillView$$Lambda$2(pillView);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        PillView.openSearch(this.arg$1.getContext());
    }
}
