# Jenner compatibility bundles

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
is a self-contained SAS bundle built from code in this repository, run on
the Jenner SAS-compatible engine. Every bundle here ran cleanly
(`status: ok`, `exit_code: 0`).

## What's in here

```
jenner-check/
├── README.md          # this file
├── run_jenner.sh      # mac/linux runner
├── run_jenner.bat     # windows runner (single-file mode)
├── run_jenner.sas     # SAS-side helper
└── tNNN_…/
    ├── script.sas     # the SAS under test, derived from this repo
    ├── autoexec.sas   # setup prepended to the script (options obs=100;)
    ├── expected.json  # stable fields pinned from a passing run
    ├── expected/      # human-readable snapshot of that run
    │   ├── log.txt
    │   ├── output.txt
    │   └── files.md   # links to generated files/datasets (expire on re-run)
    └── meta.json      # which repo file the bundle came from
```

## The bundles

| Bundle | From | Exercises |
|---|---|---|
| `t001_s1_concatenate_set` | Section 1 | SET-statement concatenation + PROC PRINT |
| `t002_s1_doloop_multiples` | Section 1 | Iterative DO loop with sum statement |
| `t003_s1_onetoone_merge` | Section 1 | One-to-one MERGE + PROC PRINT |
| `t004_s1_format_upcase_dollar` | Section 1 | `$upcase.`, `dollar.`, `date9.` formats |
| `t005_s2_sql_groupby_indcityinfo` | Section 2 | PROC SQL GROUP BY / SUM / ORDER BY |
| `t006_s2_sql_set_operators` | Section 2 | PROC SQL OUTER UNION CORRESPONDING / UNION |
| `t007_s3_macro_conditional_scan` | Section 3 | `%IF`/`%ELSE` macro + `%UPCASE`/`%SCAN` |
| `t008_s4_ttest_aging` | Section 4 | PROC TTEST one-sample test |
| `t009_s4_anova_clover` | Section 4 | PROC ANOVA (`@@` input) |
| `t010_s5_standard_fastclus_fish` | Section 5 | PROC STANDARD + PROC FASTCLUS (k-means) |
| `t011_s6_reg_housing` | Section 6 | PROC REG simple linear regression |
| `t012_s6_logistic_remission` | Section 6 | PROC LOGISTIC |

## How to run it

From inside this directory, with `bash` and `curl` (both ship with macOS
12+ and every mainstream Linux distro):

```bash
cd jenner-check/
./run_jenner.sh --all        # run every bundle, print a pass/fail summary
./run_jenner.sh t008_s4_ttest_aging   # run just one
```

Each run posts the bundle to the hosted engine and prints `status`,
`exit_code`, and the run log. You can also run any `script.sas` in the
collaborative workspace at
[jenneranalytics.com](https://jenneranalytics.com).

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`.
