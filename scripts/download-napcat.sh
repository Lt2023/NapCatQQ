#!/usr/bin/env bash
# Download and verify a fixed NapCat release. Never executes the downloaded file.
set -euo pipefail

version=v4.18.42
base="https://github.com/XingYunStar/NapCatQQ/releases/download/$version"

usage() {
  cat <<'EOF'
Usage: bash scripts/download-napcat.sh [shell|docker|docker-amd64|docker-arm64|framework|windows-node|windows-onekey] [output_dir]
       bash scripts/download-napcat.sh --help

Defaults: shell and the current directory.
docker automatically selects the current machine architecture.
Existing verified files are reused. Existing mismatched files are not overwritten.
EOF
}
fail() { printf 'Error: %s\n' "$*" >&2; exit 1; }

if [[ $# -gt 2 ]]; then usage >&2; exit 2; fi
kind=shell
dest=.
if [[ $# -ge 1 ]]; then kind=$1; fi
if [[ $# -ge 2 ]]; then dest=$2; fi
case "$kind" in
  -h|--help) usage; exit 0 ;;
  docker)
    case "$(uname -m)" in
      x86_64|amd64) kind=docker-amd64 ;;
      aarch64|arm64) kind=docker-arm64 ;;
      *) fail 'Unsupported architecture. Choose a file explicitly for another machine.' ;;
    esac ;;
esac
case "$kind" in
  shell) asset=NapCat.Shell.zip; hash=02e5ff0f79916c1e04c81c1b4590056406fb4293f1f1300c955e71fd08b2829d ;;
  docker-amd64) asset=napcat-docker-v4.18.42-amd64.tar; hash=85e3fd02b58fd836a0177734b6ff77a896000bcfcf209b3b200d7e8b8452df7c ;;
  docker-arm64) asset=napcat-docker-v4.18.42-arm64.tar; hash=0d14594844e9135c760e710754a8778d98649de2ca837fce5a61b69b7d39954d ;;
  framework) asset=NapCat.Framework.zip; hash=118d66bb4849b7fcec05a4cafc9e33ed44f9236d56661f7097aba2ab3081df2e ;;
  windows-node) asset=NapCat.Shell.Windows.Node.zip; hash=77397ac38d66f46383e48f08f35d5f9d37ec575c22069f62d6c600e73b4521ed ;;
  windows-onekey) asset=NapCat.Shell.Windows.OneKey.zip; hash=46c3ec155aa61f12e89bbf97013a21243d00b0019b5565992a88852d7627f39c ;;
  *) usage >&2; exit 2 ;;
esac

command -v curl >/dev/null || fail 'Install curl first.'
command -v sha256sum >/dev/null || fail 'Install sha256sum (GNU coreutils) first.'
mkdir -p -- "$dest"
target="$dest/$asset"

verify() {
  local computed
  computed=$(sha256sum < "$1") || return 1
  [[ $computed == "$hash  -" ]]
}

if [[ -e "$target" || -L "$target" ]]; then
  if [[ -f "$target" && ! -L "$target" ]] && verify "$target"; then
    printf 'Already verified: %s\n' "$target"
    exit 0
  fi
  fail "Existing file is not a matching regular file. Move it aside: $target"
fi

tmp=$(mktemp -- "$dest/.napcat.XXXXXXXX")
trap 'rm -f -- "$tmp"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
curl --proto '=https' --proto-redir '=https' --fail --location --retry 2 --connect-timeout 15 --output "$tmp" "$base/$asset"
verify "$tmp" || fail "SHA-256 mismatch for $asset; the downloaded file was not kept."
# Link atomically and do not overwrite an existing destination, even on a race.
ln -T -- "$tmp" "$target" || fail "Could not safely create $target."
printf 'Verified %s: %s\n' "$version" "$target"
