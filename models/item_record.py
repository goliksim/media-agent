from pydantic import BaseModel, Field
from typing import Optional, List, Dict

from models.attachment import Attachment
from models.item_content import ItemContent
from models.item_version import ItemVersion


class ItemRecord(BaseModel):
    id: str
    database_id: str
    title: str
    body: str
    tags: List[str]
    publish_date: Optional[str]
    status: str
    notion_status: str
    notion_url: str
    attachments: List[Attachment] = Field(default_factory=list)
    content: ItemContent
    versions: List[ItemVersion]
    publish_log: List[Dict[str, Optional[str]]]
