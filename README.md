# Bash Log Analyzer

A command-line log analysis tool written in Bash for practicing Linux scripting, file validation, text processing, and report generation. The script reads an existing log file, counts common log levels, and saves separate reports for easy review.

## Features

- Checks that the supplied log file exists before processing it.
- Counts total lines and lines containing `ERROR`, `WARNING`, and `INFO`.
- Extracts lines containing `ERROR` into a dedicated report.
- Creates a text summary and displays the results in the terminal.

> **Note:** Matching is case-sensitive. Counts are based on lines containing the specified text, not on a structured log parser.

## Technologies

- Bash scripting
- Linux command-line utilities: `grep`, `wc`
- Shell redirection and file handling

## Project structure

```text
bash-log-analyzer/
├── log_analyzer.sh       # Main analyzer script
├── log-analyzer.sh       # Empty file in the current repository (not used)
├── logs/                 # Sample/input log files
└── reports/              # Generated output files
    ├── errors.log
    └── summary.txt
```

## Requirements

- Bash and standard Linux utilities (`grep`, `wc`)
- A log file to analyze
- An existing `reports/` directory (the script writes output into this directory)

## Getting started

1. Clone the repository and enter it:

   ```bash
   git clone https://github.com/yousefhilal2004-design/bash-log-analyzer.git
   cd bash-log-analyzer
   ```

2. Ensure the output directory exists:

   ```bash
   mkdir -p reports
   ```

3. Run the analyzer with a log file:

   ```bash
   bash log_analyzer.sh logs/app.log
   ```

   Replace `logs/app.log` with the path to an existing log file if your input file uses a different name.

## Example

Input log file:

```text
INFO Application started
WARNING Disk space is getting low
ERROR Database connection failed
INFO Retrying connection
ERROR Request timed out
```

Run:

```bash
bash log_analyzer.sh logs/app.log
```

Terminal summary:

```text
Analysis Complete

Total Entries: 5
Errors: 2
Warnings: 1
Info: 2

Reports generated:
reports/errors.log
reports/summary.txt
```

The `reports/errors.log` file contains the two `ERROR` lines. The `reports/summary.txt` file contains the total and per-level counts. Each run overwrites those report files.

## How it works

1. **Validate input:** Check whether the specified log file exists; otherwise, print an error and exit.
2. **Count entries:** Use `wc -l` for the total number of lines and `grep -c` to count lines containing each log level.
3. **Extract errors:** Write matching error lines to `reports/errors.log`.
4. **Generate summary:** Write totals to `reports/summary.txt`.
5. **Display results:** Print the summary and report paths in the terminal.

## Skills demonstrated

- Bash functions and variables
- Input validation and exit codes
- Log filtering using Linux commands
- Output redirection and text report generation
- Practical scripting for troubleshooting

## Current limitations and future improvements

- The script requires the `reports/` directory to exist before execution.
- Matching is case-sensitive and based on text, not parsed log formats.
- Output reports are overwritten on each run.
- Possible improvements include usage instructions, configurable report paths, date filtering, tests, and scheduled execution.

## Author

**Yousef Ayed Hilal**  
Computer Engineering student | Interested in Software Engineering and DevOps
