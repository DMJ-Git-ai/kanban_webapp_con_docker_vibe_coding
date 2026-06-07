# Project Management Backend

FastAPI backend for the Project Management MVP. Serves both the API and the static Next.js frontend.

## Overview

- **Framework**: FastAPI (async Python web framework)
- **Package Manager**: uv (fast Python package manager)
- **Database**: SQLite (auto-created)
- **Python Version**: 3.12+

## Getting Started

### Local Development (without Docker)

1. Install Python 3.12+
2. Install uv: `pip install uv`
3. Install dependencies:
   ```bash
   uv pip install -r requirements.txt
   ```
4. Run the server:
   ```bash
   python -m uvicorn backend.main:app --reload
   ```
5. Server runs at http://localhost:8000

### Docker

See root-level `docker-compose.yml` for Docker setup.

**Start with Docker** (from project root):
```bash
# Windows
scripts\start.bat

# Linux/Mac
./scripts/start.sh
```

**Stop Docker**:
```bash
# Windows
scripts\stop.bat

# Linux/Mac
./scripts/stop.sh
```

## API Endpoints

### Health Check
- `GET /api/test` - Simple test endpoint

**Response**:
```json
{"status": "ok", "message": "Hello World"}
```

### Frontend
- `GET /` - Serves the Kanban board frontend
- `GET /docs` - Swagger API documentation
- `GET /redoc` - ReDoc API documentation

## Project Structure

```
backend/
├── main.py              # FastAPI app and basic routes
├── requirements.txt     # Python dependencies
├── models.py           # (future) SQLAlchemy models
├── schemas.py          # (future) Pydantic request/response models
├── database.py         # (future) Database connection
├── routes/             # (future) API route handlers
│   ├── board.py       # (future) Board endpoints
│   ├── cards.py       # (future) Card endpoints
│   └── ai.py          # (future) AI chat endpoints
└── data/              # (future) SQLite database location
    └── kanban.db
```

## Development

### Running with auto-reload
```bash
python -m uvicorn backend.main:app --reload
```

### Running tests (future)
```bash
pytest tests/
```

### Environment Variables

Create `.env` at project root:
```
OPENROUTER_API_KEY=your_api_key_here
```

## Next Steps

- Part 3: Integrate static frontend build
- Part 4: Add user authentication
- Part 5: Database schema design
- Part 6: API routes for Kanban board
- Part 7: Frontend-Backend integration
- Part 8+: AI integration

## Troubleshooting

### Docker build fails
- Ensure Docker Desktop is installed and running
- Check that `frontend/package.json` exists and has build script
- Clear Docker cache: `docker system prune -a`

### Port 8000 already in use
- Kill process: `lsof -ti:8000 | xargs kill -9` (Linux/Mac)
- Or use different port: Change in `docker-compose.yml`

### API not responding
- Check container logs: `docker-compose logs -f`
- Verify port mapping: `docker ps`
