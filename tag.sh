#! /bin/sh
branch=$(git symbolic-ref --short -q HEAD)
echo "--------------------------------------------------------------------------------"
echo "current branch: $branch"
tagName=${branch: 10}
echo "tag name: $branch"
git tag ${tagName}
git push --tags
