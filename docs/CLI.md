# BenchSuite CLI contract

**Stable interface for v0.10.x.** Prefer this over ad-hoc `mojo` invocations when integrating BenchSuite into another repo or CI.

Entrypoint (always):

```bash
python scripts/run_benchmarks.py [options]
# or, from a pixi project that vendors/copies the script:
pixi run bench -- [options]
```

The script lives in **this** repository as `scripts/run_benchmarks.py`. Downstream repos should either:

- depend on `mojo-benchsuite` from Forge and copy/symlink the runner script, or  
- keep a thin wrapper that calls the same flags (do not rename flags lightly).

## Discovery

- Finds `**/bench_*.mojo` under the project (default: cwd).
- Each file is executed with Mojo; import path must see `benchsuite` (`MOJO_PATH` / `-I`).

## Flags (semver-stable)

| Flag | Meaning |
| --- | --- |
| `--only <glob>` | Include only matching paths (repeatable) |
| `--skip <glob>` | Exclude matching paths (repeatable) |
| `--summary-json <path>` | Write machine-readable summary JSON |
| `--save-baseline <name>` | Persist current results as named baseline |
| `--compare-baseline <name>` | Diff against a saved baseline |
| `--regression-threshold-percent <float>` | Max allowed slowdown % (with compare) |
| `--fail-on-regression` | Exit non-zero if regression exceeds threshold |

Exact help:

```bash
python scripts/run_benchmarks.py --help
```

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | Suites completed; no failed regression gate |
| non-zero | Runner/Mojo failure, or regression with `--fail-on-regression` |

## Reports

By default, human reports land under `benchmarks/reports/` (Markdown + CSV).  
JSON summary is opt-in via `--summary-json` (recommended for CI).

## CI sketch

```yaml
- run: pixi run test          # adaptive smoke
- run: pixi run bench-all -- --summary-json benchmarks/reports/ci.json
# optional:
# - run: pixi run bench-all -- --compare-baseline main --fail-on-regression
```

See [templates/drop-in/](../templates/drop-in/) for a minimal consumer layout.
