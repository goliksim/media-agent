from pydantic import BaseModel

from models.item_content import ItemContent


class ItemVersion(BaseModel):
    id: str
    created_at: str
    source: str
    content: ItemContent
