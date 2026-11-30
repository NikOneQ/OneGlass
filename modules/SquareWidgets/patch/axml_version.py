import sys, struct
# usage: axml_version.py IN OUT NEW_CODE NEW_NAME  (NEW_NAME must have the old name's length)
data = bytearray(open(sys.argv[1], 'rb').read())
new_code, new_name = int(sys.argv[3]), sys.argv[4]
assert struct.unpack_from('<HHI', data, 0)[0] == 0x0003
pos = 8
strings = []; utf8 = False; pool = None; resmap = []
while pos < len(data):
    ctype, hsize, csize = struct.unpack_from('<HHI', data, pos)
    if ctype == 0x0001:
        count, styles, flags, sstart, _ = struct.unpack_from('<IIIII', data, pos + 8)
        utf8 = bool(flags & 0x100)
        offs = struct.unpack_from('<%dI' % count, data, pos + hsize)
        base = pos + sstart
        for o in offs:
            p = base + o
            if utf8:
                n = data[p]; p += 2 if n & 0x80 else 1          # utf-16 length
                n = data[p]; q = p + (2 if n & 0x80 else 1)      # utf-8 length
                if n & 0x80: n = ((n & 0x7f) << 8) | data[p + 1]
                strings.append((q, n, bytes(data[q:q + n]).decode('utf-8')))
            else:
                n = struct.unpack_from('<H', data, p)[0]; q = p + 2
                strings.append((q, n, bytes(data[q:q + 2 * n]).decode('utf-16-le')))
    elif ctype == 0x0180:
        resmap = list(struct.unpack_from('<%dI' % ((csize - hsize) // 4), data, pos + hsize))
    elif ctype == 0x0102:
        name = struct.unpack_from('<I', data, pos + 20)[0]
        astart, asize, acount = struct.unpack_from('<HHH', data, pos + 24)
        if strings[name][2] == 'manifest':
            for i in range(acount):
                a = pos + 16 + astart + i * asize
                ns, an, raw, vsize, _, vtype, vdata = struct.unpack_from('<IIIHBBI', data, a)
                rid = resmap[an] if an < len(resmap) else None
                if rid == 0x0101021b:
                    print('versionCode', vdata, '->', new_code, 'type', hex(vtype))
                    assert vtype in (0x10, 0x11)
                    struct.pack_into('<I', data, a + 16, new_code)
                elif rid == 0x0101021c:
                    q, n, old = strings[vdata]
                    print('versionName', old, '->', new_name, 'raw', raw)
                    assert len(new_name) == len(old) and raw in (vdata, 0xFFFFFFFF)
                    enc = new_name.encode('utf-8' if utf8 else 'utf-16-le')
                    data[q:q + len(enc)] = enc
    pos += csize if ctype != 0x0003 else 8
open(sys.argv[2], 'wb').write(data)
