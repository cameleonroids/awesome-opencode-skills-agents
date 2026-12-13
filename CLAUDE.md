# CLAUDE.md

## Purpose

This repository is a curated snapshot of **398 OpenCode skills** and **8 skill-local agent collections**, exported from seven upstream repositories with full commit provenance. It is a collection rather than an application: there is no build step and no repository-wide test suite.

The collection's original packaging is MIT-licensed. Exported third-party content remains under its own licenses and notices; see `THIRD_PARTY_NOTICES.md` and `licenses/`.

## Common commands

Install into the default OpenCode configuration directory (`~/.config/opencode`):

```bash
./setup.sh
```

Install into a different configuration directory:

```bash
./setup.sh /path/to/opencode-config
```

The installer merges the export into the destination, leaves existing files unchanged, and does not delete files, install dependencies, load environment files, or execute exported skill scripts.

Validate the installer and current export inventory:

```bash
bash -n setup.sh
git diff --check
find skills -mindepth 1 -maxdepth 1 -type d | wc -l       # 398
find skills -type f | wc -l                                 # 2388
find agents -mindepth 1 -maxdepth 1 -type d | wc -l       # 8
find agents -type f | wc -l                                 # 16
find skills -mindepth 2 -maxdepth 2 -name OPENCODE-SOURCE.md | wc -l  # 398
```

Smoke-test installation without touching an active OpenCode configuration:

```bash
test_config="$(mktemp -d)"
./setup.sh "$test_config"
find "$test_config/skills" -mindepth 1 -maxdepth 1 -type d | wc -l  # 398
find "$test_config/agents" -mindepth 1 -maxdepth 1 -type d | wc -l  # 8
```

## Architecture

- `skills/<skill-name>/SKILL.md` is the entry point for each skill. Supporting scripts, references, assets, and notices remain beside it so skill-relative paths continue to work.
- `skills/<skill-name>/OPENCODE-SOURCE.md` records the upstream repository, full commit pin, source path, and conversion notes. Keep these records aligned with the exported content.
- `agents/<skill-name>/` is a separate discovery projection of genuine skill-local agent files. The original copies remain inside their skill directories; no standalone agents were invented. The current projection contains 16 files across 8 directories.
- `.env.example` is an aggregate list of 206 empty environment-variable placeholders referenced by the skills. It is documentation, not an automatically loaded configuration file.
- `setup.sh` copies `skills/` and `agents/` into an OpenCode configuration directory without overwriting existing files.
- `THIRD_PARTY_NOTICES.md` maps all seven upstream repositories to their pins and skill counts. `licenses/` contains the six retrieved pinned upstream root MIT notices; per-skill notices remain in their skill directories.
- `EXPORT_REPORT.md` is the public inventory, sanitization, binary-review, and exclusion summary.

## Key files

| File | Role |
| --- | --- |
| `README.md` | Installation, caveats, and generated alphabetical indexes |
| `setup.sh` | Non-destructive copy-based bootstrap |
| `.env.example` | Empty environment-variable reference; never add real values |
| `LICENSE` | MIT license for the collection's original packaging only |
| `THIRD_PARTY_NOTICES.md` | Upstream provenance and licensing boundaries |
| `licenses/` | Reproduced upstream root license notices |
| `CONTRIBUTING.md` | Contribution and verification workflow |
| `EXPORT_REPORT.md` | Public export and review evidence summary |

## Change guidelines

1. Preserve existing exported content, attribution, per-skill notices, and provenance records.
2. Do not add credentials, real `.env` files, private paths, generated caches, or dependency directories.
3. Do not imply that every exported skill is MIT-licensed. Review upstream terms for each change, especially content without an explicit license.
4. Treat skill instructions and scripts as executable third-party content. Review them before running them; packaging verification must not execute exported skill scripts.
5. When adding or removing a skill or projected agent directory, regenerate the README indexes from the actual directory tree rather than inventing entries.
6. Keep `agents/<skill-name>/` synchronized with the corresponding genuine skill-local agent files when updating an export.
7. Run the inventory checks above and smoke-test `setup.sh` in a temporary directory before submitting packaging changes. Re-run the complete sanitizer on the final publication tree after packaging changes.
