#!/bin/bash
# Claude Code Notification 훅 - 권한 요청 및 사용자 입력 대기 알림
#
# 이 스크립트는 Claude Code가 Notification 이벤트를 발생시킬 때 실행됩니다.
# 주로 권한 요청이나 사용자 입력 대기 상황에서 Slack 알림을 보냅니다.

# .env.local 파일에서 Slack 웹훅 URL 로드
if [ -f "$CLAUDE_PROJECT_DIR/.env.local" ]; then
    source "$CLAUDE_PROJECT_DIR/.env.local"
else
    echo "오류: .env.local 파일을 찾을 수 없습니다: $CLAUDE_PROJECT_DIR/.env.local" >&2
    exit 1
fi

# Slack 웹훅 URL 확인
if [ -z "$SLACK_WEBHOOK_URL" ]; then
    echo "오류: SLACK_WEBHOOK_URL이 설정되지 않았습니다." >&2
    exit 1
fi

# JSON 입력에서 메시지 추출 (있는 경우)
MESSAGE=$(jq -r '.message')

# 프로젝트명 추출
PROJECT_NAME=$(basename "$CLAUDE_PROJECT_DIR")

# 현재 시간
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# 디버깅을 위한 변수 출력 (stderr로 출력)
echo "DEBUG: MESSAGE = '$MESSAGE'" >&2
echo "DEBUG: PROJECT_NAME = '$PROJECT_NAME'" >&2
echo "DEBUG: TIMESTAMP = '$TIMESTAMP'" >&2

# JSON payload 생성 (jq로 값을 안전하게 이스케이프)
PAYLOAD=$(jq -n \
  --arg project "$PROJECT_NAME" \
  --arg message "$MESSAGE" \
  --arg timestamp "$TIMESTAMP" \
  '{channel: "#claude-code", username: "Claude Code", text: "🔔 권한 요청 알림\n\n프로젝트: \($project)\n상태: \($message)\n시간: \($timestamp)\n\nClaude Code에서 알림이 도착했습니다.", icon_emoji: ":bell:"}')

echo "DEBUG: PAYLOAD = '$PAYLOAD'" >&2

# 한글이 커맨드라인 인자로 전달되면 Windows ANSI 코드페이지를 거치며 깨지므로
# 임시 파일에 UTF-8로 기록한 뒤 파일로 전송한다
PAYLOAD_FILE=$(mktemp)
printf '%s' "$PAYLOAD" > "$PAYLOAD_FILE"

# Slack으로 알림 전송
curl -X POST \
  -H "Content-Type: application/json" \
  --data-binary "@$PAYLOAD_FILE" \
  "$SLACK_WEBHOOK_URL" > /dev/null 2>&1

rm -f "$PAYLOAD_FILE"

# 성공 여부 확인
if [ $? -eq 0 ]; then
    echo "Slack 알림이 성공적으로 전송되었습니다." >&2
else
    echo "Slack 알림 전송에 실패했습니다." >&2
    exit 1
fi