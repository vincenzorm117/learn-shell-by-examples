#!/usr/bin/env bash
# 002: Running a script
#
# The first line, the "shebang", says which program runs this file when you
# start it as ./002_running_scripts.sh. `#!/usr/bin/env bash` finds bash on
# your PATH. A script also needs execute permission: chmod +x file.sh.
#
# Three ways to run this lesson:
#   ./run 2                                    (what the course uses)
#   bash 01_getting_started/002_running_scripts.sh    (no chmod needed)
#   ./01_getting_started/002_running_scripts.sh       (needs chmod +x)
#
# Run: ./run 2

echo "This script is $0"
echo "It is running in bash $BASH_VERSION"
