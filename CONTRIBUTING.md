# Contributing

Thank you for improving this curated OpenCode export. Contributions should make the collection easier to verify, install, and trace to its upstream sources without obscuring third-party ownership.

## Ways to contribute

- Fix broken installation instructions, links, indexes, or packaging files.
- Correct provenance records or upstream attribution with verifiable evidence.
- Update an exported skill while preserving its supporting files and notices.
- Report unsafe instructions, exposed credentials, missing notices, or unexpected binary content.
- Propose clearly scoped new skills with a full upstream commit pin and a redistribution/licensing review.

For bug reports and feature requests, use the templates in `.github/ISSUE_TEMPLATE/`.

## Contribution rules

1. **Preserve attribution.** Keep every applicable `OPENCODE-SOURCE.md`, license, and copying notice. New or updated provenance must identify the upstream repository, source path, and full commit hash.
2. **Respect licensing.** The repository's MIT license covers only the collection's original packaging. Third-party content remains under its own terms. Do not label all upstream content as MIT or add a license where upstream has not granted one.
3. **Avoid unrelated rewrites.** Do not reformat or normalize large portions of exported content merely to change style. Keep diffs focused and reviewable.
4. **Keep secrets out.** Never commit real credentials, private environment files, personal data, local absolute paths, or private service endpoints. Add only empty variable names to `.env.example`.
5. **Review executable content.** Skills can contain scripts and instructions that run commands or access networks. Do not execute exported skill scripts as part of packaging verification.
6. **Account for binaries.** Call out new or changed binary assets in your pull request so reviewers can inspect them explicitly.
7. **Update generated indexes.** If the directory inventory changes, regenerate the README skill and agent indexes from the actual tree. Keep entries alphabetical and linked.
8. **Maintain agent projections.** Files under `agents/<skill-name>/` mirror genuine skill-local agent files. Keep the projection synchronized with the originals retained under `skills/`.

## Local verification

Run these checks from the repository root:

```bash
bash -n setup.sh
git diff --check
find skills -mindepth 1 -maxdepth 1 -type d | wc -l
find skills -type f | wc -l
find agents -mindepth 1 -maxdepth 1 -type d | wc -l
find agents -type f | wc -l
```

The baseline export has 398 skill directories, 2,388 retained skill files, 8 projected agent directories, and 16 projected agent files. If your change intentionally alters an inventory count, update the documentation and export report with the actual totals.

Smoke-test installation in a temporary directory rather than an active configuration:

```bash
test_config="$(mktemp -d)"
./setup.sh "$test_config"
find "$test_config/skills" -mindepth 1 -maxdepth 1 -type d | wc -l
find "$test_config/agents" -mindepth 1 -maxdepth 1 -type d | wc -l
```

Confirm that the installer does not overwrite existing files, that all README index links resolve, and that any modified provenance still points to the intended full commit. Run the complete sanitization process on the final tree before publication.

## Environment placeholders

`.env.example` is a consolidated reference, not an automatically loaded runtime file. Add only names actually referenced by exported skills, with empty values. Never place real values in the file, and do not assume every skill reads the same environment file.

## Reporting security concerns

Do not paste live credentials, private data, exploit payloads, or other sensitive material into a public issue. Redact logs and rotate any credential that may have been exposed. Provide only the minimum reproducible details needed for maintainers to investigate.

## License of contributions

Original packaging contributions are accepted under the repository's MIT license. Imported or updated third-party material remains subject to its own upstream licenses and notices.
