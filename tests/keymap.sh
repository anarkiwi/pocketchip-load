#!/bin/sh
set -eu
export DISPLAY=:1
PATH="$(dirname "$0"):$PATH"
echo '[1/2] Check display and keymap'
test "$("$1")" = ':0 pocketchip'
echo '[2/2] Check setxkbmap failure propagation'
status=0
RESULT=37 "$1" >/dev/null || status=$?
test "$status" = 37
