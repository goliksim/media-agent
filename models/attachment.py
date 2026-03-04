from dataclasses import dataclass
from typing import Optional


@dataclass(frozen=True)
class Attachment:
    kind: str
    url: str
    title: Optional[str] = None
