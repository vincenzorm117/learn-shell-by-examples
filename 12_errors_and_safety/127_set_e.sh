#!/usr/bin/env bash
# 127: Stopping at the first error: set -e
#
# By default a script carries on after a command fails, so one failure can
# lead to worse ones (think of `cd` failing before an `rm`). `set -e` makes
# the script exit as soon as a command fails, with that command's status.
#
# This lesson fails on purpose: it stops at `false`, with status 1.
#
# Run: ./run 127
# verify: fails

echo "without set -e, a failure is just reported:"
false
echo "  ...and the script carries on (status was $?)"

# The careful way without set -e: check each important command yourself.
cd /no/such/folder 2>/dev/null || echo "  cd failed, so we would stop here"

set -e
echo "with set -e:"
echo "  this runs"
false
echo "  this never runs"

# cd "$build_dir"; rm -rf ./*   # PITFALL: without set -e or a check, a failed cd empties the CURRENT folder instead

# TRY IT: run `./run 127; echo "status: $?"`. Then change `false` to
# `ls /no/such/folder` and see which status the script ends with.
