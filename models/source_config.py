from dataclasses import dataclass


@dataclass(frozen=True)
class SourceConfig:
    source_id: str
    title_field: str
    body_field: str
    status_field: str
    tags_field: str
    publish_date_field: str
    attachments_field: str
    status_ready: str
    status_generated: str
    status_published: str
