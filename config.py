import os
from dataclasses import dataclass
from typing import Any, Optional, List

from dotenv import load_dotenv

from models.source_config import SourceConfig
from pathlib import Path


load_dotenv()


def _env(key: str, default: Optional[str] = None) -> Optional[str]:
    return os.getenv(key, default)


@dataclass(frozen=True)
class NotionDatabaseConfig:
    database_id: str
    fields: dict
    status_values: dict

    def to_domain(self) -> SourceConfig:
        return SourceConfig(
            source_id=self.database_id,
            title_field=self.fields.get("title", "Title"),
            body_field=self.fields.get("body", "Body"),
            status_field=self.fields.get("status", "Status"),
            tags_field=self.fields.get("tags", "Tags"),
            publish_date_field=self.fields.get("publish_date", "PublishDate"),
            attachments_field=self.fields.get("attachments", "Attachments"),
            status_ready=self.status_values.get("ready", "Ready"),
            status_generated=self.status_values.get("generated", "Generated"),
            status_published=self.status_values.get("published", "Published"),
        )


@dataclass(frozen=True)
class Settings:
    notion_token: str
    ollama_host: str
    ollama_model: str
    poll_interval_seconds: int
    enable_review: bool
    sources: List[SourceConfig]

    telegram_bot_token: Optional[str]
    telegram_chat_id: Optional[str]
    medium_token: Optional[str]
    medium_user_id: Optional[str]
    linkedin_access_token: Optional[str]
    linkedin_author_urn: Optional[str]


DEFAULT_NOTION_DATABASES: List[dict] = [
    {
        "database_id": "",
        "fields": {
            "title": "Title",
            "body": "Body",
            "status": "Status",
            "tags": "Tags",
            "publish_date": "PublishDate",
        },
        "status_values": {
            "ready": "Ready",
            "generated": "Generated",
            "published": "Published",
        },
    },
]


def _parse_databases() -> List[NotionDatabaseConfig]:
     
    path = os.getenv("NOTION_DATABASES_PATH")
    if path:
        import json

        raw_list = json.loads(Path(path).read_text(encoding="utf-8"))
    else:
        raw_list = DEFAULT_NOTION_DATABASES

    parsed: List[NotionDatabaseConfig] = []
    for entry in raw_list:
        parsed.append(
            NotionDatabaseConfig(
                database_id=entry.get("database_id", ""),
                fields=entry.get("fields", {}),
                status_values=entry.get("status_values", {}),
            )
        )
    return parsed


SETTINGS = Settings(
    notion_token=_env("NOTION_TOKEN", "") or "",
    ollama_host=_env("OLLAMA_HOST", "http://localhost:11434") or "http://localhost:11434",
    ollama_model=_env("OLLAMA_MODEL", "deepseek-v3.2") or "deepseek-v3.2",
    poll_interval_seconds=int(_env("POLL_INTERVAL_SECONDS", "86400") or "86400"),
    enable_review=(_env("ENABLE_REVIEW", "false") or "false").lower() == "true",
    sources=[db.to_domain() for db in _parse_databases()],
    telegram_bot_token=_env("TELEGRAM_BOT_TOKEN") or "",
    telegram_chat_id=_env("TELEGRAM_CHAT_ID") or "",
    medium_token=_env("MEDIUM_TOKEN") or "",
    medium_user_id=_env("MEDIUM_USER_ID") or "",
    linkedin_access_token=_env("LINKEDIN_ACCESS_TOKEN") or "",
    linkedin_author_urn=_env("LINKEDIN_AUTHOR_URN") or "",
)
