---
title: "Casks follow the tap's recipe conventions"
scope: "file"
path: "Casks/*.rb"
severity_min: "high"
---

## Instructions

The scheduled `bump` workflow updates every cask with `scripts/bump.sh`, which rewrites only the `version` and `sha256` lines. Check that a cask:

- Downloads from this repository's releases, not from the author's website. The release tag in the `url` is `<token>-#{version.tr(",", "-")}`.
- Has a `livecheck` block that reads the version from the release tags with `strategy :git`, as in `seret.rb`, and a `regex` that starts with the cask's own token.
- Builds the download file name from `version.csv.first` when the author's file name contains a version.
- Keeps a real `sha256`. Flag `sha256 :no_check`: this tap always verifies downloads.
- Writes `version` and `sha256` on single lines as `version "..."` and `sha256 "..."`, because `bump.sh` edits them with `sed`.
- Clears the quarantine flag in `postflight_steps` only for an app that is not notarized. A notarized app must not have this block.
- Installs an `app`, not a `pkg` or an `installer`. Flag `pkg` and `installer`: they run the author's code during installation, often with administrator rights.

## Examples

### Bad example

```ruby
url "https://ilyabirman.net/bell/download/ilyabirman-bell.zip"
sha256 :no_check
```

### Good example

```ruby
url "https://github.com/ilyabirman/homebrew-tap/releases/download/bell-#{version.tr(",", "-")}/ilyabirman-bell.zip"
sha256 "3905010d7417f0b254aee72109b610f6a6703f585611dab269a22765090eddd5"
```
