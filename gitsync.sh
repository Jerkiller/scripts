#!/usr/bin/env bash
# Fetch remote changes, prune stale references, and pull the current branch.
# Delete local branches already merged into the current branch with a soft delete.
# Protected branches and the current branch are never deleted.

set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: run this script from inside a Git repository." >&2
    exit 1
fi

git fetch -p
git pull

current_branch=$(git branch --show-current)
if [[ -z "$current_branch" ]]; then
    echo "Error: detached HEAD; no branch can be used as the merge target." >&2
    exit 1
fi

git branch --merged "$current_branch" --format='%(refname:short)' |
while IFS= read -r branch; do
    case "$branch" in
        "$current_branch"|main|master|develop|development)
            continue
            ;;
    esac

    git branch -d "$branch"
done
