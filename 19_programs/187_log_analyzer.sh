#!/usr/bin/env bash
# 187: Program: log analyzer
#
# Reads a log file with lines like "2024-05-01 10:15:02 ERROR db: timeout"
# and prints a short report: lines per level, the busiest hour, and the most
# common messages of one level. With no file it uses a small sample log kept
# in the script itself, in a heredoc, so you can try it straight away.
#
# Try: ./run 187 -l WARN
#      ./run 187 -t 1 some.log
#      grep 05-02 some.log | ./run 187 -    (- means: read stdin)
#
# Run: ./run 187

set -euo pipefail
export LC_ALL=C

program=logstat

usage() {
    cat <<EOF
usage: $program [-l LEVEL] [-t N] [FILE | -]

Summarizes a log whose lines look like: DATE TIME LEVEL message
With no FILE, a built-in sample log is used; with -, stdin is read.

  -l LEVEL   which level's messages to list (default ERROR)
  -t N       how many messages to list (default 3)
  -h         show this help
EOF
}

die() {
    printf '%s: %s\n' "$program" "$1" >&2
    exit 2
}

sample_log() {
    cat <<'EOF'
2024-05-01 09:58:12 INFO  server: started on port 8080
2024-05-01 10:01:40 INFO  http: GET /index.html
2024-05-01 10:02:03 WARN  cache: miss rate above 50%
2024-05-01 10:05:51 ERROR db: connection refused
2024-05-01 10:05:52 ERROR db: connection refused
2024-05-01 10:06:30 INFO  http: GET /about.html
2024-05-01 10:12:09 ERROR http: template not found
2024-05-01 10:30:00 INFO  cron: nightly report sent
2024-05-01 11:00:14 WARN  disk: 85% full
2024-05-01 11:02:44 INFO  http: GET /index.html
this line is not in the log format
2024-05-01 11:15:20 ERROR db: connection refused
2024-05-01 11:40:00 WARN  disk: 90% full
EOF
}

# report <level> <top n>: reads the log on stdin and prints the report.
report() {
    local level=$1 top=$2 log
    log=$(cat)   # keep the input, because we go over it twice

    # Pass 1: one awk program counts everything. A good line has a date, a
    # time and a level in capitals; others are only counted as skipped.
    awk '
        NF == 0 { next }   # blank lines do not count at all
        $1 ~ /^[0-9-]+$/ && $2 ~ /^[0-9:]+$/ && $3 ~ /^[A-Z]+$/ {
            lines++
            per_level[$3]++
            hour = substr($2, 1, 2)
            per_hour[hour]++
            if (per_hour[hour] > per_hour[busiest]) busiest = hour
            next
        }
        { skipped++ }
        END {
            printf "%d lines read, %d skipped\n", lines, skipped
            print "by level:"
            # Fixed order for the usual levels, then any others.
            split("ERROR WARN INFO DEBUG", order, " ")
            for (i = 1; i <= 4; i++)
                if (order[i] in per_level) {
                    printf "  %-6s %3d\n", order[i], per_level[order[i]]
                    delete per_level[order[i]]
                }
            for (l in per_level) printf "  %-6s %3d\n", l, per_level[l]
            if (lines) printf "busiest hour: %s:00 (%d lines)\n", busiest, per_hour[busiest]
        }
    ' <<<"$log"

    # Pass 2: the most common messages of one level. The message is
    # everything after the third field.
    echo "top $level messages:"
    awk -v level="$level" '
        $3 == level { $1 = $2 = $3 = ""; sub(/^ +/, ""); print }
    ' <<<"$log" |
        sort | uniq -c | sort -k1,1nr -k2 |
        awk -v n="$top" '
            NR <= n { count = $1; sub(/^ *[0-9]+ /, ""); printf "  %3d  %s\n", count, $0 }
            END { if (NR == 0) print "  (none)" }'
}

main() {
    local level=ERROR top=3 option
    while getopts ':l:t:h' option; do
        case $option in
            l) level=$(tr '[:lower:]' '[:upper:]' <<<"$OPTARG") ;;
            t) [[ $OPTARG =~ ^[0-9]+$ ]] || die "-t needs a number"
               top=$OPTARG ;;
            h) usage; exit 0 ;;
            :) die "-$OPTARG needs a value" ;;
            *) die "unknown option -$OPTARG" ;;
        esac
    done
    shift $((OPTIND - 1))
    (($# <= 1)) || die "give at most one file"

    case ${1-} in
        "")  echo "(no file given: using the sample log)"
             sample_log | report "$level" "$top" ;;
        -)   report "$level" "$top" ;;
        *)   [[ -r $1 ]] || die "cannot read '$1'"
             report "$level" "$top" <"$1" ;;
    esac
}

main "$@"

# With no arguments, the report ends with:
#   busiest hour: 10:00 (7 lines)
#   top ERROR messages:
#       3  db: connection refused
#       1  http: template not found

# TRY IT: add a -d DATE option that only counts the lines of that day.
