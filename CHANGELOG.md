# Changelog

## [0.10.0] - 2026-12-31

### Overview
Mojo **1.3** + first **Mojo Forge** release. BenchSuite is the standard suite-level
benchmark runner for DataBooth Mojo libs (not a config parser).

### Changed
- Mojo / mojo-compiler pin `>=1.3.0,<1.4.0`.
- `EnvironmentInfo.mojo_version` now prefers `mojo --version` via subprocess (fallback `"unknown"`).

### Added
- Forge packaging (`import benchsuite`, `format = source`).
- Stable CLI contract: `docs/CLI.md`.
- Drop-in consumer template: `templates/drop-in/`.
- `publish-forge.yml` + `scripts/publish_local.sh`.

# Changelog

