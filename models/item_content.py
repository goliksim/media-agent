from pydantic import BaseModel


class ItemContent(BaseModel):
    threads: str = ""
    linkedin: str = ""
    telegram: str = ""
    habr: str = ""
    medium: str = ""
