#!/usr/bin/env bash
# 102: Quoted here-documents, and <<-
#
# Quote the end word, <<'EOF', and the text is taken exactly as written: no
# variables, no $( ), no backslash escapes. Use it for text full of $ signs,
# such as a script you are writing to a file. <<- removes leading TABS (not
# spaces) from each line and from the end word, so the text can be indented.
#
# Run: ./run 102

name="Ada"
cat <<'EOF'
$name stays as $name, and $(date) is not run.
A backslash \ is kept too.
EOF

cat <<EOF
But here $name is expanded, and \$name is escaped.
EOF

# Indented with tab characters, which <<- removes.
if true; then
	cat <<-EOF
		indented in the script, not in the output
	EOF
fi

# TRY IT: indent the lines inside the if with spaces instead of tabs. What
# happens to the output, and why is EOF no longer found?
