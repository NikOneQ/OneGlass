package dev.flexy.searchpill;

import android.content.SharedPreferences;
import java.io.File;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

final class FontAxes {

    static final class Axis {
        final float def;
        final float max;
        final float min;
        final String tag;

        Axis(String str, float f, float f2, float f3) {
            this.tag = str;
            this.min = f;
            this.def = f2;
            this.max = f3;
        }
    }

    private FontAxes() {
    }

    /** The variation axes of a font file (its 'fvar' table); a collection's first font. */
    static List<Axis> read(File file) {
        List<Axis> axes = new ArrayList<>();
        try (RandomAccessFile f = new RandomAccessFile(file, "r")) {
            if (f.readInt() == 0x74746366) { // 'ttcf'
                f.readInt(); // version
                f.readInt(); // number of fonts
                f.seek((f.readInt() & 0xFFFFFFFFL) + 4);
            }
            int tables = f.readUnsignedShort();
            f.skipBytes(6);
            long fvar = -1;
            for (int i = 0; i < tables; i++) {
                int tag = f.readInt();
                f.readInt(); // checksum
                long offset = f.readInt() & 0xFFFFFFFFL;
                f.readInt(); // length
                if (tag == 0x66766172) fvar = offset; // 'fvar'
            }
            if (fvar < 0) return axes;
            f.seek(fvar + 4);
            int axesAt = f.readUnsignedShort();
            f.readUnsignedShort(); // reserved
            int count = f.readUnsignedShort();
            int axisSize = f.readUnsignedShort();
            for (int i = 0; i < count; i++) {
                f.seek(axesAt + fvar + (long) i * axisSize);
                byte[] tag = new byte[4];
                f.readFully(tag);
                float min = f.readInt() / 65536f;
                float def = f.readInt() / 65536f;
                float max = f.readInt() / 65536f;
                if (max > min) axes.add(new Axis(new String(tag, "ISO-8859-1"), min, def, max));
            }
        } catch (Exception e) {
            // A damaged file: the axes read so far.
        }
        return axes;
    }

    static String settings(List<Axis> list, SharedPreferences sharedPreferences) {
        StringBuilder sb = new StringBuilder();
        for (Axis axis : list) {
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append('\'').append(axis.tag).append("' ").append(String.format(Locale.ROOT, "%.1f", Float.valueOf(sharedPreferences.getFloat(key(axis), axis.def))));
        }
        return sb.toString();
    }

    static String key(Axis axis) {
        return "axis_" + axis.tag;
    }
}
