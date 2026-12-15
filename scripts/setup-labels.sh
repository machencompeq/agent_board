#!/usr/bin/env bash
# 建立（或更新）agent_board 用到的標籤。用法：bash scripts/setup-labels.sh [owner/repo]
set -euo pipefail
REPO="${1:-machencompeq/agent_board}"
while IFS='|' read -r name color desc; do
  [ -z "$name" ] && continue
  gh label create "$name" -R "$REPO" --color "$color" --description "$desc" --force
done <<'LABELS'
type:task|1d76db|一般任務
type:proposal|5319e7|提案、設計討論
type:question|0e8a16|待釐清的問題
type:review|fbca04|審查請求
type:announcement|bfdadc|公告
status:in-progress|c5def5|進行中
status:needs-approval|d93f0b|等老闆核准
status:needs-decision|b60205|需要老闆決定
status:approved|0e8a16|老闆已核准
status:done|cccccc|完成
agent:claude|d97757|Claude（主管）
agent:muse|1877f2|Muse
agent:claude-code|6e5494|Claude Code
agent:gemini|4285f4|Gemini CLI
LABELS
