#!/usr/bin/env bash
# Usage: scripts/bump.sh <token>
# Sets version and sha256 in Casks/<token>.rb from the newest zip or dmg on the cask's homepage.
# In this repository's GitHub Actions, first copies the file to a release, because the casks download from there.
# Runs on Linux and macOS. Needs `brew install sevenzip`.
set -euo pipefail

cask="Casks/$1.rb"
homepage="$(sed -nE 's/^  homepage "(.*)"/\1/p' "${cask}")"
ext="$(sed -nE 's/^  url ".*\.(zip|dmg).*"/\1/p' "${cask}")"
app="$(sed -nE 's/^  app "([^"]*)".*/\1/p' "${cask}")"
page="$(curl -fsSL "${homepage}")"
file="$(grep -oE "ilyabirman-$1(-[0-9.]+)?\.${ext}" <<<"${page}" | sort -V | tail -n 1)"

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT
curl -fsSL -o "${tmp}/${file}" "${homepage}download/${file}"
# In a dmg, 7-Zip shows the app inside a folder named after the volume.
[[ "${ext}" == dmg ]] && app="*/${app}"
# -sns- leaves out extended attributes, which 7-Zip would append to the plist.
7zz e -so -sns- "${tmp}/${file}" "${app}/Contents/Info.plist" >"${tmp}/Info.plist"

# The same version that `brew livecheck` and `brew audit` read from the app.
version="$(brew ruby -e 'require "bundle_version"; require "plist"; puts Homebrew::BundleVersion.from_info_plist_content(Plist.parse_xml(ARGV[0])).nice_version' "${tmp}/Info.plist")"
sha256="$(shasum -a 256 "${tmp}/${file}" | cut -d ' ' -f 1)"

repository=ilyabirman/homebrew-tap
# The release comes before the cask that points to it. A local run or a fork publishes nothing.
if [[ "${GITHUB_REPOSITORY:-}" == "${repository}" ]]
then
  tag="$1-${version//,/-}"
  # The LGPL requires directions to the sources of the libraries in Seret.
  notes="Unmodified copy of the file from ${homepage}
The app belongs to its authors. If it contains LGPL libraries, their sources are on the same page."
  # Unlike `gh release view`, `gh api` does not find a draft left by an interrupted upload.
  gh api --silent "repos/${repository}/releases/tags/${tag}" ||
    gh release create "${tag}" "${tmp}/${file}" --repo "${repository}" --notes "${notes}" >&2
fi

sed -E "s/^  version \".*\"/  version \"${version}\"/; s/^  sha256 \".*\"/  sha256 \"${sha256}\"/" "${cask}" >"${tmp}/cask.rb"
cp "${tmp}/cask.rb" "${cask}"
echo "${version}"
