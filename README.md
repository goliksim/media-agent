# AI Media Agent

AI agent for semi‑automated creation and publishing of content across multiple platforms from Notion notes.

## MVP Features
- Reads Ready items from **multiple** Notion databases.
- Generates content via **Ollama** in a strict JSON format.
- Stores versions in local JSON files.
- Web admin panel (Flutter) with Generate / Approve / Publish.
- Auto‑publish: Telegram + Medium + LinkedIn.
- Manual fallback: Threads + Habr.

## Stack
- Backend: Python 3.11+, FastAPI, Pydantic, HTTPX, Ollama API, Notion API.
- Frontend: Flutter Web, Riverpod, Dio, Google Fonts, Material 3.

## Backend Components
- Data source (e.g. Notion): fetch topics and update statuses.
- LLM layer: generation + JSON parsing.
- Storage: local JSON versions + history.
- Publishing: auto + manual fallback.
- API: endpoints for the admin panel.

## Backend Run

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app:app --reload
```

## .env Configuration

Copy `.env.example` to `.env` and fill it:

```env
NOTION_TOKEN=...
OLLAMA_HOST=http://localhost:11434
OLLAMA_MODEL=deepseek-v3.2
POLL_INTERVAL_SECONDS=60
ENABLE_REVIEW=false

NOTION_DATABASES_PATH=notion_databases.json

TELEGRAM_BOT_TOKEN=
TELEGRAM_CHAT_ID=
MEDIUM_TOKEN=
MEDIUM_USER_ID=
LINKEDIN_ACCESS_TOKEN=
LINKEDIN_AUTHOR_URN=
```

## Notion Databases File

Databases config lives in `notion_databases.json`:

```json
[
  {
    "database_id": "YOUR_DB_ID",
    "fields": {
      "title": "Title",
      "body": "Body",
      "status": "Status",
      "tags": "Tags",
      "publish_date": "PublishDate",
      "attachments": "Attachments"
    },
    "status_values": {
      "ready": "Ready",
      "generated": "Generated",
      "published": "Published"
    }
  }
]
```

## API Endpoints
- `GET /items`
- `GET /items/{id}`
- `POST /items/{id}/generate`
- `POST /items/{id}/approve`
- `POST /items/{id}/publish`
- `PUT /items/{id}/content`
- `GET /items/{id}/versions`
- `POST /items/{id}/versions/{version_id}/restore`

## Status Flow
- Notion: `Ready → Generated → Published`
- Local: `Draft → AI Generated → Approved → Published` + `Needs Manual Publish`

## Notes
- Threads/Habr are manual fallback.
- Ollama must return strict JSON with keys:
  `threads`, `linkedin`, `telegram`, `habr`, `medium`.
