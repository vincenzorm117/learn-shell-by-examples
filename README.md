# Learn shell scripting by examples

190 tiny shell scripts, in order. Each one teaches a single new thing, and builds only on the ones before it. After each section, a quiz of small coding challenges lets you test yourself. They are written for people who can already program but are new to shell scripting. The course teaches bash, and a late section shows how zsh differs.

## Getting started

You need bash 4 or newer. Linux has it already. macOS ships the old bash 3.2, so install a newer one with [Homebrew](https://brew.sh): `brew install bash`. You do not need to change your login shell: the scripts below find the new bash by themselves. The zsh section needs zsh, which macOS already has.

Run a lesson by its number:

```sh
./run 1
./run 185 notes.txt    # anything after the number goes to the lesson
```

Or run the file directly with bash:

```sh
bash 01_getting_started/001_hello_world.sh
```

## Layout

Each section has its own folder, holding its lessons in order, followed by its quiz, the quiz's tests and the worked answers:

```text
01_getting_started/
    001_hello_world.sh
    ...
    008_exit_status.sh
    quiz.sh             # ./quiz 1
    quiz_tests.sh
    quiz_answers.sh
02_variables/
...
```

## How to use a lesson

1. Open the file and read the comment at the top, then the code.
2. Guess what it prints, then run it.
3. Uncomment the lines marked `PITFALL`, one at a time, and see what goes wrong. Each shows a common shell mistake. Many of these do not stop the script, and quietly do the wrong thing instead, which is exactly why they are worth seeing once.
4. Do the `TRY IT` exercise at the bottom.

A few lessons fail on purpose, to show what failure looks like. Their top comment says so.

## Quizzes

Each section ends with a quiz, 407 challenges in all. The early quizzes have many one-line challenges, and the later ones have fewer but larger ones.

```sh
./quiz 5      # check quiz 5
./quiz 5 3    # check only challenge 3, with full details
```

1. Open the quiz file in the section folder, such as `05_conditionals/quiz.sh`.
2. Each challenge is a function. Replace each `todo` with your own code. Every challenge names the lesson to go back to if you are stuck.
3. Run the quiz as often as you like. It lists each challenge as `ok`, `todo` or `FAILED`, shows what was expected and what your code printed, and gives your score.

Each challenge is checked in a fresh, empty temporary folder, so challenges that create files cannot touch your own. A challenge that runs for more than 5 seconds is stopped.

Worked answers are next to each quiz, in `quiz_answers.sh`. `./quiz --answers 5` checks them, the same way it checks yours. To start a quiz again, run `git restore 05_conditionals/quiz.sh`.

## Tools

- `tools/verify` runs every lesson and checks every quiz. CI runs it on Linux and macOS.
- `tools/make_quiz N` writes `quiz.sh` from `quiz_answers.sh`.
- `tools/make_readme` rewrites the lesson index below.
- [CONTRIBUTING.md](CONTRIBUTING.md) explains how lessons and quizzes are written.

[ShellCheck](https://www.shellcheck.net) (`brew install shellcheck`) is worth installing alongside the course: it catches many of the mistakes shown in the `PITFALL` lines.

## Lessons

- [Getting started](#getting-started-1) (001-008)
- [Variables](#variables) (009-017)
- [Quoting and expansion](#quoting-and-expansion) (018-028)
- [Arithmetic](#arithmetic) (029-036)
- [Conditionals](#conditionals) (037-048)
- [Loops](#loops) (049-059)
- [Functions](#functions) (060-071)
- [Strings](#strings) (072-086)
- [Arrays](#arrays) (087-097)
- [Input and output](#input-and-output) (098-110)
- [Pipes and text tools](#pipes-and-text-tools) (111-125)
- [Errors and safety](#errors-and-safety) (126-136)
- [Scripts and arguments](#scripts-and-arguments) (137-146)
- [Files and paths](#files-and-paths) (147-155)
- [Processes and jobs](#processes-and-jobs) (156-165)
- [Debugging and testing](#debugging-and-testing) (166-170)
- [The interactive shell](#the-interactive-shell) (171-176)
- [Zsh](#zsh) (177-184)
- [Programs](#programs) (185-190)

### Getting started

- [001](01_getting_started/001_hello_world.sh) Hello, world
- [002](01_getting_started/002_running_scripts.sh) Running a script
- [003](01_getting_started/003_comments.sh) Comments
- [004](01_getting_started/004_printf.sh) printf
- [005](01_getting_started/005_printf_formats.sh) printf formats
- [006](01_getting_started/006_echo_pitfalls.sh) When echo surprises you
- [007](01_getting_started/007_stderr.sh) Printing errors to stderr
- [008](01_getting_started/008_exit_status.sh) Exit status

**Quiz 1:** [27 challenges](01_getting_started/quiz.sh) ([answers](01_getting_started/quiz_answers.sh))

### Variables

- [009](02_variables/009_assignment.sh) Assigning a variable
- [010](02_variables/010_braces.sh) $var and ${var}
- [011](02_variables/011_unset_and_empty.sh) Unset or empty
- [012](02_variables/012_readonly.sh) Read-only variables
- [013](02_variables/013_export.sh) Environment variables and export
- [014](02_variables/014_one_command_environment.sh) A variable for one command
- [015](02_variables/015_special_variables.sh) Variables bash sets for you
- [016](02_variables/016_declare_integer.sh) Integer variables
- [017](02_variables/017_naming.sh) Naming variables

**Quiz 2:** [25 challenges](02_variables/quiz.sh) ([answers](02_variables/quiz_answers.sh))

### Quoting and expansion

- [018](03_quoting_and_expansion/018_single_and_double_quotes.sh) Single and double quotes
- [019](03_quoting_and_expansion/019_backslash.sh) The backslash
- [020](03_quoting_and_expansion/020_ansi_c_quotes.sh) $'...' quotes
- [021](03_quoting_and_expansion/021_word_splitting.sh) Word splitting
- [022](03_quoting_and_expansion/022_globs_in_expansions.sh) Unquoted values are globbed too
- [023](03_quoting_and_expansion/023_quote_every_expansion.sh) Quote every expansion
- [024](03_quoting_and_expansion/024_brace_expansion.sh) Brace expansion
- [025](03_quoting_and_expansion/025_tilde_expansion.sh) Tilde expansion
- [026](03_quoting_and_expansion/026_command_substitution.sh) Command substitution
- [027](03_quoting_and_expansion/027_order_of_expansions.sh) The order of expansions
- [028](03_quoting_and_expansion/028_all_arguments.sh) "$@", $\* and "$\*"

**Quiz 3:** [31 challenges](03_quoting_and_expansion/quiz.sh) ([answers](03_quoting_and_expansion/quiz_answers.sh))

### Arithmetic

- [029](04_arithmetic/029_arithmetic_expansion.sh) Arithmetic with $(( ))
- [030](04_arithmetic/030_arithmetic_test.sh) (( )) as a test
- [031](04_arithmetic/031_division_and_modulo.sh) Integer division and modulo
- [032](04_arithmetic/032_increment_and_compound.sh) ++, += and friends
- [033](04_arithmetic/033_number_bases.sh) Number bases
- [034](04_arithmetic/034_leading_zeros.sh) The leading zero trap
- [035](04_arithmetic/035_decimals.sh) Decimals with awk and bc
- [036](04_arithmetic/036_is_it_a_number.sh) Is it a number?

**Quiz 4:** [27 challenges](04_arithmetic/quiz.sh) ([answers](04_arithmetic/quiz_answers.sh))

### Conditionals

- [037](05_conditionals/037_exit_status_is_truth.sh) Exit status is truth
- [038](05_conditionals/038_if_elif_else.sh) if, elif and else
- [039](05_conditionals/039_test_and_brackets.sh) test and [ ]
- [040](05_conditionals/040_double_brackets.sh) [[ ]] is the safer test
- [041](05_conditionals/041_string_comparisons.sh) Comparing strings
- [042](05_conditionals/042_number_comparisons.sh) Comparing numbers
- [043](05_conditionals/043_file_tests.sh) Testing files
- [044](05_conditionals/044_and_or_lists.sh) && and ||
- [045](05_conditionals/045_negation.sh) Negation with !
- [046](05_conditionals/046_case.sh) case
- [047](05_conditionals/047_case_patterns.sh) case patterns
- [048](05_conditionals/048_true_false_colon.sh) true, false and :

**Quiz 5:** [33 challenges](05_conditionals/quiz.sh) ([answers](05_conditionals/quiz_answers.sh))

### Loops

- [049](06_loops/049_for_in_words.sh) for over a list of words
- [050](06_loops/050_for_over_globs.sh) for over files
- [051](06_loops/051_c_style_for.sh) Counting with for (( ))
- [052](06_loops/052_while.sh) while
- [053](06_loops/053_until.sh) until
- [054](06_loops/054_break_and_continue.sh) break and continue
- [055](06_loops/055_reading_lines.sh) Reading lines with while read
- [056](06_loops/056_looping_over_arguments.sh) Looping over the arguments
- [057](06_loops/057_ranges.sh) Ranges: {1..n} and seq
- [058](06_loops/058_looping_over_command_output.sh) Looping over command output
- [059](06_loops/059_select_menus.sh) Menus with select

**Quiz 6:** [25 challenges](06_loops/quiz.sh) ([answers](06_loops/quiz_answers.sh))

### Functions

- [060](07_functions/060_defining_functions.sh) Defining functions
- [061](07_functions/061_function_arguments.sh) Function arguments
- [062](07_functions/062_shift.sh) shift
- [063](07_functions/063_default_values.sh) Default argument values
- [064](07_functions/064_return_status.sh) Return status, not return values
- [065](07_functions/065_local_variables.sh) Local variables
- [066](07_functions/066_capturing_output.sh) Capturing output with $( )
- [067](07_functions/067_namerefs.sh) Returning values through a nameref
- [068](07_functions/068_recursion.sh) Recursion
- [069](07_functions/069_funcname.sh) FUNCNAME: which function is running
- [070](07_functions/070_functions_as_commands.sh) Functions are commands
- [071](07_functions/071_source.sh) Loading functions with source

**Quiz 7:** [28 challenges](07_functions/quiz.sh) ([answers](07_functions/quiz_answers.sh))

### Strings

- [072](08_strings/072_string_length.sh) String length
- [073](08_strings/073_substrings.sh) Substrings
- [074](08_strings/074_default_values.sh) Default values
- [075](08_strings/075_assign_error_alternative.sh) Assign a default, fail, or use an alternative
- [076](08_strings/076_removing_prefixes_and_suffixes.sh) Removing a prefix or a suffix
- [077](08_strings/077_replacing.sh) Search and replace
- [078](08_strings/078_case_conversion.sh) Upper and lower case
- [079](08_strings/079_indirection.sh) Indirection: a variable named by another
- [080](08_strings/080_printf_v.sh) printf -v: format into a variable
- [081](08_strings/081_splitting.sh) Splitting a string with IFS and read
- [082](08_strings/082_regex.sh) Regular expressions with =~
- [083](08_strings/083_trimming.sh) Trimming whitespace
- [084](08_strings/084_padding_and_repeating.sh) Padding and repeating
- [085](08_strings/085_iterating_characters.sh) Going through a string character by character
- [086](08_strings/086_comparing_and_sorting.sh) Comparing and sorting strings

**Quiz 8:** [34 challenges](08_strings/quiz.sh) ([answers](08_strings/quiz_answers.sh))

### Arrays

- [087](09_arrays/087_indexed_arrays.sh) Arrays
- [088](09_arrays/088_appending.sh) Appending to an array
- [089](09_arrays/089_at_versus_star.sh) "${a[@]}", "${a[\*]}" and unquoted
- [090](09_arrays/090_indices_and_sparse_arrays.sh) Indices and sparse arrays
- [091](09_arrays/091_slicing.sh) Slices of an array
- [092](09_arrays/092_unsetting_elements.sh) Removing elements
- [093](09_arrays/093_mapfile.sh) Reading lines into an array with mapfile
- [094](09_arrays/094_arrays_and_functions.sh) Passing arrays to functions
- [095](09_arrays/095_associative_arrays.sh) Associative arrays
- [096](09_arrays/096_iterating_maps.sh) Going through a map
- [097](09_arrays/097_sorting_arrays.sh) Sorting an array

**Quiz 9:** [27 challenges](09_arrays/quiz.sh) ([answers](09_arrays/quiz_answers.sh))

### Input and output

- [098](10_input_output/098_redirecting_to_files.sh) Redirecting output to a file, and input from one
- [099](10_input_output/099_stderr_and_dev_null.sh) Redirecting stderr, and /dev/null
- [100](10_input_output/100_both_streams.sh) Both streams, 2\>&1, and the order of redirections
- [101](10_input_output/101_here_documents.sh) Here-documents
- [102](10_input_output/102_quoted_here_documents.sh) Quoted here-documents, and \<\<-
- [103](10_input_output/103_here_strings.sh) Here-strings
- [104](10_input_output/104_read_options.sh) Asking the user: read -p, -s, -t, -n
- [105](10_input_output/105_reading_a_file.sh) Reading a file line by line, safely
- [106](10_input_output/106_file_descriptors.sh) Opening files with exec
- [107](10_input_output/107_tee.sh) tee: save output and see it too
- [108](10_input_output/108_process_substitution_input.sh) Process substitution: \<( )
- [109](10_input_output/109_process_substitution_output.sh) Process substitution: \>( )
- [110](10_input_output/110_redirecting_blocks.sh) Redirecting a whole block

**Quiz 10:** [22 challenges](10_input_output/quiz.sh) ([answers](10_input_output/quiz_answers.sh))

### Pipes and text tools

- [111](11_pipes_and_text_tools/111_pipes.sh) Pipes
- [112](11_pipes_and_text_tools/112_pipeline_status.sh) The exit status of a pipeline
- [113](11_pipes_and_text_tools/113_grep.sh) grep: finding lines
- [114](11_pipes_and_text_tools/114_grep_options.sh) grep: -o, -E, -w and -q
- [115](11_pipes_and_text_tools/115_sed_substitute.sh) sed: search and replace
- [116](11_pipes_and_text_tools/116_sed_lines.sh) sed: choosing lines, and editing a file
- [117](11_pipes_and_text_tools/117_awk_fields.sh) awk: fields
- [118](11_pipes_and_text_tools/118_awk_patterns.sh) awk: patterns, BEGIN and END
- [119](11_pipes_and_text_tools/119_cut_and_tr.sh) cut and tr
- [120](11_pipes_and_text_tools/120_sort_and_uniq.sh) sort and uniq
- [121](11_pipes_and_text_tools/121_head_tail_wc.sh) head, tail and wc
- [122](11_pipes_and_text_tools/122_find.sh) find
- [123](11_pipes_and_text_tools/123_xargs.sh) xargs, and file names with spaces
- [124](11_pipes_and_text_tools/124_paste_join_column.sh) paste, join and column
- [125](11_pipes_and_text_tools/125_building_a_pipeline.sh) Building a pipeline step by step

**Quiz 11:** [27 challenges](11_pipes_and_text_tools/quiz.sh) ([answers](11_pipes_and_text_tools/quiz_answers.sh))

### Errors and safety

- [126](12_errors_and_safety/126_exit_codes.sh) Exit code conventions
- [127](12_errors_and_safety/127_set_e.sh) Stopping at the first error: set -e
- [128](12_errors_and_safety/128_set_e_gotchas.sh) When set -e does not stop
- [129](12_errors_and_safety/129_set_u.sh) Unset variables are errors: set -u
- [130](12_errors_and_safety/130_pipefail.sh) set -o pipefail
- [131](12_errors_and_safety/131_trap_exit.sh) Cleaning up with trap EXIT
- [132](12_errors_and_safety/132_trap_err.sh) Reporting failures with trap ERR
- [133](12_errors_and_safety/133_set_x.sh) Tracing with set -x and PS4
- [134](12_errors_and_safety/134_die.sh) A die() helper
- [135](12_errors_and_safety/135_command_v.sh) Does a tool exist? command -v
- [136](12_errors_and_safety/136_strict_mode.sh) A strict-mode template

**Quiz 12:** [16 challenges](12_errors_and_safety/quiz.sh) ([answers](12_errors_and_safety/quiz_answers.sh))

### Scripts and arguments

- [137](13_scripts_and_arguments/137_positional_parameters.sh) A script's arguments
- [138](13_scripts_and_arguments/138_shift.sh) Looping with shift
- [139](13_scripts_and_arguments/139_getopts.sh) Short options with getopts
- [140](13_scripts_and_arguments/140_getopts_arguments.sh) getopts: option values and errors
- [141](13_scripts_and_arguments/141_long_options.sh) Long options by hand
- [142](13_scripts_and_arguments/142_usage.sh) Usage and help messages
- [143](13_scripts_and_arguments/143_stdin_or_files.sh) Reading from files or stdin
- [144](13_scripts_and_arguments/144_script_folder.sh) Finding the script's own folder
- [145](13_scripts_and_arguments/145_main.sh) The main "$@" pattern
- [146](13_scripts_and_arguments/146_configuration.sh) Configuration: environment variables and config files

**Quiz 13:** [15 challenges](13_scripts_and_arguments/quiz.sh) ([answers](13_scripts_and_arguments/quiz_answers.sh))

### Files and paths

- [147](14_files_and_paths/147_splitting_paths.sh) Splitting paths
- [148](14_files_and_paths/148_nullglob_failglob_dotglob.sh) When a glob matches nothing
- [149](14_files_and_paths/149_globstar.sh) Matching in subfolders with \*\*
- [150](14_files_and_paths/150_extglob.sh) Extended globs
- [151](14_files_and_paths/151_awkward_file_names.sh) File names with spaces and newlines
- [152](14_files_and_paths/152_size_and_time.sh) File size and modification time
- [153](14_files_and_paths/153_comparing_files.sh) Comparing files
- [154](14_files_and_paths/154_safe_moves.sh) Moving files without losing any
- [155](14_files_and_paths/155_permissions.sh) Permissions

**Quiz 14:** [16 challenges](14_files_and_paths/quiz.sh) ([answers](14_files_and_paths/quiz_answers.sh))

### Processes and jobs

- [156](15_processes_and_jobs/156_background_jobs.sh) Background jobs
- [157](15_processes_and_jobs/157_waiting_for_a_pid.sh) Waiting for one job
- [158](15_processes_and_jobs/158_collecting_statuses.sh) The exit status of every job
- [159](15_processes_and_jobs/159_signals_and_kill.sh) Signals and kill
- [160](15_processes_and_jobs/160_trapping_signals.sh) Catching signals with trap
- [161](15_processes_and_jobs/161_subshells_and_groups.sh) Subshells ( ) and groups { }
- [162](15_processes_and_jobs/162_pipe_into_while.sh) A pipe into while loses variables
- [163](15_processes_and_jobs/163_parallel_xargs.sh) Running jobs in parallel with xargs -P
- [164](15_processes_and_jobs/164_job_limit.sh) A limit on parallel jobs in bash
- [165](15_processes_and_jobs/165_exec.sh) exec

**Quiz 15:** [12 challenges](15_processes_and_jobs/quiz.sh) ([answers](15_processes_and_jobs/quiz_answers.sh))

### Debugging and testing

- [166](16_debugging_and_testing/166_syntax_check.sh) Checking syntax with bash -n
- [167](16_debugging_and_testing/167_tracing.sh) Tracing with set -x
- [168](16_debugging_and_testing/168_shellcheck.sh) ShellCheck
- [169](16_debugging_and_testing/169_assert_helpers.sh) Testing functions with small asserts
- [170](16_debugging_and_testing/170_stack_traces.sh) Where am I? LINENO, FUNCNAME and caller

**Quiz 16:** [8 challenges](16_debugging_and_testing/quiz.sh) ([answers](16_debugging_and_testing/quiz_answers.sh))

### The interactive shell

- [171](17_interactive_shell/171_finding_commands.sh) How bash finds a command
- [172](17_interactive_shell/172_aliases_vs_functions.sh) Aliases and functions
- [173](17_interactive_shell/173_startup_files.sh) Startup files
- [174](17_interactive_shell/174_the_prompt.sh) The prompt, PS1
- [175](17_interactive_shell/175_history.sh) History
- [176](17_interactive_shell/176_completion.sh) Programmable completion

**Quiz 17:** [9 challenges](17_interactive_shell/quiz.sh) ([answers](17_interactive_shell/quiz_answers.sh))

### Zsh

- [177](18_zsh/177_zsh_for_bash_users.zsh) Zsh for bash users
- [178](18_zsh/178_arrays_start_at_1.zsh) Arrays start at 1
- [179](18_zsh/179_no_word_splitting.zsh) No word splitting by default
- [180](18_zsh/180_glob_qualifiers.zsh) Glob qualifiers
- [181](18_zsh/181_expansion_flags.zsh) Expansion flags and modifiers
- [182](18_zsh/182_associative_arrays.zsh) Associative arrays
- [183](18_zsh/183_setopt_and_emulate.zsh) setopt and emulate
- [184](18_zsh/184_startup_files_and_autoload.zsh) Startup files and autoload

**Quiz 18:** [18 challenges](18_zsh/quiz.zsh) ([answers](18_zsh/quiz_answers.zsh))

### Programs

- [185](19_programs/185_word_frequency.sh) Program: word frequency counter
- [186](19_programs/186_todo_list.sh) Program: a todo list
- [187](19_programs/187_log_analyzer.sh) Program: log analyzer
- [188](19_programs/188_backup_rotation.sh) Program: backups with rotation
- [189](19_programs/189_file_organizer.sh) Program: file organizer
- [190](19_programs/190_test_runner.sh) Program: a tiny test runner

**Quiz 19:** [7 challenges](19_programs/quiz.sh) ([answers](19_programs/quiz_answers.sh))
