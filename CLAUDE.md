# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Project Management MVP: a Kanban board web app with drag-and-drop cards, column renaming, and an AI chat sidebar. Runs in a single Docker container. MVP has hardcoded auth (`user`/`password`), SQLite database, and one board per user.

## Commands

All frontend commands run from the `frontend/` directory.

```bash
# Frontend dev server (http://localhost:3000)
npm run dev

# Build static export (required before Docker build)
npm run build

# Lint
npm run lint

# Unit tests (Vitest)
npm run test:unit
npm run test:unit:watch   # watch mode

# E2E tests (Playwright, requires dev server running)
npm run test:e2e

# All tests
npm run test:all
```

Docker (full stack at http://localhost:8000):

```bat
scripts\start.bat   # Windows: build Docker image and start container
scripts\stop.bat    # Windows: stop container
scripts\build.bat   # Windows: build image only
```

```bash
./scripts/start.sh  # Linux/Mac
./scripts/stop.sh
```

Backend standalone (from `backend/`):

```bash
python -m uvicorn main:app --reload
```

## Architecture

Monorepo with two parts:

**Frontend** (`frontend/`) — Next.js 16 / React 19 / TypeScript / Tailwind CSS 4, configured for static export (`output: "export"`). State lives in `KanbanBoard.tsx`. Logic and types are in `src/lib/kanban.ts` (`Card`, `Column`, `BoardData`, `moveCard`, `createId`). Components: `KanbanBoard` → `KanbanColumn` → `KanbanCard` / `NewCardForm`.

**Backend** (`backend/`) — FastAPI (Python 3.12) serving the built Next.js static files from `/` with SPA catch-all routing. Only one API route exists now: `GET /api/test`. Future routes will live under `/api/`. Database: SQLite auto-created at `backend/data/kanban.db` (not yet implemented).

**Deployment**: Multi-stage Dockerfile builds the Next.js app, copies `frontend/out/` into the Python image, and starts uvicorn on port 8000. docker-compose exposes this as the single `pm-app` service.

**AI Integration**: OpenRouter API, model `google/gemma-4-26b-a4b-it:free`. Key stored in `.env` as `OPENROUTER_API_KEY`. AI backend code will live in `backend/ai.py` (not yet implemented).

## Development Status

- Parts 1-3 complete: planning, Docker scaffolding, frontend served statically from FastAPI.
- Part 4+ pending: auth, database schema, API routes, frontend-backend integration, AI connectivity, AI chat sidebar.

Consult `docs/PLAN.md` before starting any new part.

## Color Scheme

CSS variables defined in `frontend/src/app/globals.css`:

| Variable | Hex | Use |
|---|---|---|
| `--accent-yellow` | `#ecad0a` | Highlights, borders |
| `--blue-primary` | `#209dd7` | Links, key sections |
| `--purple-secondary` | `#753991` | Submit buttons, important actions |
| `--navy-dark` | `#032147` | Main headings |
| `--gray-text` | `#888888` | Labels, supporting text |

## Coding Standards

- NEVER over-engineer. ALWAYS simplify. No unnecessary defensive programming. No extra features.
- No emojis anywhere.
- When hitting issues: identify root cause with evidence before fixing. Do not guess.
- Use latest idiomatic versions of all libraries.
- Keep documentation minimal and concise.
