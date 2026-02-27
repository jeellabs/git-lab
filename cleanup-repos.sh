#!/bin/bash

echo "===== Repository Cleanup Tool ====="
echo

# Dry-run check
DRYRUN=false

if [ "$1" == "--dry-run" ]; then
    DRYRUN=true
    echo "Running in DRY-RUN mode (no changes will be made)"
    echo
fi

# Protected branches
PROTECTED="main master develop"

# Remove stale remote branches
echo "Fetching remote updates..."
git fetch --prune
echo

echo "Checking merged branches..."

# List merged branches
git branch --merged | grep -v "\*" | while read branch
do

    skip=false

    # Skip protected branches
    for p in $PROTECTED
    do
        if [ "$branch" = "$p" ]; then
            skip=true
        fi
    done

    if [ "$skip" = true ]; then
        echo "Skipping protected branch: $branch"
        continue
    fi

    if [ "$DRYRUN" = true ]; then
        echo "[DRY-RUN] Would delete branch: $branch"
    else
        echo "Deleting branch: $branch"
        git branch -d "$branch"
    fi

done

echo
echo "Cleanup Completed"
