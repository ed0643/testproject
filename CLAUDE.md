@AGENTS.md

# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Full-stack web application built with Next.js (App Router) and TypeScript.

## Commands

```bash
npm run dev       # start dev server (http://localhost:3000)
npm run build     # production build
npm run start     # start production server
npm run lint      # ESLint
npm run test      # run tests (Jest / Vitest once configured)
```

## Code style

- Use TypeScript strictly — avoid `any`; prefer `unknown` when the type is truly unknown
- Prefer `type` over `interface` for object shapes
- Use App Router conventions: server components by default; add `"use client"` only when needed (event handlers, hooks, browser APIs)
- Co-locate route handlers, loading, error, and layout files within the relevant `app/` segment

## Next.js conventions

- Data fetching: use `async` server components and `fetch` with Next.js caching options (`cache`, `next.revalidate`) rather than `useEffect`-based fetching
- API routes live under `app/api/` as Route Handlers (`route.ts`)
- Environment variables: public vars must be prefixed `NEXT_PUBLIC_`; server-only vars go in `.env.local` (never committed)

## Testing

- Test files alongside source: `*.test.ts` / `*.test.tsx`
- Run a single test file: `npx jest path/to/file.test.ts`

## Repo etiquette

- Branch names: `feature/<short-description>` or `fix/<short-description>`
- Never commit `.env.local` or other secret files
