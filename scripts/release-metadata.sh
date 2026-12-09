#!/usr/bin/env bash

set -euo pipefail

version_file="${VERSION_FILE:-iosApp/Configuration/Version.xcconfig}"
target_ref="${1:-HEAD}"

if ! git cat-file -e "${target_ref}^{commit}" 2>/dev/null; then
    echo "Unknown release target: ${target_ref}" >&2
    exit 1
fi

read_version() {
    local commit="$1"
    git show "${commit}:${version_file}" \
        | sed -nE 's/^[[:space:]]*MARKETING_VERSION[[:space:]]*=[[:space:]]*([^[:space:]#]+).*$/\1/p' \
        | head -n 1
}

current_version=""
current_bump=""
previous_version=""
previous_bump=""

while IFS= read -r commit; do
    version="$(read_version "$commit")"
    [[ -n "$version" ]] || continue

    if [[ -z "$current_version" ]]; then
        current_version="$version"
        current_bump="$commit"
    elif [[ "$version" != "$current_version" ]]; then
        previous_version="$version"
        previous_bump="$commit"
        break
    fi
done < <(git log "$target_ref" --format='%H' -- "$version_file")

if [[ -z "$current_bump" ]]; then
    echo "Could not read a MARKETING_VERSION from ${version_file}." >&2
    exit 1
fi

if [[ -z "$previous_bump" ]]; then
    # A repository whose history holds a single version (this fork's initial
    # import) has no earlier bump to compare against. Baseline on the current
    # bump instead of failing: the "bump is the final change" range is then
    # empty, and the first release is not blocked on history it never had.
    echo "Only one MARKETING_VERSION in history; baselining on ${current_version}." >&2
    previous_version="$current_version"
    previous_bump="$current_bump"
fi

if [[ ! "$current_version" =~ ^[0-9A-Za-z][0-9A-Za-z._-]*$ ]]; then
    echo "Invalid release version: ${current_version}" >&2
    exit 1
fi

printf 'version=%s\n' "$current_version"
printf 'tag=%s-beta\n' "${current_version%-beta}"
printf 'release_commit=%s\n' "$(git rev-parse "${target_ref}^{commit}")"
printf 'current_bump=%s\n' "$current_bump"
printf 'previous_version=%s\n' "$previous_version"
printf 'previous_bump=%s\n' "$previous_bump"
