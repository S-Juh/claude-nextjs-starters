<!-- BEGIN:nextjs-agent-rules -->
# This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` before writing any code. Heed deprecation notices.
<!-- END:nextjs-agent-rules -->

# 프로젝트 개요

Next.js 16.2.10 (App Router) + React 19 + TypeScript(strict) 스타터.

## 기술 스택
- **스타일링**: Tailwind CSS v4, shadcn/ui (style: `base-nova`, baseColor: `neutral`)
- **UI 프리미티브**: `@base-ui/react`
- **아이콘**: `lucide-react`
- **클래스 유틸**: `clsx` + `tailwind-merge` → `cn` 헬퍼 (`src/lib/utils.ts`)
- **폰트**: `next/font/google` (Geist, Geist Mono)

## 구조
- `src/app` — App Router 라우트 (`page.tsx`, `layout.tsx` 등)
- `src/components/ui` — shadcn 컴포넌트
- `src/lib` — 유틸리티
- 경로 별칭: `@/*` → `./src/*` (shadcn `components`/`ui`/`lib`/`hooks` 별칭도 `@/*` 기준)

## 명령어
- `npm run dev` / `npm run build` / `npm run start`
- `npm run lint` — `eslint` 직접 실행 (`next lint`가 아님, flat config: `eslint.config.mjs`)
