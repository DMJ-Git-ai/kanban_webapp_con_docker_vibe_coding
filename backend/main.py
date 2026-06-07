"""
Project Management FastAPI Backend
Serves the Kanban board API and static frontend assets
"""

from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse, JSONResponse
import os
from pathlib import Path
import logging

# Set up logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = FastAPI(title="Project Management API")


@app.get("/api/test", tags=["Health"])
def test():
    """Test endpoint to verify API connectivity"""
    return {"status": "ok", "message": "Hello World"}


# Determine the path to the frontend built assets
# Try multiple strategies to find the frontend assets
def get_frontend_path():
    """Find the frontend assets directory"""
    # Strategy 1: Relative to __file__
    attempt1 = Path(__file__).parent.parent / "frontend" / "out"
    if attempt1.exists() and (attempt1 / "index.html").exists():
        logger.info(f"✓ Frontend found via __file__ path: {attempt1}")
        return attempt1
    
    # Strategy 2: Absolute path /app/frontend/out (Docker)
    attempt2 = Path("/app/frontend/out")
    if attempt2.exists() and (attempt2 / "index.html").exists():
        logger.info(f"✓ Frontend found via Docker path: {attempt2}")
        return attempt2
    
    # Strategy 3: Current working directory
    attempt3 = Path.cwd() / "frontend" / "out"
    if attempt3.exists() and (attempt3 / "index.html").exists():
        logger.info(f"✓ Frontend found via cwd path: {attempt3}")
        return attempt3
    
    logger.warning(f"✗ Frontend not found. Checked:")
    logger.warning(f"  - {attempt1} (exists: {attempt1.exists()})")
    logger.warning(f"  - {attempt2} (exists: {attempt2.exists()})")
    logger.warning(f"  - {attempt3} (exists: {attempt3.exists()})")
    return None

frontend_out_path = get_frontend_path()

# Mount static files from the built Next.js frontend
# This handles /css, /js, /images, etc.
if frontend_out_path:
    app.mount(
        "/static",
        StaticFiles(directory=str(frontend_out_path)),
        name="static"
    )


@app.get("/")
async def serve_frontend_root():
    """Serve index.html from the built frontend (SPA fallback)"""
    if not frontend_out_path:
        return JSONResponse(
            {
                "message": "Frontend not yet built",
                "instruction": "Build frontend with: npm run build in frontend/ directory"
            },
            status_code=500
        )
    
    index_path = frontend_out_path / "index.html"
    if index_path.exists():
        return FileResponse(str(index_path), media_type="text/html")
    
    return JSONResponse(
        {
            "message": "Frontend index.html not found",
            "path_checked": str(index_path)
        },
        status_code=500
    )


@app.get("/{full_path:path}")
async def serve_frontend_spa(full_path: str):
    """
    Catch-all SPA route handler
    Serves the requested file if it exists (e.g., /_next/static/...)
    Otherwise falls back to index.html for client-side routing
    """
    # Don't intercept API routes
    if full_path.startswith("api/"):
        return JSONResponse(
            {"error": "Not Found"},
            status_code=404
        )
    
    if not frontend_out_path:
        return JSONResponse(
            {"message": "Frontend assets not available"},
            status_code=500
        )
    
    # Check if the requested path is a file that exists
    requested_file = frontend_out_path / full_path
    if requested_file.exists() and requested_file.is_file():
        # Determine media type based on file extension
        suffix = requested_file.suffix.lower()
        media_types = {
            ".html": "text/html",
            ".css": "text/css",
            ".js": "application/javascript",
            ".json": "application/json",
            ".png": "image/png",
            ".jpg": "image/jpeg",
            ".gif": "image/gif",
            ".svg": "image/svg+xml",
            ".ico": "image/x-icon",
            ".woff": "font/woff",
            ".woff2": "font/woff2",
            ".ttf": "font/ttf",
        }
        media_type = media_types.get(suffix, "application/octet-stream")
        return FileResponse(str(requested_file), media_type=media_type)
    
    # Fall back to index.html for SPA client-side routing
    index_path = frontend_out_path / "index.html"
    if index_path.exists():
        return FileResponse(str(index_path), media_type="text/html")
    
    return JSONResponse(
        {"error": "Not Found"},
        status_code=404
    )


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
