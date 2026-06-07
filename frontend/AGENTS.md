# Frontend Codebase Documentation

## Overview

A Next.js 16 React 19 Kanban board application with drag-and-drop functionality. Currently uses mock data and local state management. Built with TypeScript and styled with Tailwind CSS v4.

## Tech Stack

- **Framework**: Next.js 16.1.6
- **Runtime**: React 19.2.3
- **Drag & Drop**: @dnd-kit/core, @dnd-kit/sortable
- **Styling**: Tailwind CSS 4
- **Testing**: Vitest (unit), Playwright (e2e)
- **Language**: TypeScript 5

## Directory Structure

### `/src/app`
- `layout.tsx` - Root app layout wrapper
- `page.tsx` - Home page, renders KanbanBoard component
- `globals.css` - Global CSS variables and styling

### `/src/components`
- `KanbanBoard.tsx` - Main board container, manages drag-drop state and board data
- `KanbanColumn.tsx` - Column section with rename and card management
- `KanbanCard.tsx` - Individual card component with edit/delete capabilities
- `KanbanCardPreview.tsx` - Drag overlay preview of card being dragged
- `NewCardForm.tsx` - Form to add new cards to a column

### `/src/lib`
- `kanban.ts` - Core data structures and logic:
  - `Card` type: id, title, details
  - `Column` type: id, title, cardIds (array of IDs)
  - `BoardData` type: columns[], cards (map of id → Card)
  - `initialData`: Hardcoded sample Kanban board with 5 columns and 8 cards
  - `moveCard()`: Handles card movement between/within columns
  - `createId()`: Generates unique IDs
  - Helper functions: `isColumnId()`, `findColumnId()`

### `/tests`
- `kanban.spec.ts` - Playwright e2e tests for drag-drop interactions

### `/src/test`
- `setup.ts` - Vitest configuration
- `vitest.d.ts` - Vitest type definitions

## Key Features (Current)

1. **Drag & Drop**: Cards can be dragged within same column or across columns
2. **Column Rename**: Click on column title to edit the name
3. **Add Card**: Form at bottom of each column to add new cards
4. **Delete Card**: Each card has a delete button
5. **Responsive**: Flexbox layout with fixed-height columns

## Current Data Flow

```
KanbanBoard (state)
  ├── board: BoardData
  ├── handleDragEnd() → setBoard()
  ├── handleRenameColumn()
  ├── handleAddCard()
  └── handleDeleteCard()
       ↓
  KanbanColumn (for each column)
       ├── KanbanCard (for each card)
       └── NewCardForm
```

## Color Scheme Integration

The app uses CSS variables in `globals.css`:
- `--accent-yellow`: #ecad0a (highlights, borders)
- `--blue-primary`: #209dd7 (links)
- `--purple-secondary`: #753991 (buttons)
- `--navy-dark`: #032147 (headings)
- `--gray-text`: #888888 (labels, supporting text)

## Mock Data

Sample board has 5 fixed columns (Backlog, Discovery, In Progress, Review, Done) with 8 sample cards. All data is hardcoded in `initialData` in `kanban.ts`.

## Testing

- **Unit Tests**: Kanban logic tested with Vitest (cards moving, column finding, etc.)
- **E2E Tests**: Playwright tests for drag-drop interactions
- **Coverage**: Run `npm run test:all` to execute all tests

## Next Steps for Integration

1. Replace mock `initialData` with API calls to FastAPI backend
2. Add user authentication layer (login/logout)
3. Connect state management to backend for persistence
4. Add AI chat sidebar with context-aware operations
5. Implement real-time sync with server updates
