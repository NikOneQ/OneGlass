#!/usr/bin/env python3
"""zipalign -p 4 stand-in (for hosts without build-tools): rewrites the APK with every stored entry's data
4-byte aligned (padding in the local header's extra field). usage: align.py in.apk out.apk"""
import sys, zipfile
src, dst = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(src) as zi, open(dst, 'wb') as raw:
    with zipfile.ZipFile(raw, 'w') as zo:
        for info in zi.infolist():
            data = zi.read(info)
            n = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            n.compress_type = info.compress_type
            n.external_attr = info.external_attr
            if info.compress_type == zipfile.ZIP_STORED:
                off = raw.tell() + 30 + len(info.filename.encode())
                pad = (-off) % 4
                n.extra = b'\x00' * pad  # zero padding, as zipalign does
            zo.writestr(n, data)
with zipfile.ZipFile(dst) as z:
    for i in z.infolist():
        if i.compress_type == zipfile.ZIP_STORED:
            assert (i.header_offset + 30 + len(i.filename.encode()) + len(i.extra)) % 4 == 0, i.filename
print(dst)
