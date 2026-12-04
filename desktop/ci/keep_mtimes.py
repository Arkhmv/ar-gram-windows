"""Keep source file times stable between CI runs, so MSBuild only recompiles what changed.

A fresh checkout gives every file the current time, which would make MSBuild rebuild
everything even when the compiled objects come from the cache. This script remembers,
for every source file, its content hash and the time it was first seen with that content
(in <out>/argram_mtimes.json, which is cached together with the objects). Unchanged files
get their remembered time back; changed or new files keep "now" and are recorded.

Usage: python keep_mtimes.py <source root> <out dir>
"""
import hashlib
import json
import os
import sys
import time

root, out = (os.path.abspath(p) for p in sys.argv[1:3])
manifest_path = os.path.join(out, 'argram_mtimes.json')
try:
    with open(manifest_path, encoding='utf-8') as f:
        old = json.load(f)
except (OSError, ValueError):
    old = {}

now = time.time()
new, kept, changed = {}, 0, 0
for dirpath, dirnames, filenames in os.walk(root):
    dirnames[:] = [d for d in dirnames if d != '.git' and os.path.join(dirpath, d) != out]
    for name in filenames:
        path = os.path.join(dirpath, name)
        if os.path.islink(path):
            continue
        rel = os.path.relpath(path, root).replace('\\', '/')
        h = hashlib.sha1()
        with open(path, 'rb') as f:
            for chunk in iter(lambda: f.read(1 << 20), b''):
                h.update(chunk)
        digest = h.hexdigest()
        prev = old.get(rel)
        if prev and prev[0] == digest:
            os.utime(path, (prev[1], prev[1]))
            new[rel] = prev
            kept += 1
        else:
            new[rel] = [digest, now]
            changed += 1

os.makedirs(out, exist_ok=True)
with open(manifest_path, 'w', encoding='utf-8') as f:
    json.dump(new, f)
print(f'keep_mtimes: {kept} unchanged, {changed} new or changed')
