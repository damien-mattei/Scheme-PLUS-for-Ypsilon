#!/bin/bash
# run-tests.sh : the tests of Scheme+ for Ypsilon
# each tests/<name>+.scm (Scheme+) is converted by curly-infix2prefix4ypsilon (sweet-infix2prefix4ypsilon for the files
# <name>-sweet+.scm , written in sweet-expressions) , then run by ypsilon , 4 tests at the same time ; the failed checks are
# printed (tests/rackunit.sls) , then the counts of each test ; the known differences of Ypsilon
# (tests/ypsilon-differences.scm) are counted apart. Then the test suite of the sweet-expression reader
# (run-sweet-testsuite.sps) when all the tests are run.
# Usage : tests/run-tests.sh [name ...]   (default : all the tests)
# YPSILON : the Ypsilon to use (by default the one of make , written in .ypsilon)
R=$(cd "$(dirname "$0")/.." && pwd)
export YPSILON=${YPSILON:-$(cat "$R/.ypsilon" 2>/dev/null || echo ypsilon)}
OUT=$R/tests/.out
mkdir -p "$OUT"
export R OUT
one() {
  local n=$1 parser
  if [ $n = run-sweet-testsuite ]; then
    cp "$R/tests/run-sweet-testsuite.sps" "$R/tests/sweet-testsuite.txt" "$OUT/"
  else
    case $n in *-sweet) parser=sweet-infix2prefix4ypsilon ;; *) parser=curly-infix2prefix4ypsilon ;; esac
    (cd "$R/tests" && "$R/$parser" $n+.scm > "$OUT/$n.sps" 2> "$OUT/$n.err") || { echo "$n : conversion failed" ; tail -5 "$OUT/$n.err" ; return 1 ; }
  fi
  (cd "$R/tests" && "$R/ypsilon+" "$OUT/$n.sps" < /dev/null)
}
run() { one $1 > "$OUT/$1.out" 2>&1; echo $? > "$OUT/$1.exit"; }
export -f one run
names="$*"
[ -z "$names" ] && names="$(cd "$R/tests" && ls *+.scm | sed 's/+\.scm$//') run-sweet-testsuite"
echo $names | tr ' ' '\n' | xargs -P 4 -I{} bash -c 'run {}'
status=0
for n in $names; do
  if [ $n = run-sweet-testsuite ]; then grep "tests ," "$OUT/$n.out" || cat "$OUT/$n.out"; else cat "$OUT/$n.out"; fi
  [ "$(cat "$OUT/$n.exit")" = 0 ] || { echo "$n : exit code $(cat "$OUT/$n.exit")"; status=1; }
done
exit $status
