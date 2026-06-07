# Project Management Kanvan MVP - Development Plan

## Part 1: Planning Phase

**Goal**: Document all project parts with detailed substeps, test criteria, and success metrics. Get user approval before proceeding to implementation.

### Substeps

- [ ] Review existing frontend codebase and create frontend/AGENTS.md
- [ ] Create detailed breakdown of all 10 parts with substeps
- [ ] Define test criteria for each part
- [ ] Define success metrics for each part
- [ ] Get user review and approval before Phase 2

### Tests & Success Criteria

**Tests**:
- N/A - planning phase only

**Success Criteria**:
- frontend/AGENTS.md documents the existing React/Next.js codebase
- PLAN.md contains detailed substeps for all 10 parts with checklists
- Each part has clear test specifications
- Each part has measurable success criteria
- User has reviewed and approved the plan

---

## Part 2: Scaffolding (Docker + FastAPI + Hello World)

**Goal**: Set up Docker infrastructure, FastAPI backend, and start/stop scripts. Verify basic connectivity with a simple "hello world" example and confirm server can be built and run locally.

**Status**: ✅ COMPLETED

### Substeps

- [x] Create backend/ directory structure with FastAPI project
- [x] Create `backend/main.py` with basic FastAPI app
- [x] Create `backend/requirements.txt` with FastAPI dependencies
- [x] Create `Dockerfile` at project root
- [x] Create `docker-compose.yml` at project root
- [x] Create `scripts/start.sh` (Linux/Mac) with execution permissions
- [x] Create `scripts/start.bat` (Windows) batch file
- [x] Create `scripts/stop.sh` (Linux/Mac) with execution permissions
- [x] Create `scripts/stop.bat` (Windows) batch file
- [x] Test Docker build and run locally
- [x] Verify static HTML hello world page at `http://localhost:8000/`
- [x] Verify API endpoint at `http://localhost:8000/api/test` returns JSON
- [x] Document setup in README in backend/

### Tests & Success Criteria

**Tests**:
- Docker image builds successfully: `docker build -t pm-app .`
- Container runs without errors: `docker run pm-app`
- Static HTML page loads at `/`
- API endpoint `/api/test` returns valid JSON response
- Start scripts execute without errors
- Stop scripts gracefully shut down container

**Success Criteria**:
- Backend FastAPI server runs in Docker container
- Static "hello world" HTML served at `http://localhost:8000/`
- API endpoint `/api/test` returns `{"status": "ok", "message": "Hello World"}`
- Both start and stop scripts work on target OS (Windows)
- docker-compose.yml runs both frontend and backend services
- All services start and stop cleanly with no hanging processes

---

## Part 3: Serve Frontend Statically

**Goal**: Integrate the built Next.js frontend into the FastAPI backend so the Kanban board demo is served at `/`.

**Status**: ✅ COMPLETED

### Substeps

- [x] Update frontend `next.config.ts` for static export
- [x] Update `scripts/` to build frontend before Docker build
- [x] Modify `Dockerfile` to build frontend as build stage
- [x] Copy built frontend assets into FastAPI static directory
- [x] Update `backend/main.py` to serve frontend from `/`
- [x] Ensure frontend routing works (single-page app fallback)
- [x] Test all frontend interactions (drag-drop, rename, add/delete cards)
- [x] Add integration tests for frontend served from backend

### Implementation Notes

- **Path Resolution**: Implemented multi-strategy frontend asset detection in `backend/main.py` to support both local development and Docker deployment
- **Docker Build**: Multi-stage build successfully compiles Next.js frontend and copies assets to `/app/frontend/out/`
- **Static File Serving**: FastAPI serves all static files with correct MIME types and implements SPA catch-all routing
- **Verification**: All frontend interactions work correctly when served through FastAPI backend

**Status**: ✅ COMPLETED

### Substeps

- [x] Update frontend `next.config.ts` for static export
- [x] Update `scripts/` to build frontend before Docker build
- [x] Modify `Dockerfile` to build frontend as build stage
- [x] Copy built frontend assets into FastAPI static directory
- [x] Update `backend/main.py` to serve frontend from `/`
- [x] Ensure frontend routing works (single-page app fallback)
- [x] Test all frontend interactions (drag-drop, rename, add/delete cards)
- [x] Add integration tests for frontend served from backend

### Tests & Success Criteria

**Tests**:
- Run `npm run build` in frontend/ - completes without errors
- Docker build includes built frontend
- All Vitest unit tests pass: `npm run test:unit`
- All Playwright e2e tests pass: `npm run test:e2e`
- Frontend assets served with correct MIME types
- Single-page app routing works (refresh on any route returns index)

**Success Criteria**:
- Kanban board demo loads at `http://localhost:8000/`
- All cards, columns visible with correct data
- Drag-and-drop interactions work
- Column rename functionality works
- Add card functionality works
- Delete card functionality works
- CSS styling applied correctly (color scheme visible)
- No console errors or warnings
- Page responsive on desktop and tablet

---

## Part 4: User Authentication

**Goal**: Add login/logout flow with hardcoded dummy credentials (user/password). Redirect unauthenticated users to login page.

**Status**: 🔄 READY TO IMPLEMENT - Waiting for approval to proceed

### Substeps

- [ ] Create login page component (`LoginPage.tsx`)
- [ ] Create auth context or state management for user session
- [ ] Create login form with username/password fields
- [ ] Implement hardcoded validation (username="user", password="password")
- [ ] Create logout button on Kanban board
- [ ] Implement session persistence (localStorage or cookies)
- [ ] Redirect logic: unauthenticated → `/login`, authenticated → `/`
- [ ] Update backend `/api/` to require auth token/header
- [ ] Add auth middleware to backend routes
- [ ] Add comprehensive tests for auth flow

### Tests & Success Criteria

**Tests**:
- Login form validation (empty fields, invalid credentials rejected)
- Valid login succeeds and redirects to `/`
- Logout clears session and redirects to `/login`
- Accessing `/` without auth redirects to `/login`
- Accessing `/login` when authenticated redirects to `/`
- Session persists across page refresh (localStorage/session)
- Backend returns 401 for unauthenticated API requests
- User info available in KanbanBoard (name, logout button)

**Success Criteria**:
- Login page at `/login` styled per color scheme
- Credentials `user`/`password` authenticate successfully
- Kanban board only accessible after login
- Logout button visible on board, clears session
- Login state persists across page refresh
- Backend validates auth on all protected routes
- Graceful error messages for login failures
- No sensitive data in localStorage/cookies (use secure session tokens)

---

## Part 5: Database Schema Design

**Goal**: Design SQLite schema using SQLAlchemy/SQLModel to support multi-user project management with boards, columns, and cards.

### Substeps

- [ ] Design User table (id, username, password_hash, created_at)
- [ ] Design Board table (id, user_id, name, created_at, updated_at)
- [ ] Design Column table (id, board_id, title, position, created_at)
- [ ] Design Card table (id, column_id, title, details, position, created_at, updated_at)
- [ ] Define relationships and foreign keys
- [ ] Create schema document (schema.json or schema.md)
- [ ] Create SQLAlchemy models in `backend/models.py`
- [ ] Create database initialization script
- [ ] Document in `docs/DATABASE.md`
- [ ] Get user approval

### Tests & Success Criteria

**Tests**:
- Database initializes without errors
- All tables created with correct columns
- Foreign key constraints enforced
- Unique constraints enforced (username)
- Migrations run cleanly

**Success Criteria**:
- Schema supports multiple users (via user_id)
- Schema supports multiple boards per user (MVP: 1 board)
- Each board has columns and columns have cards
- Cascading delete removes cards when column deleted
- Timestamps track creation/modification
- Database file created automatically at `backend/data/kanban.db`
- Schema documented in JSON format
- User has reviewed and approved schema

---

## Part 6: Backend API Routes

**Goal**: Implement FastAPI routes for CRUD operations on boards, columns, and cards. Include comprehensive error handling and validation.

### Substeps

- [ ] Create `backend/database.py` for SQLite connection/session
- [ ] Create `backend/models.py` with SQLAlchemy/SQLModel definitions
- [ ] Create `backend/schemas.py` with Pydantic request/response models
- [ ] Implement `GET /api/board` - fetch board with columns and cards for user
- [ ] Implement `POST /api/columns` - create new column
- [ ] Implement `PATCH /api/columns/{id}` - rename column
- [ ] Implement `POST /api/cards` - create new card in column
- [ ] Implement `PATCH /api/cards/{id}` - update card (title, details, position)
- [ ] Implement `DELETE /api/cards/{id}` - delete card
- [ ] Implement card move logic (update position/column)
- [ ] Add request validation and error handling
- [ ] Add unit tests for each route (pytest)
- [ ] Test database creation on first run
- [ ] Test cascading deletes

### Tests & Success Criteria

**Tests**:
- All routes return correct status codes (200, 201, 400, 404, 500)
- GET /api/board returns board structure with all cards and columns
- POST /api/columns creates new column and returns it
- PATCH /api/columns/{id} updates column title
- POST /api/cards creates card and associates with column
- PATCH /api/cards/{id} updates card details and position
- DELETE /api/cards/{id} removes card
- Card move updates column_id and position correctly
- Invalid IDs return 404
- Missing required fields return 400
- Database file created if missing
- Pytest coverage > 80%

**Success Criteria**:
- All CRUD operations functional
- Database persists across server restarts
- Card positions maintain order within columns
- Moving card between columns updates correctly
- Error messages are descriptive
- All routes require auth header
- Backend validates all inputs
- No SQL injection vulnerabilities
- Tests demonstrate all critical paths

---

## Part 7: Frontend-Backend Integration

**Goal**: Replace mock data with real API calls. Make the Kanban board a properly persistent application with real-time updates.

### Substeps

- [ ] Create `frontend/src/lib/api.ts` with fetch wrapper
- [ ] Create API calls for each endpoint (GET board, POST card, etc.)
- [ ] Update `KanbanBoard.tsx` to fetch initial data from `/api/board`
- [ ] Update `handleDragEnd` to call `/api/cards` move endpoint
- [ ] Update `handleAddCard` to call `/api/cards` create endpoint
- [ ] Update `handleDeleteCard` to call `/api/cards/{id}` delete endpoint
- [ ] Update `handleRenameColumn` to call `/api/columns/{id}` update endpoint
- [ ] Add loading states (spinners, disable interactions during API calls)
- [ ] Add error handling (toast messages, retry logic)
- [ ] Update authentication (store token, send in headers)
- [ ] Add integration tests (mock fetch or test backend)
- [ ] Test with real backend running

### Tests & Success Criteria

**Tests**:
- Vitest unit tests for API wrapper functions
- Integration tests for board load → display
- Drag-drop creates real API call
- Add card creates real API call
- Delete card creates real API call
- Column rename creates real API call
- Loading states appear during API calls
- Error states handled gracefully
- Session/token management works
- E2E tests with real backend

**Success Criteria**:
- Kanban board loads data from backend
- All card operations persist to database
- Drag-drop updates reflected in database
- Page refresh shows persisted data
- No mock data used (except tests)
- Error messages displayed for failed operations
- Loading indicators shown during API calls
- Token sent in Authorization header
- All operations work with real backend

---

## Part 8: AI Connectivity Test

**Goal**: Verify OpenRouter API integration with a simple test (2+2=?). Confirm API key, model, and basic connectivity.

### Substeps

- [ ] Create `backend/ai.py` with OpenRouter client
- [ ] Load `OPENROUTER_API_KEY` from `.env`
- [ ] Implement function to call OpenRouter with `google/gemma-4-26b-a4b-it:free`
- [ ] Create test endpoint `/api/ai-test` for "What is 2+2?"
- [ ] Test endpoint manually and verify response
- [ ] Add unit test with mock response
- [ ] Document API integration in `docs/AI.md`
- [ ] Handle API errors and timeouts gracefully

### Tests & Success Criteria

**Tests**:
- `/api/ai-test` endpoint returns 200
- Response contains AI's answer to "What is 2+2?"
- Response correctly formatted (JSON)
- API key loaded from environment
- Timeout handling tested
- API errors handled without crashing
- Mock tests pass without hitting real API

**Success Criteria**:
- OpenRouter API call succeeds
- AI correctly answers "2+2=4"
- Response format valid JSON
- API key properly configured
- No errors in logs
- Timeout protection in place (no hanging requests)
- Test documented with expected format

---

## Part 9: AI Chat with Kanban Context

**Goal**: Extend AI integration to include board context and structured outputs. AI understands the board state and can propose Kanban updates via structured JSON.

### Substeps

- [ ] Create AI prompt template with board JSON context
- [ ] Implement Pydantic model for structured AI response
  - `response_text`: AI's reply to user
  - `kanban_updates`: Optional array of operations (create_card, move_card, etc.)
- [ ] Implement function to serialize board to JSON
- [ ] Modify `/api/chat` endpoint to accept messages and board state
- [ ] Call AI with full board context + user message
- [ ] Parse structured response from AI
- [ ] Validate proposed Kanban updates
- [ ] Apply updates to board and return updated board
- [ ] Add conversation history support (track messages)
- [ ] Add comprehensive tests with mock AI responses

### Tests & Success Criteria

**Tests**:
- AI receives full board JSON context
- Structured response parsing works
- Create card command recognized and executed
- Move card command recognized and executed
- Delete card command recognized and executed
- Rename column command recognized and executed
- Invalid commands rejected gracefully
- Conversation history maintained across calls
- Board state consistent after updates
- Duplicate detection prevents duplicate cards
- Mock tests verify response format

**Success Criteria**:
- AI has context of all cards and columns
- Structured output contains response_text and kanban_updates
- AI can create new cards with natural language
- AI can move cards between columns
- AI can rename columns
- AI prevents duplicates (e.g., doesn't create two identical cards)
- Conversation history maintained (AI remembers context)
- Board state updated based on AI decisions
- All operations validated before applying
- Error handling for invalid AI responses

---

## Part 10: AI Chat Sidebar UI

**Goal**: Build beautiful chat sidebar that integrates with AI backend. Real-time board updates based on AI decisions.

### Substeps

- [ ] Create `ChatSidebar.tsx` component
- [ ] Design chat message display (user/AI messages)
- [ ] Create chat input form with send button
- [ ] Implement message history display (scrollable, newest at bottom)
- [ ] Add typing indicator (AI is thinking)
- [ ] Add loading state during API call
- [ ] Implement real-time board update when AI modifies Kanban
- [ ] Add visual feedback for board changes (highlight updated cards)
- [ ] Create conversation reset button
- [ ] Add error handling and error messages
- [ ] Add responsive design (sidebar adjusts on mobile)
- [ ] Add accessibility features (keyboard navigation, ARIA labels)
- [ ] Add comprehensive tests (unit + e2e)

### Tests & Success Criteria

**Tests**:
- Chat messages display correctly (user/AI differentiated)
- Message input and send works
- API call triggered on send
- Loading state shown while waiting for response
- AI response displayed in chat
- Board updates when AI modifies Kanban
- Card additions visible immediately
- Card moves reflected in UI
- Column renames updated in sidebar
- Typing indicator shows during AI response
- Error messages displayed for API failures
- Conversation history persists during session
- Reset button clears chat history
- Keyboard shortcuts work (Enter to send)
- E2E tests for full chat flow

**Success Criteria**:
- Sidebar visible on right side of Kanban board
- Chat styled per color scheme (accent yellow, blue, purple)
- Messages display in chronological order
- Natural language commands work:
  - "Create task X in [column]"
  - "Move [card] to [column]"
  - "Rename [column] to [new name]"
- AI response visible within 2 seconds (typical)
- Board updates synchronously with AI response
- No UI lag during updates
- Mobile responsive (sidebar collapses/slides)
- Full keyboard accessible
- Conversation context maintained across operations
- Graceful error recovery