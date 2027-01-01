# Adding an app

Each app is one cask in `Casks/<token>.rb`.
The scheduled `bump` workflow updates every cask in that folder with `scripts/bump.sh`.
Each cask gets its own job on Ubuntu, so a broken cask does not stop the others.
After a cask is updated on `main`, a macOS job audits, installs and uninstalls it.
If that job fails, the update is already published, so fix the cask or revert the commit.
A manual run on a branch other than `main` only tries the update: it pushes no commits and starts no macOS job.
But on any branch, it publishes the [releases](#how-the-releases-work) that the casks need and that do not exist yet.
macOS jobs run on the runner from the `MACOS_RUNNER` repository variable, or on GitHub's `macos-26` if it is not set.

## Write the cask

Get the author's permission to publish copies of the files in this repository's releases.
Use `seret.rb` as the template, or `bell.rb` if the file name has no version, and replace the token in the `url` and in the `livecheck` block.
`scripts/bump.sh` relies on these assumptions about the author's site:

- The `homepage` links to `ilyabirman-<token>-<version>.zip` or `.dmg`, or to `ilyabirman-<token>.zip` if the file name has no version.
  The extension is the same as in the cask's `url`, so `bump.sh` ignores a file of the other type.
- The file is in `<homepage>download/`.
- The `.app` from the cask's `app` stanza is at the top level of the zip or dmg. If the file name has a version, the app's `CFBundleShortVersionString` equals it.
- The author raises `CFBundleVersion` whenever a file is re-uploaded under the same name.

`version` is the version that Homebrew reads from the app's `Info.plist`.
Usually it is `"<CFBundleShortVersionString>,<CFBundleVersion>"`.
If `CFBundleVersion` repeats the short version, as Bell's `1` and `1.0` do, Homebrew uses only `<CFBundleShortVersionString>`.
The `url` builds the release tag from `version` and the file name from `version.csv.first`.
The `livecheck` block reads the version from the release tags, so `brew livecheck` and `brew audit` agree with `version`.

If the first three assumptions break, the bump workflow fails on `bump.sh` or on `brew fetch`, and the cask stays unchanged.

Before you merge the cask, run the `bump` workflow on its branch. It creates the release, and without it the install fails.

## How the releases work

The author can replace a file on the website under the same name.
If Homebrew downloaded from there, the cask's `sha256` would be wrong until the next `bump`, and the install would fail.
So every cask downloads a copy from this repository's releases, and the tag is `<token>-<version>` with `-` instead of the comma.

In the `bump` workflow, `bump.sh` downloads the author's file, creates the release if it does not exist and only then updates the cask.
Then `brew fetch` downloads the file from the release and compares it with the cask's `sha256`.
On your computer, `bump.sh` updates the cask but does not create a release.

If the author replaces a file but the version stays the same, the release keeps the old file, and the workflow fails on `brew fetch` with a checksum mismatch.
Users keep installing the old file, and the workflow fails on every run until someone acts.
This is most likely for Bell, whose version has no build number.
Ask the author to raise `CFBundleVersion`.

The release description sends people to the `homepage` for the sources of LGPL libraries.
If an app contains such libraries, as Seret does, check that the author publishes their sources there.

## Allow apps that are not notarized

`brew audit` fails on apps that Gatekeeper rejects.
For such an app, add its token to `audit_exceptions/signing_audit_skiplist.json`:

```json
{
  "bell": "all",
  "<token>": "all"
}
```

Then add the `postflight_steps` block from `bell.rb` and explain the Gatekeeper behaviour in `README.md`.

## Check the cask locally

```sh
brew style Casks/<token>.rb
brew install sevenzip   # bump.sh reads the archives with it
scripts/bump.sh <token>
```

After the `bump` workflow has created the release:

```sh
brew audit --cask --online ilyabirman/tap/<token>
brew install --cask ilyabirman/tap/<token>
```

Do not add `--new` to this `brew audit`: together with `--online`, it rejects downloads from a GitHub repository with few stars.

## Add the app to the README

Extract the icon from the app bundle:

```sh
sips -s format png -Z 256 /Applications/<App>.app/Contents/Resources/AppIcon.icns --out assets/<token>.png
```

Add a row to the apps table in both the English and the Russian section.
Each table is sorted by the app's name in the alphabet of its language, so the two tables can list the apps in different orders.
For example, Bell comes before Seret, and Вейкапсун comes before Колокол.
The app names in the Gatekeeper section follow the same rule.
