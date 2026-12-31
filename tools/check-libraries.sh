#!/bin/bash
# Loads each library of Scheme+ alone in Ypsilon : tools/check-libraries.sh (after make)
D=$(cd "$(dirname "$0")/.." && pwd); cd "$D/tests" || exit 1
T=$(mktemp -d) || exit 1
one() { # directory , library name
  p=$1/$(echo "$2" | tr ' /()' '____').sps
  echo "(import (only (rnrs) display) (prefix $2 loaded:)) (display \"LOADED\")" > "$p"
  ../ypsilon+ "$p" < /dev/null > "$p.out" 2>&1
  grep -aq '^LOADED' "$p.out" || { echo "$2 : NOT LOADED"; head -${LINES_SHOWN:-12} "$p.out"; }; }
export -f one
names=$(sed -n 's/^(library *\(([^()]*)\).*/\1/p' ../Scheme+/*.sls ../Scheme+.sls ../SRFI-105/*.sls ../SRFI-110/*.sls)
echo "$names" | tr '\n' '\0' | xargs -0 -P 8 -I{} bash -c 'one "$0" "$1"' "$T" {} > "$T/report"
cat "$T/report"; n=$(grep -c 'NOT LOADED' "$T/report")
echo "$(echo "$names" | wc -l) libraries , $n not loaded"; [ "$n" = 0 ]
