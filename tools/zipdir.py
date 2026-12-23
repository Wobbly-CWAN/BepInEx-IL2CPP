# Zips a folder reproducibly: sorted entries, deflate 9, fixed timestamps, no folder entries.
import os
import sys
import zipfile

src, out = sys.argv[1], sys.argv[2]
files = []
for root, _, names in os.walk(src):
    for name in names:
        path = os.path.join(root, name)
        files.append((os.path.relpath(path, src).replace(os.sep, "/"), path))
os.makedirs(os.path.dirname(out) or ".", exist_ok=True)
with zipfile.ZipFile(out, "w") as z:
    for arc, path in sorted(files):
        info = zipfile.ZipInfo(arc, date_time=(2026, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        info.external_attr = 0o644 << 16
        with open(path, "rb") as f:
            z.writestr(info, f.read(), compresslevel=9)
