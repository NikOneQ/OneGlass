package dev.flexy.controlcenter;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;

/* loaded from: classes.dex */
public final class SettingsProvider extends ContentProvider {
    static final String BACKDROP = "backdrop";
    static final int BACKDROP_CAPTURE = 1;
    static final int BACKDROP_SYSTEM = 0;
    static final String COL_APPS = "apps";
    static final String COL_BACKDROP = "backdrop";
    static final String COL_LANG = "lang";
    static final String COL_MOTION = "ios_motion";
    static final String COL_REFRACT = "glass_refract";
    static final String FONT_NAME = "font_name";
    static final String LANG = "lang";
    static final String MOTION = "ios_motion";
    static final int MOTION_DEFAULT = 1;
    static final String PREFS = "controlcenter";
    static final String REFRACT = "glass_refract";
    static final int REFRACT_DEFAULT = 0;
    static final Uri URI = Uri.parse("content://dev.flexy.controlcenter.settings");
    static final Uri FONT_URI = Uri.parse("content://dev.flexy.controlcenter.settings/font");

    static File fontFile(Context context) {
        return new File(context.getFilesDir(), "symbols.font");
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        int i;
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{"font", "lang", COL_APPS, "backdrop", "ios_motion", "glass_refract"});
        File fontFile = fontFile(getContext());
        String str3 = "";
        int i2 = BACKDROP_SYSTEM;
        int i3 = 1;
        int i4 = BACKDROP_SYSTEM;
        try {
            SharedPreferences sharedPreferences = getContext().getSharedPreferences(PREFS, BACKDROP_SYSTEM);
            i = sharedPreferences.getInt("lang", BACKDROP_SYSTEM);
            i2 = sharedPreferences.getInt("backdrop", BACKDROP_SYSTEM);
            i3 = sharedPreferences.getInt("ios_motion", 1) != 0 ? 1 : BACKDROP_SYSTEM;
            i4 = sharedPreferences.getInt("glass_refract", BACKDROP_SYSTEM) != 0 ? 1 : BACKDROP_SYSTEM;
            str3 = CtlApps.encode(sharedPreferences.getAll());
        } catch (Throwable th) {
            i = BACKDROP_SYSTEM;
        }
        Object[] objArr = new Object[6];
        objArr[BACKDROP_SYSTEM] = Long.valueOf(fontFile.isFile() ? fontFile.lastModified() : 0L);
        objArr[1] = Integer.valueOf(i);
        objArr[2] = str3;
        objArr[3] = Integer.valueOf(i2);
        objArr[4] = Integer.valueOf(i3);
        objArr[5] = Integer.valueOf(i4);
        matrixCursor.addRow(objArr);
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        File fontFile = fontFile(getContext());
        if ("/font".equals(uri.getPath()) && fontFile.isFile()) {
            return ParcelFileDescriptor.open(fontFile, 268435456);
        }
        throw new FileNotFoundException();
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return BACKDROP_SYSTEM;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return BACKDROP_SYSTEM;
    }
}
