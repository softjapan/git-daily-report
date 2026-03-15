#!/bin/bash
# ファイル: .claude/skills/git-daily-report/scripts/generate.sh

set -euo pipefail

echo "=== GIT DAILY REPORT DATA ==="
echo ""

# 日付
echo "[DATE]"
date "+%Y-%m-%d (%A)"
echo ""

# 現在のブランチ
echo "[BRANCH]"
git branch --show-current
echo ""

# 今日のコミット一覧
echo "[TODAY_COMMITS]"
git log --oneline --after="$(date '+%Y-%m-%d') 00:00:00" --format="%h %ai %s" 2>/dev/null || echo "No commits today"
echo ""

# 今日の変更統計
echo "[TODAY_STATS]"
git log --after="$(date '+%Y-%m-%d') 00:00:00" --shortstat 2>/dev/null || echo "No stats"
echo ""

# 変更されたファイル一覧
echo "[CHANGED_FILES]"
git log --after="$(date '+%Y-%m-%d') 00:00:00" --name-only --format="" 2>/dev/null | sort -u || echo "None"
echo ""

echo "=== END ==="