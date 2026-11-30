"""Packs base/ (manifest, resources, assets) and classes.dex into an unsigned APK, in the
original module's order: resources.arsc and assets stored uncompressed, the rest deflated."""
import sys, zipfile, os

base, dex, out = sys.argv[1], sys.argv[2], sys.argv[3]
entries = [
    ('AndroidManifest.xml', os.path.join(base, 'AndroidManifest.xml'), zipfile.ZIP_DEFLATED),
    ('assets/xposed_init', os.path.join(base, 'assets', 'xposed_init'), zipfile.ZIP_STORED),
    ('resources.arsc', os.path.join(base, 'resources.arsc'), zipfile.ZIP_STORED),
    ('classes.dex', dex, zipfile.ZIP_DEFLATED),
]
with zipfile.ZipFile(out, 'w') as z:
    for name, path, method in entries:
        info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
        info.compress_type = method
        with open(path, 'rb') as f:
            z.writestr(info, f.read())
