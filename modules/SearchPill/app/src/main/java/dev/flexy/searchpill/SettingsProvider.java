package dev.flexy.searchpill;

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

public final class SettingsProvider extends ContentProvider {
    static final String FONT_NAME = "font_name";
    static final String LANG = "label_lang";
    static final String PREFS = "searchpill";
    static final Uri URI = Uri.parse("content://dev.flexy.searchpill.settings");
    static final String[] KEYS = {"offset_y", "offset_x", "scale", "text_size", "width"};
    static final int[] DEFAULTS = {0, 0, 100, 44, 88};
    static final int[] MIN = {-300, -200, 50, 25, 50};
    static final int[] MAX = {300, 200, 200, 60, 150};
    static final Uri FONT_URI = Uri.parse("content://dev.flexy.searchpill.settings/font");

    static File fontFile(Context context) {
        return new File(context.getFilesDir(), "pill.font");
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    static int[] values(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
        int[] iArr = new int[KEYS.length];
        for (int i = 0; i < iArr.length; i++) {
            iArr[i] = sharedPreferences.getInt(KEYS[i], DEFAULTS[i]);
        }
        return iArr;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        String str3;
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{KEYS[0], KEYS[1], KEYS[2], KEYS[3], "font", "variation", KEYS[4], "lang"});
        int[] values = values(getContext());
        File fontFile = fontFile(getContext());
        if (fontFile.isFile()) {
            str3 = FontAxes.settings(FontAxes.read(fontFile), getContext().getSharedPreferences(PREFS, 0));
        } else {
            str3 = "";
        }
        String string = getContext().getSharedPreferences(PREFS, 0).getString(LANG, "");
        Object[] objArr = new Object[8];
        objArr[0] = Integer.valueOf(values[0]);
        objArr[1] = Integer.valueOf(values[1]);
        objArr[2] = Integer.valueOf(values[2]);
        objArr[3] = Integer.valueOf(values[3]);
        objArr[4] = Long.valueOf(fontFile.isFile() ? fontFile.lastModified() : 0L);
        objArr[5] = str3;
        objArr[6] = Integer.valueOf(values[4]);
        objArr[7] = string;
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
        return 0;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
