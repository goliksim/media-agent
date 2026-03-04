from pydantic import BaseModel
from typing import Optional, List, Dict


class PublishResponse(BaseModel):
    status: str
    results: List[Dict[str, Optional[str]]]
