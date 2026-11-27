package com.monotonnoe.oneglass.engine;

import java.util.Comparator;
import java.util.Map;

final /* synthetic */ class SettingsActivity$$Lambda$41 implements Comparator {
    private final Map arg$1;

    private SettingsActivity$$Lambda$41(Map map) {
        this.arg$1 = map;
    }

    public static Comparator lambdaFactory$(Map map) {
        return new SettingsActivity$$Lambda$41(map);
    }

    @Override // java.util.Comparator
    public int compare(Object obj, Object obj2) {
        return SettingsActivity.lam$pickAppForIcon$44(this.arg$1, (String) obj, (String) obj2);
    }
}
