#!/bin/bash

echo "===== Safe Mass Git Pull Tool ====="
echo

BASE_DIR=$(pwd)

for repo in */.git
do
    repo_dir=$(dirname "$repo")

    echo "Checking repository: $repo_dir"

    cd "$repo_dir" || continue

    # Detect uncommitted changes
    if [ -n "$(git status --porcelain)" ]; then
        echo "WARNING: Uncommitted changes found in $repo_dir"
        echo "Skipping repository..."
        echo
    else
        echo "Safe repository. Pulling updates..."

        git pull

        echo "Pull completed for $repo_dir"
        echo
    fi

    cd "$BASE_DIR"

done

echo "===== Process Completed ====="
