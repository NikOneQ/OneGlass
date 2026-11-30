package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class EditGallery$$Lambda$2 implements Runnable {
    private final EditGallery arg$1;
    private final String arg$2;
    private final CCView arg$3;

    private EditGallery$$Lambda$2(EditGallery editGallery, String str, CCView cCView) {
        this.arg$1 = editGallery;
        this.arg$2 = str;
        this.arg$3 = cCView;
    }

    public static Runnable lambdaFactory$(EditGallery editGallery, String str, CCView cCView) {
        return new EditGallery$$Lambda$2(editGallery, str, cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditGallery.lambda$sectionMenu$1(this.arg$1, this.arg$2, this.arg$3);
    }
}
