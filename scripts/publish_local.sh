#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHANNEL="${ROOT}/.tmp-forge-channel"
PROJECT="${ROOT}/.tmp-consumer"
rm -rf "${CHANNEL}" "${PROJECT}"
mkdir -p "${CHANNEL}" "${PROJECT}"
(cd "${ROOT}" && pixi publish --target-channel "file://${CHANNEL}")
cat > "${PROJECT}/pixi.toml" <<TOML
[workspace]
name = "mojo-benchsuite-consumer"
channels = ["file://${CHANNEL}", "https://conda.modular.com/max", "conda-forge"]
platforms = ["osx-arm64", "linux-64", "linux-aarch64"]
[dependencies]
mojo-benchsuite = "*"
mojo = ">=1.3.0,<1.4.0"
TOML
cat > "${PROJECT}/main.mojo" <<'MOJO'
from benchsuite import BenchResult, auto_benchmark, run_benchmarks
from std.collections import List

def work():
    var n = 0
    for i in range(500):
        n += i
    _ = n

def main() raises:
    var results = List[BenchResult]()
    results.append(auto_benchmark("work", work, 0.05))
    _ = run_benchmarks(results, "consumer-smoke", save_reports=False)
    print("ok")
MOJO
(cd "${PROJECT}" && pixi install && pixi run mojo run main.mojo)
echo OK
