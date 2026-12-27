#!/bin/sh
# Put both manuals together as they are served.
#
#   tools/site.sh OUT OLD
#
# OUT/     the MeshBench 0.5 manual, built in OLD (a checkout of the 0.x branch)
# OUT/3/   the MeshBench 3 manual, built here
#
# Pages only MeshBench 3 has were once served at the root, so each leaves a
# page behind that goes on to its new address, fragment and all.
set -eu
out=$1 old=$2
here=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$out/3"
put() { (cd "$1" && cp -r ./*.html search-index.json images brand "$2/"); }
out=$(cd "$out" && pwd)
put "$old" "$out"
put "$here" "$out/3"
for f in "$out"/3/*.html; do
  name=${f##*/}
  [ -e "$out/$name" ] && continue
  cat > "$out/$name" <<HTML
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><title>Moved to the MeshBench 3 manual</title>
<link rel="canonical" href="3/$name">
<script>location.replace("3/$name" + location.hash)</script>
<meta http-equiv="refresh" content="0; url=3/$name"></head>
<body><p>This page is in the <a href="3/$name">MeshBench 3 manual</a>.</p></body></html>
HTML
done
