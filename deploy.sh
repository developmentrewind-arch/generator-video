#!/usr/bin/env bash
# Deploy otomatis ke GitHub Pages (gratis). Pemakaian: ./deploy.sh [nama-repo]
set -euo pipefail
cd "$(dirname "$0")"
NAME="${1:-generator-video}"

command -v git >/dev/null || { echo "Pasang git dulu: https://git-scm.com/"; exit 1; }
command -v gh  >/dev/null || { echo "Pasang GitHub CLI dulu: https://cli.github.com/"; exit 1; }
gh auth status >/dev/null 2>&1 || gh auth login
OWNER="$(gh api user --jq .login)"

[ -d .git ] || git init -q -b main
git add -A
git -c user.name="$(git config user.name || echo "$OWNER")" \
    -c user.email="$(git config user.email || echo "$OWNER@users.noreply.github.com")" \
    commit -q -m "Situs pertama" || true

gh repo view "$OWNER/$NAME" >/dev/null 2>&1 || gh repo create "$OWNER/$NAME" --public --source=. --remote=origin
git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$OWNER/$NAME.git"

# Aktifkan Pages dengan sumber GitHub Actions sebelum push pertama
gh api -X POST "repos/$OWNER/$NAME/pages" -f build_type=workflow >/dev/null 2>&1 \
  || gh api -X PUT "repos/$OWNER/$NAME/pages" -f build_type=workflow >/dev/null 2>&1 \
  || echo "Peringatan: Pages tidak bisa diaktifkan otomatis. Aktifkan manual: Settings > Pages > Source: GitHub Actions."

git push -u origin main

sleep 8
RUN="$(gh run list --repo "$OWNER/$NAME" --workflow pages.yml --limit 1 --json databaseId --jq '.[0].databaseId' 2>/dev/null || true)"
[ -n "$RUN" ] && gh run watch "$RUN" --repo "$OWNER/$NAME" --exit-status || echo "Cek status di: https://github.com/$OWNER/$NAME/actions"
echo "Alamat situs: https://$(echo "$OWNER" | tr '[:upper:]' '[:lower:]').github.io/$NAME/"
