from dataclasses import dataclass
from typing import Optional, List

from models.attachment import Attachment


@dataclass(frozen=True)
class Post:
    post_id: str
    source_id: str
    title: str
    body: str
    tags: List[str]
    publish_date: Optional[str]
    status: str
    url: str
    attachments: List[Attachment]
