"""Minimal BenchSuite smoke benchmark for drop-in consumers."""
from benchsuite import BenchResult, auto_benchmark, run_benchmarks
from std.collections import List


def work_add():
    var total = 0
    for i in range(1000):
        total += i
    _ = total


def main() raises:
    var results = List[BenchResult]()
    results.append(auto_benchmark("work_add", work_add, 0.05))
    _ = run_benchmarks(results, "smoke")
