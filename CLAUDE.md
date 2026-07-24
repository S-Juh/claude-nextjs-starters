@AGENTS.md

# Claude Code 전용 설정

## 커스텀 명령어
- `/new-page <route-path>` — App Router 컨벤션에 맞춰 새 라우트의 `page.tsx` 생성
- `/commit` — 이모지 컨벤셔널 커밋 메시지로 커밋 생성 (커밋 서명 추가 금지)

## 서브에이전트
- `claude-nextjs-starters-explore` — 코드 탐색 전용(읽기 전용). 파일 위치·심볼 검색에 사용, 리뷰/리팩터링 제안 용도로는 사용하지 말 것

## 훅: Slack 알림
- `Stop`/`Notification` 이벤트 시 `.claude/hooks/*.sh`가 Slack 웹훅으로 알림 전송, `.env.local`의 `SLACK_WEBHOOK_URL` 필요(git 미추적, 각자 로컬에 설정)
- **주의**: Windows에서 curl에 한글을 커맨드라인 인자로 넘기면 ANSI 코드페이지(CP949) 변환을 거치며 깨짐 → payload는 임시 파일에 UTF-8로 써서 `curl --data-binary @file`로 전송할 것 (기존 훅 스크립트 참고)
