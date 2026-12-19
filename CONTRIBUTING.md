# Writing lessons and quizzes

`01_getting_started/` is the reference: match its tone, length and layout.

## Lessons

- Each lesson is one file, `NN_section/NNN_short_name.sh` (or `.zsh` in the zsh section), and teaches **one** new thing. It builds only on earlier lessons. If it really must use something from later, say so in a comment that names the lesson, such as `(lesson 099)`.
- Layout:

  ```bash
  #!/usr/bin/env bash
  # 021: Word splitting
  #
  # Two to six lines saying what the lesson shows and why it matters. Write
  # for people who can already program, but are new to the shell.
  #
  # Run: ./run 21

  small, commented example code that prints something

  # some mistake   # PITFALL: what goes wrong when you uncomment this

  # TRY IT: a small change for the reader to make.
  ```

  Line 2 is always `# NNN: Title`. The title is short and in sentence case, and it is used in the README's index. The file must contain `# Run: ./run N`.
- `# PITFALL:` lines play the part of the Rust course's `ERROR` lines: a commented-out mistake, and what it does. Shell does not stop with a compile error, so say what actually happens: an error message, wrong output, or a file that is lost.
- Prefer examples that print, so the reader can guess the output and then run the lesson to check.
- Lessons run from whatever folder the reader is in. **Never write into the repository.** To make files, make a scratch folder with `dir=$(mktemp -d)`, work inside it, and `rm -rf "$dir"` at the end (or use `trap ... EXIT` once lesson 131 has taught it). To read the lesson's own neighbouring files, use `"$(dirname "${BASH_SOURCE[0]}")"`.
- A lesson must finish in well under 10 seconds and exit with status 0, unless its top comment says it fails on purpose. Tell `tools/verify` how to run it with these lines:
  - `# verify: args a b`: arguments to pass. They are split on spaces, and quotes are not understood.
  - `# verify: stdin line one\nline two`: what to type on stdin (printf `%b` escapes).
  - `# verify: fails`: the lesson exits non-zero on purpose.
  - `# verify: skip`: the lesson cannot run unattended. Use this as little as possible.
- It must work on bash 5.x on **both macOS and Linux**, because CI runs both. Avoid GNU-only and BSD-only tool flags (`sed -i`, `date -d`, `stat -c`/`-f`, `readlink -f`, `grep -P`, `sort -V`). When the difference *is* the lesson, show both forms and detect which one to use. A feature that needs bash 5.1 or newer gets a note in the lesson.

## Quizzes

Every section ends with a quiz in three files:

| File | Who writes it | Contents |
|---|---|---|
| `quiz_answers.sh` | the author | the title, the challenges and their worked answers |
| `quiz.sh` | generated: `tools/make_quiz N` | the same, with every answer replaced by `todo` |
| `quiz_tests.sh` | the author | one `test_cNN_name` function per challenge |

Write `quiz_answers.sh`, then run `tools/make_quiz N`. Never edit `quiz.sh` by hand.

`quiz_answers.sh` layout:

```bash
# Worked answers for quiz 5: Conditionals
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# (optional) Notes for the learner, up to the first blank line. They are
# copied into quiz.sh.

# 1. What to do, and an example of input and output. (Lesson 037)
function_name() {
    the answer
}
```

- Each challenge is a multi-line function, with its closing `}` alone at the start of a line. Number them 1, 2, 3, and so on. End each one's comment with `(Lesson NNN)`, naming the lesson to go back to.
- Helpers that the challenges need, which the learner should not write, go between `# --- given ---` and `# --- end given ---`.
- Write challenges as functions that take arguments (`$1`, `"$@"`) and/or stdin, and that print to stdout or stderr, set an exit status, set a global variable, or create files in the current folder. Each test runs in a fresh empty folder, so files are safe.
- Early quizzes have many one-liners, 25 to 35 of them. Later ones have fewer, larger challenges. Each challenge should be clearly specified: say exactly what to print.

`quiz_tests.sh`: the test for challenge N is a function named `test_cNN_<the challenge's function name>`, with a two-digit N. The checks:

| Check | Passes when |
|---|---|
| `check_output EXPECTED cmd args...` | stdout equals EXPECTED (trailing newlines ignored); stdin can be given with `<<<` |
| `check_stderr EXPECTED cmd args...` | stderr equals EXPECTED |
| `check_status N cmd args...` | the exit status is N |
| `check_ok cmd args...` / `check_fails cmd args...` | the status is 0 / not 0 |
| `check_var NAME EXPECTED` | the variable has that value (call the function directly first, not in `$( )`) |
| `check_eq EXPECTED ACTUAL [description]` | the two strings are equal |
| `check_file PATH EXPECTED` / `check_no_file PATH` | the file holds that text / the path does not exist |
| `zcall fn args...` | (zsh quizzes) used as the command of a check: runs `fn` from `quiz.zsh` in zsh |

Call checks directly in the test function, never inside `$( )` or a pipeline. A test should check two or three cases, including an edge case (empty input, spaces in names, and so on).

## Checking your work

```sh
tools/make_quiz 5   # regenerate quiz.sh from quiz_answers.sh
./quiz --answers 5  # the worked answers must pass every challenge
./quiz 5            # the untouched quiz must show every challenge as todo
tools/verify 5      # all of the above, plus running every lesson
```
