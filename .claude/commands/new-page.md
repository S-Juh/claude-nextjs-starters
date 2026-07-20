---
description: 'Next.js App Router 컨벤션에 맞춰 새 페이지(page.tsx)를 생성합니다'
allowed-tools:
  [
    'Glob',
    'Read',
    'Write',
  ]
---

# Claude 명령어: New Page

App Router 컨벤션에 맞춰 `src/app` 아래에 새 라우트의 `page.tsx`를 생성합니다.

## 사용법

```
/new-page <route-path>
```

예: `/new-page about`, `/new-page blog/[slug]`, `/new-page dashboard/settings`

## 프로세스

1. `$ARGUMENTS`로 전달된 라우트 경로 확인 (없으면 사용자에게 질문)
2. `src/app/<route-path>`에 이미 `page.tsx`가 있는지 Glob으로 확인 — 있으면 덮어쓰지 않고 사용자에게 알림
3. 여러 라우트를 한 번에 요청받은 경우, 하나씩 나눠서 진행할지 제안
4. 생성할 파일 경로(1개)를 포함한 변경 계획을 먼저 설명하고 사용자 확인 후 진행 — `page.tsx`만 생성하고, `layout.tsx`/`loading.tsx`/`error.tsx` 등은 사용자가 명시적으로 요청한 경우에만 추가
5. 아래 템플릿을 기반으로 `src/app/<route-path>/page.tsx` 생성

## 파일 템플릿

**정적 라우트:**

```tsx
export default function Page() {
  return <div></div>;
}
```

**동적 세그먼트(`[slug]` 등)가 포함된 라우트**는 `PageProps` 전역 헬퍼 타입을 사용 (import 불필요):

```tsx
export default async function Page(props: PageProps<'/route-literal'>) {
  const params = await props.params;

  return <div></div>;
}
```

## 참고사항

- 이 프로젝트는 표준 Next.js와 다른 버전(AGENTS.md 참고)이므로, 코드 작성 전 `node_modules/next/dist/docs/01-app/`의 관련 문서를 우선 확인
- `params`/`searchParams`는 Promise이며, `PageProps`/`LayoutProps` 전역 헬퍼 타입은 `next dev`/`next build`/`next typegen` 실행 후 사용 가능
- `page.tsx`는 라우트를 외부에 노출하는 유일한 필수 파일이며, 페이지 컴포넌트는 기본적으로 Server Component
- 주석은 한글로, 변수명/함수명은 영어로 작성
- 이미 존재하는 라우트는 덮어쓰지 않고 반드시 사용자에게 확인 후 진행
