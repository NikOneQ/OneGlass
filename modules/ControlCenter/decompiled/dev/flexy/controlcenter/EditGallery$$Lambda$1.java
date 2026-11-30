package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class EditGallery$$Lambda$1 implements Runnable {
    private final EditGallery arg$1;
    private final CCView arg$2;

    private EditGallery$$Lambda$1(EditGallery editGallery, CCView cCView) {
        this.arg$1 = editGallery;
        this.arg$2 = cCView;
    }

    public static Runnable lambdaFactory$(EditGallery editGallery, CCView cCView) {
        return new EditGallery$$Lambda$1(editGallery, cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        EditGallery.lambda$sectionMenu$0(this.arg$1, this.arg$2);
    }
}
