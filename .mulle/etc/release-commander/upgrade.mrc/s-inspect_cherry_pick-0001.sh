#!/bin/bash
set -e

: "mulle-http Inspect NGINX upstream and cherry-pick fix"

# Step 1a: Fetch NGINX upstream tags
echo "Fetching NGINX upstream tags..."
git fetch --tags "https://github.com/nginx/nginx"

# Step 1b: Show recent HTTP parser related commits
echo "Recent NGINX HTTP parser commits:"
git log --oneline --since="2024-01-01" -- nginx/http_parser.c | head -10

# Step 1c: Cherry-pick the fix (commit hash should be provided or selected)
# Usage: ./s-inspect_cherry_pick-0001.sh <nginx-commit-hash>
NGINX_COMMIT="${1:-}"

if [ -z "$NGINX_COMMIT" ]; then
   echo "No commit hash provided. Please select a commit from the list above."
   echo "Example: ./s-inspect_cherry_pick-0001.sh <nginx-commit-hash>"
   exit 1
fi

echo "Cherry-picking commit ${NGINX_COMMIT} to mulle-http..."

# Checkout mulle-http main branch
cd /home/src/srcO/mulle-c/mulle-http
git checkout main

# Cherry-pick the NGINX commit
git cherry-pick "${NGINX_COMMIT}"

# Resolve any conflicts
if [ $? -ne 0 ]; then
   echo "Conflicts detected — resolving..."
   git status
   echo "Please resolve conflicts manually or abort with: git cherry-pick --abort"
   exit 1
fi

echo "Cherry-pick successful. Fix applied from NGINX commit ${NGINX_COMMIT}."