#!/bin/sh
# Runs the TV script against a fake input service and a fake hook. On a PC: sh test/test.sh
cd "$(dirname "$0")" || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
export T D="$T" C="$T/cfg/keybinds.json" KEYLOG="$T/keys" LOG="$T/log" PID="$T/pid" PROC="$T/proc" TICK=1; PATH="$T:$PATH"
mkdir -p "$T/proc/77" "$T/proc/78"; : > "$T/proc/77/maps"; : > "$T/proc/78/maps"; : > "$T/keys"; echo 77 > "$T/service"
printf '#!/bin/sh\ncat "$T/service"\n' > "$T/pidof"
printf '#!/bin/sh\n[ -f "$T/refuse" ] || echo libinputhookpp.so > "$T/proc/$3/maps"\necho "$3" >> "$T/injected"\n' > "$T/ezinject"
chmod +x "$T/pidof" "$T/ezinject"
ok() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
S="$T/70-remap-lg-remote"; put() { sed "s/^MAP=.*/MAP=\"$1\"/" ../tv/70-remap-lg-remote > "$S"; }
A='"1086":{"action":"replace","keycode":28}'; B='"1044":{"action":"replace","keycode":412}'; X='"241":{"action":"exec","command":"sh /x/inputkey.sh"}'
load() { set -- test; . "$S"; }

put "1086:28 1044:412"; load
add; ok 'adds to a missing file' '[ "$(cat "$C")" = "{$B,$A}" ]'
add; ok 'adding twice changes nothing' '[ "$(cat "$C")" = "{$B,$A}" ]'
drop; ok 'drop leaves an empty list' '[ "$(cat "$C")" = "{}" ]'
echo "{$X}" > "$C"; add; ok 'keeps rules of others' '[ "$(cat "$C")" = "{$B,$A,$X}" ]'
drop; ok 'drop keeps rules of others' '[ "$(cat "$C")" = "{$X}" ]'
echo "{$X,$A}" > "$C"; put 1086:28; load; drop; ok 'drops the last rule' '[ "$(cat "$C")" = "{$X}" ]'
put 241:28; ok 'refuses a button that has another rule' '[ "$(sh "$S" check)" = "TAKEN 241" ] && [ "$(cat "$C")" = "{$X}" ]'
put 1086:28; ok 'check writes nothing' '[ "$(sh "$S" check)" = FREE ] && [ "$(cat "$C")" = "{$X}" ]'

(sleep 2; echo '[INFO] called: keyid=87, state=1 uinput_code=1086'; echo '[INFO] called: keyid=87, state=0 uinput_code=1086'; echo '[INFO] called: keyid=87, state=1 uinput_code=1086') >> "$T/keys" &
ok 'learn attaches and prints each code once' '[ "$(sh "$S" learn 4)" = "CODE 1086" ] && grep -q 77 "$T/injected"'

echo 78 > "$T/service"; sh "$S" run & loop=$!; sleep 4
ok 'attaches again after the service restarts' 'grep -q "attached to 78" "$T/log" && grep -qF "$A" "$C"'
ok 'undo removes the rule and the script' 'sh "$S" undo | grep -q "UNDO OK" && [ "$(cat "$C")" = "{$X}" ] && [ ! -f "$S" ]'
sleep 2; ok 'the loop ends after undo' '! kill -0 $loop 2>/dev/null'
put 1086:28; : > "$T/proc/78/maps"; touch "$T/refuse"; sh "$S" run & loop=$!; sleep 9
ok 'gives up when the hook does not stay' '! kill -0 $loop 2>/dev/null && grep -q "stopped:" "$T/log"'
exit "${bad:-0}"
