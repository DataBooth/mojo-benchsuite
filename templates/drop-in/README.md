# Drop BenchSuite into any Mojo repo

Minimal template for using **mojo-benchsuite** as the standard way to run benchmarks.

## 1. Dependencies (`pixi.toml`)

```toml
[workspace]
channels = [
  "https://conda.modular.com/max",
  "conda-forge",
  "https://forge.mojolang.org",
]

[dependencies]
mojo = ">=1.3.0,<1.4.0"
mojo-benchsuite = "0.10.0.*"
python = ">=3.11,<4"

[tasks]
bench = "python scripts/run_benchmarks.py"
bench-smoke = "python scripts/run_benchmarks.py --only '*/bench_smoke.mojo'"
```

Copy `scripts/run_benchmarks.py` from [mojo-benchsuite](https://github.com/DataBooth/mojo-benchsuite/blob/main/scripts/run_benchmarks.py) into your repo (or fetch it in CI). The **CLI flags** are the stable contract — see `docs/CLI.md` upstream.

## 2. One benchmark file

Save as `benchmarks/bench_smoke.mojo` (see sibling file in this folder).

## 3. Run

```bash
pixi install
pixi run bench-smoke
pixi run bench -- --summary-json benchmarks/reports/summary.json
```

## 4. Optional CI

Copy `.github/workflows/benchmarks.yml` from this folder and adjust the Mojo/pixi setup to match your repo.
