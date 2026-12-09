#!/usr/bin/env python3
"""Checks that every method / field reference to the module's own classes in smali/ exists (name + signature,
looked up through superclasses inside the module). usage: linkcheck.py smali"""
import os, re, sys
root = sys.argv[1]
cls = {}
for d, _, fs in os.walk(root):
    for f in fs:
        if not f.endswith('.smali'):
            continue
        s = open(os.path.join(d, f)).read()
        name = re.search(r'^\.class .*?(L[^;]+;)', s, re.M).group(1)
        sup = re.search(r'^\.super (L[^;]+;)', s, re.M)
        meths = set(re.findall(r'^\.method (?:[\w-]+ )*(\S+\(.*)$', s, re.M))
        fields = set(m.split(' = ')[0].split()[-1] for m in re.findall(r'^\.field .*$', s, re.M))
        cls[name] = (sup.group(1) if sup else None, meths, fields, s)
bad = []
ref = re.compile(r'(Ldev/flexy/controlcenter/[^;\s]+;)->([^\s(:]+)(\([^)\s]*\)\S+|:\S+)')
for name, (_, _, _, s) in cls.items():
    for m in ref.finditer(s):
        owner, member, sig = m.groups()
        c, found = owner, False
        while c in cls:
            sup, meths, fields, _ = cls[c]
            if (sig.startswith('(') and member + sig in meths) or (sig.startswith(':') and member + sig in fields):
                found = True
                break
            c = sup
        if c is not None and c not in cls:
            found = True  # inherited from a framework class: not checked here
        if not found and owner in cls:
            bad.append(f'{name} -> {owner}->{member}{sig}')
        elif owner not in cls:
            bad.append(f'{name} -> missing class {owner}')
for b in sorted(set(bad)):
    print(b)
print(f'{len(set(bad))} unresolved references')
