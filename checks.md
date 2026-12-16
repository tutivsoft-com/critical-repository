# Local checks on 2026-12-17

The original [entry point](start.sh) ran successfully but pointed readers to a native app workflow that did not exist. It now prints the current version and identifies the repository as supporting material.

From the repository root in Git Bash, these commands passed for version 0.0.2.

```sh
bash -n start.sh
bash -n tests/check.sh
bash start.sh
bash tests/check.sh
```

Observed output from the last two commands follows.

```text
critical-repository 0.0.2
Supporting material only. See README.md and architecture.md.
PASS startup and version references
```

The [regression check](tests/check.sh) invokes the script from a subdirectory and compares its output with [VERSION](VERSION). It also checks the [README](README.md) and the current [manifest](rahul_manifest.yaml) version.

Separate content checks parsed the YAML and verified document paths and Markdown links. No graphical client or service was present to test. No external API credentials were exercised by the script.
