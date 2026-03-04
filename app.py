import asyncio
import json
import uuid
from dataclasses import asdict
from datetime import datetime, timezone
from pathlib import Path

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from typing import Optional, List

from config import SETTINGS
from models.item_content import ItemContent
from models.item_record import ItemRecord
from models.item_version import ItemVersion
from models.publish_response import PublishResponse
from models.update_content_request import UpdateContentRequest
from services.llm import OllamaClient
from services.source_api.notion_client_impl import NotionClient
from services.publisher import Publisher
from services.source_api.source_client import SourceClient
from models.post import Post


DATA_DIR = Path("data/items")
PROMPTS_DIR = Path("prompts")


app = FastAPI(title="AI Media Agent")
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

source_client: SourceClient = NotionClient(SETTINGS.notion_token)
ollama = OllamaClient(SETTINGS.ollama_host, SETTINGS.ollama_model)
publisher = Publisher(
    SETTINGS.telegram_bot_token,
    SETTINGS.telegram_chat_id,
    SETTINGS.medium_token,
    SETTINGS.medium_user_id,
    SETTINGS.linkedin_access_token,
    SETTINGS.linkedin_author_urn,
)


@app.on_event("startup")
async def startup_event() -> None:
    
    DATA_DIR.mkdir(parents=True, exist_ok=True)
    asyncio.create_task(_poll_loop())


@app.get("/items", response_model=List[ItemRecord])
async def list_items(status: Optional[str] = None) -> List[ItemRecord]:
    records = [_load_item(path) for path in DATA_DIR.glob("*.json")]
    if status:
        records = [record for record in records if record.status == status]
    return records


@app.get("/items/{item_id}", response_model=ItemRecord)
async def get_item(item_id: str) -> ItemRecord:
    path = DATA_DIR / f"{item_id}.json"
    if not path.exists():
        raise HTTPException(status_code=404, detail="Item not found")
    return _load_item(path)


@app.get("/items/{item_id}/versions", response_model=List[ItemVersion])
async def get_versions(item_id: str) -> List[ItemVersion]:
    item = await get_item(item_id)
    return item.versions


@app.post("/items/{item_id}/generate", response_model=ItemRecord)
async def generate_item(item_id: str) -> ItemRecord:
    item = await get_item(item_id)
    content = await _generate_from_note(item.body)
    updated = _apply_generation(item, content)
    _save_item(updated)
    await _sync_notion_status(updated, "generated")
    return updated


@app.post("/items/{item_id}/approve", response_model=ItemRecord)
async def approve_item(item_id: str) -> ItemRecord:
    item = await get_item(item_id)
    updated = item.copy(update={"status": "Approved"})
    _save_item(updated)
    return updated


@app.put("/items/{item_id}/content", response_model=ItemRecord)
async def update_content(item_id: str, payload: UpdateContentRequest) -> ItemRecord:
    item = await get_item(item_id)
    updated = item.copy(update={"content": payload.content})
    updated = _append_version(updated, payload.content, source="manual")
    _save_item(updated)
    return updated


@app.post("/items/{item_id}/publish", response_model=PublishResponse)
async def publish_item(item_id: str) -> PublishResponse:
    item = await get_item(item_id)
    results = await publisher.publish_all(item.content.dict())
    publish_log = [asdict(result) for result in results]
    manual_needed = any(result.status == "manual" for result in results)
    status = "Needs Manual Publish" if manual_needed else "Published"
    updated = item.copy(update={"status": status, "publish_log": publish_log})
    _save_item(updated)
    if status == "Published":
        await _sync_notion_status(updated, "published")
    return PublishResponse(status=status, results=publish_log)


@app.post(
    "/items/{item_id}/versions/{version_id}/restore", response_model=ItemRecord
)
async def restore_version(item_id: str, version_id: str) -> ItemRecord:
    item = await get_item(item_id)
    version = next((v for v in item.versions if v.id == version_id), None)
    if version is None:
        raise HTTPException(status_code=404, detail="Version not found")
    updated = item.copy(update={"content": version.content})
    updated = _append_version(updated, version.content, source="restore")
    _save_item(updated)
    return updated


async def _poll_loop() -> None:
    while True:
        try:
            await _poll_once()
        except Exception:
            pass
        await asyncio.sleep(SETTINGS.poll_interval_seconds)


async def _poll_once() -> None:
    
    for source_config in SETTINGS.sources:
        pages = await source_client.fetch_ready_pages(source_config)
        for page in pages:
            item = _ensure_item(page)
            if item.status == "Draft":
                content = await _generate_from_note(page.body)
                item = _apply_generation(item, content)
                _save_item(item)
                await source_client.update_status(source_config, page.page_id, "generated")


def _ensure_item(post: Post) -> ItemRecord:
    path = DATA_DIR / f"{post.post_id}.json"
    if path.exists():
        return _load_item(path)
    record = ItemRecord(
        id=post.post_id,
        database_id=post.source_id,
        title=post.title,
        body=post.body,
        tags=post.tags,
        publish_date=post.publish_date,
        status="Draft",
        notion_status=post.status,
        notion_url=post.url,
        content=ItemContent(),
        versions=[],
        publish_log=[],
    )
    _save_item(record)
    return record


async def _generate_from_note(note: str) -> ItemContent:
    try:
        result = await ollama.generate(note, PROMPTS_DIR)
        return ItemContent(**result.content)
    except Exception:
        result = await ollama.generate(note, PROMPTS_DIR)
        return ItemContent(**result.content)


def _apply_generation(item: ItemRecord, content: ItemContent) -> ItemRecord:
    updated = item.copy(update={"status": "AI Generated", "content": content})
    return _append_version(updated, content, source="ai")


def _append_version(item: ItemRecord, content: ItemContent, source: str) -> ItemRecord:
    version = ItemVersion(
        id=str(uuid.uuid4()),
        created_at=_now_iso(),
        source=source,
        content=content,
    )
    versions = [*item.versions, version]
    return item.copy(update={"versions": versions})


def _save_item(item: ItemRecord) -> None:
    path = DATA_DIR / f"{item.id}.json"
    path.write_text(json.dumps(item.dict(), ensure_ascii=False, indent=2))


def _load_item(path: Path) -> ItemRecord:
    return ItemRecord.parse_obj(json.loads(path.read_text()))


def _now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


async def _sync_notion_status(item: ItemRecord, status_key: str) -> None:
    for source in SETTINGS.sources:
        if source.source_id == item.database_id:
            await source_client.update_status(source, item.id, status_key)
            return
