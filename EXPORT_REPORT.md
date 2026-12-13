# Export Report

## Scope

This public report summarizes the curated OpenCode export, its provenance, and the initial sanitization review. The collection contains **398 skills** from **7 upstream repositories**, plus a separate discovery projection of **16 agent files across 8 skill-local agent directories**. Each skill retains an `OPENCODE-SOURCE.md` record with a full upstream commit pin.

## Source and export inventory

| Measure | Result |
| --- | ---: |
| Source skill directories | 398 |
| Exported skill directories | 398 |
| Skill files initially exported | 2,390 |
| Generated coverage artifacts excluded | 2 |
| Retained skill files | **2,388** |
| Skills with separately projected agent directories | 8 |
| Projected agent files | 16 |
| Upstream repositories / unique full commit pins | 7 / 7 |
| Per-skill provenance records | 398 |
| Empty entries in `.env.example` | 206 |
| Preserved skill-local license/copying notices | 23 |
| Retrieved upstream root MIT notices added under `licenses/` | 6 |

The agent projection contains only genuine skill-local agent files. Original copies remain inside their corresponding skill directories to preserve internal references; no standalone agents were invented. Projected agent files are counted separately from retained skill files.

## Upstream provenance

| Upstream repository | Skills | Full commit pin |
| --- | ---: | --- |
| [ComposioHQ/skills](https://github.com/ComposioHQ/skills) | 1 | `c4b270016aa8c832bb6d5824175da1bb94690b89` |
| [JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills) | 22 | `bf1ff076e25f8da4a339eb1c8cf03361fea5ea4c` |
| [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code) | 328 | `4adeee6732a12d1540f49a4d50a38ce8c97f9a53` |
| [anthropics/skills](https://github.com/anthropics/skills) | 19 | `c82f95bc9d46711013adb11f692bcd915f559ce0` |
| [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) | 7 | `9c9560a870fd490b0e1a847f2c8401a50e2d931d` |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 6 | `95b29e8302d486bb41278b3e0d3602637d7e059a` |
| [obra/superpowers](https://github.com/obra/superpowers) | 15 | `522986dabe61efd8bee711a6ffe30df679cf6195` |

The collection packaging is MIT-licensed, but third-party content remains under its own licenses. Six pinned upstream root MIT notices are reproduced in `licenses/`; 18 Anthropic per-skill notices are preserved. At the pinned tree, `doc-coauthoring` has no root or per-skill license to preserve, so no license is implied for that skill. See `THIRD_PARTY_NOTICES.md` for the complete licensing boundary.

## Initial sanitization and binary review

- The initial sanitizer result was **PASS WITH WARNINGS**, with **0 unresolved critical findings** in the exported content.
- The scan covered 2,296 text files and included secrets, private data, internal references, dangerous files, configuration completeness, Git history, source/export fidelity, and redistribution review.
- All 206 environment entries were confirmed to be unique, empty, syntactically valid placeholders, with no missing or stale referenced names at the time of the scan.
- **110 binary assets** were identified but not decoded or text-scanned: 108 TTF files, 1 PDF, and 1 GZ archive. The user explicitly confirmed opening and reviewing all 110 files before packaging.
- The warnings concerned binary review and redistribution packaging. The required root notices and third-party licensing explanations are now included in the packaging.

This initial result predates the packaging files added alongside this report. It is not a final sanitizer verdict on the completed publication tree; a full post-packaging scan remains required before release.

## Exclusions

Two generated coverage artifacts were deliberately excluded after the initial copy:

- `skills/ui-styling/scripts/.coverage`
- `skills/ui-styling/scripts/tests/coverage-ui.json`

The export policy also excluded dependency directories, virtual environments, caches, logs, real environment files, private keys and key containers, credential stores, and external symlinks. Original attribution, provenance, supporting assets, and license notices were retained.

## Release status

This report documents inventory and review evidence only. It makes no claim that a final post-packaging sanitizer run, remote repository creation, or final push has occurred.
