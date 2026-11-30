#!/bin/zsh
# Check your answers from Terminal (an alternative to Cmd+U in Xcode).
#
#   ./check.sh 1      check Lesson 01
#   ./check.sh 14     check Lesson 14
#   ./check.sh        check every lesson
#
cd "$(dirname "$0")"

if [[ -n "$1" ]]; then
  filter="Lesson$(printf '%02d' "$1")Checks"
  echo "Checking lesson $1 ... (the first run takes a minute while Swift builds everything)"
else
  filter="Checks"
  echo "Checking all lessons ... (the first run takes a minute while Swift builds everything)"
fi

xcrun swift test --filter "$filter" 2>&1 | perl -Mutf8 -CSD -ne '
  next if / started\./;
  if (/error:/)                                   { print "  ⛔ $_"; next }
  if (/Test "([^"]+)" passed/)                    { print "  ✅ $1\n"; next }
  if (/Test "([^"]+)" skipped/)                   { print "  ⏭  $1  (not started: delete its todo() line)\n"; next }
  if (/Test "([^"]+)" recorded an issue at [^:]+:\d+:\d+: (.*)/) { print "  ❌ $1: $2\n"; next }
  if (!/Test / && !/==/ && /^\S+\s+(\S.* → .*)$/) { print "       you returned: $1\n"; next }
  if (/Test run with (\d+) tests.* (passed|failed)/) { print "\n  $1 checks ran: " . ($2 eq "passed" ? "no failures 🎉" : "some failed, fix the ❌ ones and run again") . "\n" }
'
