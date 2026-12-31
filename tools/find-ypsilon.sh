#!/bin/bash
# Checks the Ypsilon given (version 2.0.9 or later) and writes its full path in .ypsilon , where the scripts find it (make does it) :
# tools/find-ypsilon.sh ypsilon
D=$(cd "$(dirname "$0")/.." && pwd)
P=$(command -v "$1") || { echo "$1 not found ; give the path of Ypsilon : make YPSILON=/path/to/ypsilon" >&2; exit 1; }
V=$("$P" --version < /dev/null 2>&1 | sed -n 's/^ypsilon-\([0-9][0-9.]*\).*/\1/p' | head -1)
if [ -z "$V" ] || ! printf '2.0.9\n%s\n' "$V" | sort -V -C; then
  echo "Scheme+ for Ypsilon needs Ypsilon 2.0.9 or later : $P gives the version '$V'" >&2
  exit 1
fi
P=$(cd "$(dirname "$P")" && pwd)/$(basename "$P")
[ "$(cat "$D/.ypsilon" 2> /dev/null)" = "$P" ] && exit 0 # checked before
# without tools/ypsilon-jit.patch the native code compiled by Ypsilon loses its variables after a call of a port made in Scheme
T=$(mktemp -d) || exit 1
cat > "$T/check.sps" <<'EOS'
(import (rnrs))
(define port (make-custom-textual-output-port "nowhere" (lambda (s start count) count) #f #f #f))
(define (call f x) (f x))
(define (test x y) (display x port) (call (lambda (z) (list x y z)) 3))
(let loop ((k 0))
  (if (< k 100000)
      (if (equal? (test 1 2) '(1 2 3)) (loop (+ k 1)) (display "wrong"))
      (display "right")))
EOS
bad=
for i in 1 2 3; do
  R=$( ("$P" --r6rs --top-level-program --disable-acc "$T/check.sps" < /dev/null) 2>/dev/null)
  [ "$R" = right ] || bad=yes
done 2> /dev/null # the message of a crash
rm -rf "$T"
[ -z "$bad" ] || { echo "the native code of this Ypsilon can give wrong results or stop : build it with tools/ypsilon-jit.patch (see README.md)" >&2; exit 1; }
echo "$P" > "$D/.ypsilon"
