#!/usr/bin/env bash
# Install dotfiles with GNU Stow. Every top-level directory is a package.
#
#   ./install.sh                 install all packages
#   ./install.sh nvim yazi       install only these packages
#   ./install.sh -n              show what would happen, change nothing
#   ./install.sh -l              list packages
#
# Existing files that are not already linked to this repo are moved to
# <file>.bak-YYYY-MM-DD before stowing.

set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target="${TARGET:-$HOME}"
stamp="$(date +%F)"
dry_run=0

usage() { sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }

# A package is a top-level, non-hidden directory that holds at least one file.
all_packages() {
  local dir
  for dir in "$repo"/*/; do
    dir="${dir%/}"
    [ -n "$(find "$dir" -type f -print -quit)" ] && basename "$dir"
  done
}

pending=0
declare -A relinked=()

# Make room for stow: drop absolute symlinks into this package (stow does not
# own those and aborts, it recreates them as relative links) and move aside
# any other existing file.
backup_conflicts() {
  local pkg="$1" file rel dest dir
  pending=0
  while IFS= read -r -d '' file; do
    rel="${file#"$repo/$pkg/"}"
    dest="$target/$rel"

    dir="$(dirname "$dest")"
    while [ "$dir" != "$target" ] && [ "$dir" != "/" ]; do
      if [ -L "$dir" ] && [ -z "${relinked[$dir]:-}" ] && [[ "$(readlink "$dir")" = /* ]] \
         && [[ "$(readlink -f "$dir")/" = "$repo/$pkg/"* ]]; then
        relinked[$dir]=1
        echo "  relink: $dir (absolute -> relative)"
        pending=1
        [ "$dry_run" -eq 1 ] || rm -- "$dir"
      fi
      dir="$(dirname "$dir")"
    done

    [ -e "$dest" ] || [ -L "$dest" ] || continue
    # Already linked to this repo (directly or through a folded directory).
    [ "$(readlink -f "$dest")" = "$(readlink -f "$file")" ] && continue
    echo "  backup: $dest -> $dest.bak-$stamp"
    pending=1
    [ "$dry_run" -eq 1 ] || mv -- "$dest" "$dest.bak-$stamp"
  done < <(find "$repo/$pkg" \( -type f -o -type l \) -print0)
}

packages=()
while [ $# -gt 0 ]; do
  case "$1" in
    -n|--dry-run) dry_run=1 ;;
    -l|--list) all_packages; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
    *) packages+=("${1%/}") ;;
  esac
  shift
done

command -v stow >/dev/null || { echo "stow not found (sudo pacman -S stow)" >&2; exit 1; }

if [ ${#packages[@]} -eq 0 ]; then
  mapfile -t packages < <(all_packages)
else
  known="$(all_packages)"
  for pkg in "${packages[@]}"; do
    grep -qx -- "$pkg" <<<"$known" || { echo "unknown package: $pkg (see -l)" >&2; exit 2; }
  done
fi

stow_flags=(--dir="$repo" --target="$target" --restow)
[ "$dry_run" -eq 1 ] && stow_flags+=(--no)

for pkg in "${packages[@]}"; do
  echo "==> $pkg"
  backup_conflicts "$pkg"
  if [ "$dry_run" -eq 1 ] && [ "$pending" -eq 1 ]; then
    echo "  (stow simulation skipped: the changes above come first)"
    continue
  fi
  stow "${stow_flags[@]}" "$pkg"
done
