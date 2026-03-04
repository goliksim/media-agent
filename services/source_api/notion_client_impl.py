import asyncio
import os
import tempfile
import httpx
from typing import Any, Optional, List

from models.attachment import Attachment
from models.post import Post
from models.source_config import SourceConfig
from services.source_api.source_client import SourceClient
from notion2md.exporter.block import StringExporter


NOTION_API = "https://api.notion.com/v1"
NOTION_VERSION = "2025-09-03"


class NotionClient(SourceClient):
    def __init__(self, token: str) -> None:
        self._token = token

    def _headers(self) -> dict:
        return {
            "Authorization": f"Bearer {self._token}",
            "Notion-Version": NOTION_VERSION,
            "Content-Type": "application/json",
        }

    async def fetch_ready_pages(self, source: SourceConfig) -> List[Post]:
        if not source.source_id:
            return []

        status_name = source.status_field
        ready_value = source.status_ready
        payload = {
            "filter": {
                "property": status_name,
                "status": {"equals": ready_value},
            }
        }
         
        async with httpx.AsyncClient(timeout=30) as client:
            resp = await client.post(
                f"{NOTION_API}/data_sources/{source.source_id}/query",
                headers=self._headers(),
                json=payload,
            )

            
            resp.raise_for_status()
            data = resp.json()
            

        pages: List[Post] = []
        for result in data.get("results", []):
            pages.append(await self._parse_page(result, source))
        return pages

    async def update_status(
        self, source: SourceConfig, page_id: str, status_key: str
    ) -> None:
        status_name = source.status_field
        status_value = _resolve_status(source, status_key)
        payload = {
            "properties": {
                status_name: {"status": {"name": status_value}},
            }
        }
        async with httpx.AsyncClient(timeout=30) as client:
            resp = await client.patch(
                f"{NOTION_API}/pages/{page_id}",
                headers=self._headers(),
                json=payload,
            )
            resp.raise_for_status()

    async def _parse_page(
        self, page: dict[str, Any], source: SourceConfig
    ) -> Post:
        properties = page.get("properties", {})
        title_prop = properties.get(source.title_field, {})
        body_prop = properties.get(source.body_field, {})
        tags_prop = properties.get(source.tags_field, {})
        date_prop = properties.get(source.publish_date_field, {})
        status_prop = properties.get(source.status_field, {})
        attachments_prop = properties.get(source.attachments_field, {})

        title = _extract_title(title_prop)
        if not title:
            title = _extract_title_from_properties(properties)

        body = _extract_rich_text(body_prop)
        if not body:
            body = await self._fetch_page_blocks(page.get("id", ""))
        tags = _extract_multi_select(tags_prop)
        publish_date = _extract_date(date_prop)
        status = _extract_status(status_prop)
        attachments = _extract_files(attachments_prop)
        return Post(
            post_id=page.get("id", ""),
            source_id=source.source_id,
            title=title,
            body=body,
            tags=tags,
            publish_date=publish_date,
            status=status,
            url=page.get("url", ""),
            attachments=attachments,
        )

    async def _fetch_page_blocks(self, page_id: str) -> str:
        if not page_id:
            return ""
        return await asyncio.to_thread(self._export_markdown, page_id)

    def _export_markdown(self, page_id: str) -> str:
        os.environ["NOTION_TOKEN"] = self._token
        with tempfile.TemporaryDirectory() as tmp_dir:
            exporter = StringExporter(block_id=page_id, output_path=tmp_dir)
            markdown = exporter.export()
        return _strip_frontmatter(markdown)


def _resolve_status(source: SourceConfig, status_key: str) -> str:
    if status_key == "ready":
        return source.status_ready
    if status_key == "generated":
        return source.status_generated
    if status_key == "published":
        return source.status_published
    return status_key


def _extract_title(prop: dict[str, Any]) -> str:
    title = prop.get("title", [])
    return "".join([item.get("plain_text", "") for item in title]).strip()


def _extract_title_from_properties(properties: dict[str, Any]) -> str:
    for prop in properties.values():
        if prop.get("type") == "title":
            return _extract_title(prop)
    return ""


def _extract_rich_text(prop: dict[str, Any]) -> str:
    rich = prop.get("rich_text", [])
    return "".join([item.get("plain_text", "") for item in rich]).strip()


def _extract_multi_select(prop: dict[str, Any]) -> List[str]:
    values = prop.get("multi_select", [])
    return [item.get("name", "") for item in values if item.get("name")]


def _extract_date(prop: dict[str, Any]) -> Optional[str]:
    date = prop.get("date")
    if not date:
        return None
    return date.get("start")


def _extract_status(prop: dict[str, Any]) -> str:
    status = prop.get("status")
    if not status:
        return ""
    return status.get("name", "")


def _extract_files(prop: dict[str, Any]) -> List[Attachment]:
    files = prop.get("files")
    if not files:
        return []
    attachments: List[Attachment] = []
    for entry in files:
        name = entry.get("name") or None
        file_data = entry.get("file")
        external_data = entry.get("external")
        if file_data and file_data.get("url"):
            attachments.append(
                Attachment(kind="file", url=file_data.get("url", ""), title=name)
            )
        elif external_data and external_data.get("url"):
            attachments.append(
                Attachment(
                    kind="external", url=external_data.get("url", ""), title=name
                )
            )
    return attachments




def _strip_frontmatter(markdown: str) -> str:
    if not markdown.startswith("---"):
        return markdown.strip()
    lines = markdown.splitlines()
    if len(lines) < 3:
        return markdown.strip()
    try:
        end_index = lines[1:].index("---") + 1
    except ValueError:
        return markdown.strip()
    body = "\n".join(lines[end_index + 1 :])
    return body.strip()
