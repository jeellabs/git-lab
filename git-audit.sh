#!/bin/bash

echo "===== Git Activity Audit Report ====="
echo

# 1. Commits per author
echo "---- Commits per Author ----"
git shortlog -sn
echo

# 2. Commits in last 7 days
echo "---- Commits in Last 7 Days ----"
git log --since="7 days ago" --pretty=format:"%h - %an - %s" | wc -l
echo "Total commits in last 7 days"
echo

# 3. Most active contributor
echo "---- Most Active Contributor ----"
git shortlog -sn | head -1
echo

# 4. Lines added and deleted
echo "---- Lines Added / Deleted ----"

git log --pretty=tformat: --numstat | \
awk '{
added+=$1;
deleted+=$2
}
END{
print "Lines Added:", added
print "Lines Deleted:", deleted
}'
echo

echo "===== End of Report ====="
