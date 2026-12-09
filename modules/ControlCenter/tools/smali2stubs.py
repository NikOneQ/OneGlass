#!/usr/bin/env python3
"""Compile-only class-file stubs from a baksmali tree.

usage: smali2stubs.py <smali_dir> <out_dir> [--skip <class-prefix>]...

Every .smali class becomes a .class file with the same name, flags, super class,
interfaces, fields (constant values kept) and method signatures (no code: concrete
methods are marked native), plus Signature, Exceptions and InnerClasses attributes,
so javac can compile sources against the module as it is (generics and nested
classes included). The output is for javac's classpath only, never for running.
"""
import os, re, struct, sys

FLAGS = {
    'public': 0x1, 'private': 0x2, 'protected': 0x4, 'static': 0x8, 'final': 0x10,
    'synchronized': 0x20, 'volatile': 0x40, 'bridge': 0x40, 'transient': 0x80,
    'varargs': 0x80, 'native': 0x100, 'interface': 0x200, 'abstract': 0x400,
    'strictfp': 0x800, 'synthetic': 0x1000, 'annotation': 0x2000, 'enum': 0x4000,
    'constructor': 0, 'declared-synchronized': 0,
}


def flags(words):
    f = 0
    for w in words:
        f |= FLAGS.get(w, 0)
    return f


def unescape(s):
    return bytes(s, 'utf-8').decode('unicode_escape').encode('latin-1').decode('utf-8', 'replace')


class Pool:
    def __init__(self):
        self.items, self.index = [], {}

    def _add(self, key, data, wide=False):
        if key in self.index:
            return self.index[key]
        i = len(self.items) + 1
        self.items.append(data)
        if wide:
            self.items.append(None)
        self.index[key] = i
        return i

    def utf8(self, s):
        b = s.encode('utf-8').replace(b'\x00', b'\xc0\x80')
        return self._add(('u', s), b'\x01' + struct.pack('>H', len(b)) + b)

    def cls(self, internal):
        return self._add(('c', internal), b'\x07' + struct.pack('>H', self.utf8(internal)))

    def const(self, t, v):
        if t == 'I':
            return self._add(('I', v), b'\x03' + struct.pack('>i', v))
        if t == 'F':
            return self._add(('F', v), b'\x04' + struct.pack('>f', v))
        if t == 'J':
            return self._add(('J', v), b'\x05' + struct.pack('>q', v), True)
        if t == 'D':
            return self._add(('D', v), b'\x06' + struct.pack('>d', v), True)
        return self._add(('S', v), b'\x08' + struct.pack('>H', self.utf8(v)))

    def bytes(self):
        return struct.pack('>H', len(self.items) + 1) + b''.join(x for x in self.items if x is not None)


def attr(pool, name, data):
    return struct.pack('>HI', pool.utf8(name), len(data)) + data


def parse_value(t, raw):
    raw = raw.strip()
    try:
        if t in 'BSCIZ':
            if raw in ('true', 'false'):
                return 'I', int(raw == 'true')
            if raw.startswith("'"):
                return 'I', ord(unescape(raw[1:-1]))
            v = int(raw.rstrip('tsTS'), 0) if raw.lower().rstrip('ts').lstrip('-').startswith('0x') or raw.rstrip('tsTS').lstrip('-').isdigit() else None
            return ('I', v) if v is not None else None
        if t == 'J':
            return 'J', int(raw.rstrip('Ll'), 0)
        if t == 'F':
            return 'F', float(raw.rstrip('fF'))
        if t == 'D':
            return 'D', float(raw.rstrip('dD'))
        if t == 'Ljava/lang/String;' and raw.startswith('"'):
            return 'S', unescape(raw[1:-1])
    except ValueError:
        return None
    return None


def parse(path):
    c = {'fields': [], 'methods': [], 'ifaces': [], 'inner': None, 'members': [], 'sig': None, 'enclosing': None}
    lines = open(path, encoding='utf-8').read().split('\n')
    i, target = 0, c
    while i < len(lines):
        s = lines[i].strip()
        i += 1
        if s.startswith('.class '):
            w = s.split()
            c['name'] = w[-1][1:-1]
            c['flags'] = flags(w[1:-1])
        elif s.startswith('.super '):
            c['super'] = s.split()[1][1:-1]
        elif s.startswith('.implements '):
            c['ifaces'].append(s.split()[1][1:-1])
        elif s.startswith('.field '):
            m = re.match(r'\.field ((?:[\w-]+ )*)([^ :]+):(\S+)(?: = (.*))?$', s)
            f = {'flags': flags(m.group(1).split()), 'name': m.group(2), 'type': m.group(3), 'sig': None, 'val': None}
            if m.group(4) is not None and f['flags'] & 0x18 == 0x18:
                f['val'] = parse_value(f['type'], m.group(4))
            c['fields'].append(f)
            target = f
        elif s.startswith('.end field'):
            target = c
        elif s.startswith('.method '):
            m = re.match(r'\.method ((?:[\w-]+ )*)(\S+?)(\(.*)$', s)
            mm = {'flags': flags(m.group(1).split()), 'name': m.group(2), 'desc': m.group(3), 'sig': None, 'throws': []}
            c['methods'].append(mm)
            target = mm
        elif s.startswith('.end method'):
            target = c
        elif s.startswith('.annotation system Ldalvik/annotation/'):
            kind = s.split('Ldalvik/annotation/')[1].rstrip(';')
            body = []
            while not lines[i].strip().startswith('.end annotation'):
                body.append(lines[i].strip())
                i += 1
            i += 1
            text = '\n'.join(body)
            if kind == 'Signature':
                target['sig'] = ''.join(unescape(x) for x in re.findall(r'"((?:[^"\\]|\\.)*)"', text))
            elif kind == 'Throws':
                target['throws'] = re.findall(r'L([^;]+);', text)
            elif kind == 'InnerClass' and target is c:
                acc = int(re.search(r'accessFlags = (0x[0-9a-f]+|\d+)', text).group(1), 0)
                nm = re.search(r'name = (null|"(.*)")', text)
                c['inner'] = (acc, None if nm.group(1) == 'null' else unescape(nm.group(2)))
            elif kind == 'MemberClasses' and target is c:
                c['members'] = re.findall(r'L([^;]+);', text)
            elif kind == 'EnclosingClass' and target is c:
                c['enclosing'] = re.search(r'L([^;]+);', text).group(1)
            elif kind == 'EnclosingMethod' and target is c:
                c['enclosing'] = re.search(r'L([^;]+);->', text).group(1)
    return c


def write(c, classes, out):
    p = Pool()
    this = p.cls(c['name'])
    sup = p.cls(c['super']) if c.get('super') else 0
    ifs = [p.cls(x) for x in c['ifaces']]
    body = b''
    fl = b''
    for f in c['fields']:
        attrs = []
        if f['sig']:
            attrs.append(attr(p, 'Signature', struct.pack('>H', p.utf8(f['sig']))))
        if f['val']:
            attrs.append(attr(p, 'ConstantValue', struct.pack('>H', p.const(*f['val']))))
        fl += struct.pack('>HHHH', f['flags'] & 0x50df, p.utf8(f['name']), p.utf8(f['type']), len(attrs)) + b''.join(attrs)
    ml = b''
    n_m = 0
    for m in c['methods']:
        if m['name'] == '<clinit>':
            continue
        fl_m = m['flags'] & 0x1dff
        if not fl_m & 0x500:
            fl_m |= 0x100  # native: no Code attribute needed
        attrs = []
        if m['sig']:
            attrs.append(attr(p, 'Signature', struct.pack('>H', p.utf8(m['sig']))))
        if m['throws']:
            attrs.append(attr(p, 'Exceptions', struct.pack('>H', len(m['throws'])) + b''.join(struct.pack('>H', p.cls(t)) for t in m['throws'])))
        ml += struct.pack('>HHHH', fl_m, p.utf8(m['name']), p.utf8(m['desc']), len(attrs)) + b''.join(attrs)
        n_m += 1
    cattrs = []
    if c['sig']:
        cattrs.append(attr(p, 'Signature', struct.pack('>H', p.utf8(c['sig']))))
    entries = []
    def entry(name):
        k = classes.get(name)
        if not k or not k['inner']:
            return
        acc, simple = k['inner']
        outer = k['enclosing'] if simple is not None and k['enclosing'] and name in classes.get(k['enclosing'], {}).get('members', []) else None
        entries.append(struct.pack('>HHHH', p.cls(name), p.cls(outer) if outer else 0, p.utf8(simple) if simple else 0, acc & 0x761f))
    if c['inner']:
        entry(c['name'])
    for mname in c['members']:
        entry(mname)
    if entries:
        cattrs.append(attr(p, 'InnerClasses', struct.pack('>H', len(entries)) + b''.join(entries)))
    cflags = c['flags']
    if not cflags & 0x200:
        cflags |= 0x20  # ACC_SUPER
    tail = (struct.pack('>HHH', cflags & 0x7631, this, sup) + struct.pack('>H', len(ifs)) + b''.join(struct.pack('>H', x) for x in ifs)
            + struct.pack('>H', len(c['fields'])) + fl + struct.pack('>H', n_m) + ml + struct.pack('>H', len(cattrs)) + b''.join(cattrs))
    data = b'\xca\xfe\xba\xbe' + struct.pack('>HH', 0, 52) + p.bytes() + tail
    path = os.path.join(out, c['name'] + '.class')
    os.makedirs(os.path.dirname(path), exist_ok=True)
    open(path, 'wb').write(data)


def main():
    src, out = sys.argv[1], sys.argv[2]
    skip = [sys.argv[i + 1] for i, a in enumerate(sys.argv) if a == '--skip']
    classes = {}
    for root, _, files in os.walk(src):
        for fn in files:
            if fn.endswith('.smali'):
                c = parse(os.path.join(root, fn))
                classes[c['name']] = c
    n = 0
    for name, c in classes.items():
        if any(name == s or name.startswith(s + '$') for s in skip):
            continue
        write(c, classes, out)
        n += 1
    print(f'{n} stub classes in {out}')


if __name__ == '__main__':
    main()
