---
title: "Scripts stay small and Bash only"
scope: "file"
path: "scripts/*.sh"
severity_min: "medium"
---

## Instructions

The maintainer wants as little code as possible in `scripts/`.

- Use Bash, `brew`, `7zz` from Homebrew's `sevenzip`, and tools that both Ubuntu and macOS have, such as `curl`, `sed` and `shasum`. Flag any use of Perl.
- Use only options that work in both the GNU and the BSD forms of the tools, because the scripts run on Ubuntu runners and on Macs. Flag `sed -i`: its two forms are incompatible.
- Keep the scripts clean under `shellcheck -o all`.
- Flag a change that adds code without need: a longer way to do what a shorter line already does, or a check for a case that cannot happen.

## Examples

### Bad example

```bash
perl -pi -e "s/^  version \".*\"/  version \"${version}\"/" "${cask}"
```

### Good example

```bash
sed -E "s/^  version \".*\"/  version \"${version}\"/" "${cask}" >"${tmp}/cask.rb"
```
