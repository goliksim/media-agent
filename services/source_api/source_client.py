from typing import Protocol, List

from models.post import Post
from models.source_config import SourceConfig


class SourceClient(Protocol):
    async def fetch_ready_pages(
        self, source: SourceConfig
    ) -> List[Post]:
        ...

    async def update_status(
        self, source: SourceConfig, page_id: str, status_key: str
    ) -> None:
        ...
