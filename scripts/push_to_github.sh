#!/usr/bin/env bash
set -euo pipefail

# Create a GitHub repo and push current directory.
# Required env vars:
#   GITHUB_TOKEN   - personal access token with 'repo' scope
#   REPO_NAME      - name for the new repository
# Optional env vars:
#   GITHUB_ORG     - organization to create the repo under (if unset, creates under user)
#   GITHUB_USERNAME- your GitHub username (needed to set remote if no org)
#   PRIVATE        - "true" or "false" (default: true)

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

if [ -z "${GITHUB_TOKEN:-}" ] || [ -z "${REPO_NAME:-}" ]; then
  echo "[error] Set GITHUB_TOKEN and REPO_NAME environment variables." >&2
  exit 1
fi

PRIVATE=${PRIVATE:-true}

API="https://api.github.com"
AUTH_HEADER="Authorization: token $GITHUB_TOKEN"
JSON_PAYLOAD=$(jq -nc --arg name "$REPO_NAME" --argjson private $( [ "$PRIVATE" = "true" ] && echo true || echo false ) '{name:$name, private:$private}')

if [ -n "${GITHUB_ORG:-}" ]; then
  # Create under organization
  CREATE_URL="$API/orgs/$GITHUB_ORG/repos"
  OWNER="$GITHUB_ORG"
else
  # Create under authenticated user
  CREATE_URL="$API/user/repos"
  if [ -z "${GITHUB_USERNAME:-}" ]; then
    # Try to infer username from API
    GITHUB_USERNAME=$(curl -s -H "$AUTH_HEADER" "$API/user" | jq -r .login)
  fi
  OWNER="$GITHUB_USERNAME"
fi

echo "[info] Creating repo $OWNER/$REPO_NAME (private=$PRIVATE) ..."
RESP=$(curl -s -o /tmp/gh_create_resp.json -w "%{http_code}" -H "$AUTH_HEADER" -H 'Accept: application/vnd.github+json' -d "$JSON_PAYLOAD" "$CREATE_URL")
if [ "$RESP" != "201" ] && [ "$RESP" != "422" ]; then
  echo "[error] GitHub API returned HTTP $RESP" >&2
  cat /tmp/gh_create_resp.json >&2 || true
  exit 1
fi

REMOTE_URL="https://github.com/$OWNER/$REPO_NAME.git"

echo "[info] Setting remote origin to $REMOTE_URL"
git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE_URL"

# Push using token without storing it in remote URL
echo "[info] Pushing main branch..."
GIT_ASKPASS_SCRIPT=$(mktemp)
cat > "$GIT_ASKPASS_SCRIPT" <<'EOF'
#!/usr/bin/env bash
echo "$GITHUB_TOKEN"
EOF
chmod +x "$GIT_ASKPASS_SCRIPT"
GIT_ASKPASS="$GIT_ASKPASS_SCRIPT" GIT_USERNAME="$OWNER" GITHUB_TOKEN="$GITHUB_TOKEN" git push -u origin main
rm -f "$GIT_ASKPASS_SCRIPT"

echo "[done] Repo available at: $REMOTE_URL"

