from pydantic import BaseModel

from models.item_content import ItemContent


class UpdateContentRequest(BaseModel):
    content: ItemContent
