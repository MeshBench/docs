#!/usr/bin/env python3
"""Every link and picture in a built site leads to a file that is there."""
import os
import re
import sys

root = os.path.abspath(sys.argv[1])
bad = pages = 0
for folder, _, files in os.walk(root):
    for name in files:
        if not name.endswith(".html"):
            continue
        pages += 1
        text = open(os.path.join(folder, name)).read()
        # A script builds links out of pieces, and a piece is not a link.
        text = re.sub(r"<script.*?</script>", "", text, flags=re.S)
        for ref in set(re.findall(r'(?:href|src)="([^"#?]+)', text)):
            if re.match(r"[a-z]+:|/|%|\$", ref):
                continue
            target = os.path.normpath(os.path.join(folder, ref))
            if os.path.isdir(target):
                target = os.path.join(target, "index.html")
            if not os.path.isfile(target):
                bad += 1
                print("%s links to %s, which is not there"
                      % (os.path.relpath(os.path.join(folder, name), root), ref))
print(pages, "pages,", bad, "broken")
sys.exit(1 if bad else 0)
