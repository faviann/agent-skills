#!/usr/bin/env bash
# Tests watch-store.sh against a stub herdr: a new write wakes it, silence keeps it waiting,
# and a missing orchestrator ends it.
set -u
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/bin" "$tmp/store"
cat > "$tmp/bin/herdr" <<'STUB'
#!/usr/bin/env bash
[ "$1 $2" = "agent get" ] && [ "$3" = "alive" ]
STUB
chmod +x "$tmp/bin/herdr"
export PATH="$tmp/bin:$PATH"
fail=0
check() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: expected $3, got $2"; fail=1; fi; }

( sleep 1; echo q > "$tmp/store/questions.md" ) &
out=$("$here/watch-store.sh" "$tmp/store" alive 1); code=$?
check "a new question wakes it" "$code:$out" "0:new: questions.md"

timeout 3 "$here/watch-store.sh" "$tmp/store" alive 1 >/dev/null; code=$?
check "an already-read file keeps it waiting" "$code" "124"

( sleep 1; echo c > "$tmp/store/catchup.md" ) &
out=$("$here/watch-store.sh" "$tmp/store" alive 1); code=$?
check "a catch-up wakes it" "$code:$out" "0:new: catchup.md"

out=$("$here/watch-store.sh" "$tmp/store" gone 1); code=$?
check "a missing orchestrator ends it" "$code:$out" "2:gone: gone"

exit $fail
