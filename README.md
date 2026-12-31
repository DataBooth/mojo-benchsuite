# Mojo BenchSuite 🔥

Lightweight benchmark orchestration for Mojo projects with practical suite structure, richer statistics, and CI-friendly reporting.

> **Status:** ✅ **Forge package `0.10.0`** (Mojo 1.3) — suite runner, reports, baselines, and drop-in template shipped.

BenchSuite complements Mojo stdlib `benchmark` by focusing on suite-level workflow:
- `bench_*.mojo` file discovery
- multi-benchmark suite execution
- environment-aware report output
- baseline save/compare flow for regression tracking

## What is implemented

### Core measurement and reporting
- Adaptive benchmarking with calibration and batched sampling (`auto_benchmark`)
- Percentile statistics: p50, p95, p99 (plus mean/min/max)
- Total runtime and loops-per-sample accounting
- Console, Markdown, and CSV report exports
- Timestamped report persistence under `benchmarks/reports/`

### Runner and CI workflow
- Benchmark discovery via `scripts/run_benchmarks.py`
- Filters:
  - `--only <glob>`
  - `--skip <glob>`
- Baseline operations:
  - `--save-baseline <name>`
  - `--compare-baseline <name>`
  - `--regression-threshold-percent <float>`
  - `--fail-on-regression`
- Machine-readable output:
  - `--summary-json <path>`
- GitHub Actions benchmark workflow:
  - `.github/workflows/benchmarks.yml`
  - summary + report artefact upload
  - report mode or enforce mode for regression gating

### Practical benchmark suites
- `benchmarks/bench_adaptive.mojo`
- `benchmarks/bench_comprehensive.mojo`
- `benchmarks/bench_string_utils.mojo`
- `benchmarks/bench_config_workloads.mojo`
- `benchmarks/bench_data_transform.mojo`
- `benchmarks/bench_startup_costs.mojo`

## Install from Mojo Forge (recommended)

```toml
channels = [
  "https://conda.modular.com/max",
  "conda-forge",
  "https://forge.mojolang.org",  # last on purpose
]
```

```bash
pixi add mojo-benchsuite
# from benchsuite import auto_benchmark, run_benchmarks, BenchResult
```

Requires Mojo `>=1.3.0,<1.4.0`. Package: [mojo-benchsuite on Forge](https://prefix.dev/channels/mojo-forge/packages/mojo-benchsuite).

Drop-in template for any repo: [`templates/drop-in/`](templates/drop-in/).  
Stable CLI flags: [`docs/CLI.md`](docs/CLI.md).

## Quick start

```bash
pixi install
pixi run bench-all
```

Run examples:

```bash
pixi run run-example
pixi run run-example-complex
pixi run run-example-startup
pixi run run-example-gpu
```

Run a single benchmark suite:

```bash
pixi run bench-startup
```

Run with summary output:

```bash
pixi run bench-summary
```

Save baseline snapshot:

```bash
pixi run bench-save-baseline
```

Compare against baseline:

```bash
pixi run bench-compare-baseline
```

Direct runner usage:

```bash
python3 scripts/run_benchmarks.py --only "bench_startup_*" --summary-json benchmarks/reports/summary.json
python3 scripts/run_benchmarks.py --compare-baseline main --regression-threshold-percent 5.0
```

## Pixi tasks

- `run-example`
- `run-example-complex`
- `run-example-startup`
- `run-example-gpu`
- `bench-adaptive`
- `bench-comprehensive`
- `bench-strings`
- `bench-config`
- `bench-data-transform`
- `bench-startup`
- `bench-all`
- `bench-summary`
- `bench-save-baseline`
- `bench-compare-baseline`
- `clean-reports`
- `clean-md`
- `clean-csv`
- `list-reports`

## Roadmap

**Shipped baseline — package line `0.10.0` (Mojo 1.3 + Mojo Forge):** install with `pixi add mojo-benchsuite` from [`https://forge.mojolang.org`](https://forge.mojolang.org) (list the Forge channel **last**). Import as `benchsuite`.
- Import: `auto_benchmark`, `run_benchmarks`, `BenchResult`.
- Design notes: [docs/ROADMAP.md](docs/ROADMAP.md), CLI contract: [docs/CLI.md](docs/CLI.md).

### Near term
- **Dogfood** in one or two sibling library CIs (e.g. `mojo-toml`, `mojo-asciichart`) so the drop-in template stays honest.
- Freeze a small **JSON summary schema** (`--summary-json`) before other repos depend on field names.
- Document the known cosmetic **zero-ns / noise floor** on tiny benches — measure longer or batch work rather than over-fitting.

### Later
- Optional `BenchSuite` convenience object (registration-style API) as a thin layer over the explicit API — see [docs/ROADMAP.md](docs/ROADMAP.md).
- Keep `EnvironmentInfo` / `mojo --version` reporting working across Pixi and Mojo upgrades.
- GPU example path remains best-effort where hardware is available.

### Non-goals
- Replacing Mojo stdlib `benchmark` for single-function microbenches.
- Reflection-based auto-registration of bench functions.

### Maintenance (shared family practice)
- Keep Mojo `>=1.3.0,<1.4.0` and Pixi **≥ 0.87** for local/CI Forge builds (build-api v7).
- Prefer `actions/checkout@v5` in GitHub workflows.
- Release ritual: merge packaging to default branch → bind trusted publisher to `publish-forge.yml` → tag **only** from `origin/main` (tag must match `workspace.version`).
- After each tag, smoke-test a **live** Forge install (not only `file://`).
- Dual-publish to modular-community only if existing consumers still need it; Forge is the primary channel.
## Documentation

- `docs/QUICKSTART.md`
- `docs/RELEASE_NOTES.md`
- `docs/EXAMPLES.md`
- `docs/ROADMAP.md`

## Output files

### Per-suite reports
- `benchmarks/reports/<suite>_<timestamp>.md`
- `benchmarks/reports/<suite>_<timestamp>.csv`

### Summary JSON
- configured by `--summary-json`
- includes suite failures, parsed result rows, and optional baseline comparison

### Baselines
- stored at `benchmarks/baselines/<name>.json`
- created via `--save-baseline`

## TestSuite alignment

BenchSuite mirrors TestSuite’s pragmatic discovery model:
- discover files by naming pattern (`bench_*.mojo`)
- keep benchmark registration explicit inside each suite’s `main()`
- avoid overpromising runtime reflection-based auto-registration

This keeps behaviour explicit, stable, and easy to reason about in CI.

## Requirements

- Mojo 1.3.x via pixi (`>=1.3.0,<1.4.0`)
- Python 3 for runner orchestration
- compatible GPU development environment for `run-example-gpu`

## License

Apache 2.0