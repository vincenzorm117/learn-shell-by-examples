#!/usr/bin/env bash
# 125: Building a pipeline step by step
#
# Nobody writes a long pipeline in one go. Start with the data, add one stage,
# look at the output (head keeps it short), and only then add the next. Each
# stage should be easy to check on its own. The question here: which pages
# gave "404 not found" most often, and how many times?
#
# Run: ./run 125

log() {
    cat <<'TEXT'
10.0.0.1 GET /index.html 200
10.0.0.2 GET /missing.png 404
10.0.0.1 GET /about.html 200
10.0.0.3 GET /old-page 404
10.0.0.2 GET /missing.png 404
10.0.0.4 GET /index.html 200
10.0.0.3 GET /missing.png 404
10.0.0.1 GET /old-page 404
10.0.0.5 GET /typo 404
TEXT
}

echo "--- step 1: look at the data"
log | head -n 3

echo "--- step 2: keep the 404 lines (test the field, not just any 404 in the line)"
log | awk '$4 == 404' | head -n 3

echo "--- step 3: keep only the page"
log | awk '$4 == 404 { print $3 }' | head -n 3

echo "--- step 4: count each page (uniq needs sorted input)"
log | awk '$4 == 404 { print $3 }' | sort | uniq -c

echo "--- step 5: most first, top 2, tidy output"
log | awk '$4 == 404 { print $3 }' |
    sort | uniq -c |
    sort -k1,1rn -k2,2 |
    head -n 2 |
    awk '{ printf "%-14s %d\n", $2, $1 }'
# /missing.png   3
# /old-page      2

# The finished pipeline can become a function that reads stdin.
top_404s() {
    awk '$4 == 404 { print $3 }' | sort | uniq -c | sort -k1,1rn -k2,2 | head -n "${1:-10}"
}
echo "--- as a function"
log | top_404s 1 | awk '{ print $2 }'      # /missing.png

# log | grep 404 | ...   # PITFALL: also matches a page named /404-help or an IP with 404 in it: test the field

# TRY IT: change the question to "which IP address had the most 404s?"
# Only one stage needs to change.
