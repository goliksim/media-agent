from __future__ import annotations

from dataclasses import dataclass
from typing import Any, Optional, List

import httpx


@dataclass(frozen=True)
class PublishResult:
    platform: str
    status: str
    detail: Optional[str] = None


class Publisher:
    def __init__(
        self,
        telegram_bot_token: Optional[str],
        telegram_chat_id: Optional[str],
        medium_token: Optional[str],
        medium_user_id: Optional[str],
        linkedin_access_token: Optional[str],
        linkedin_author_urn: Optional[str],
    ) -> None:
        self._telegram_bot_token = telegram_bot_token
        self._telegram_chat_id = telegram_chat_id
        self._medium_token = medium_token
        self._medium_user_id = medium_user_id
        self._linkedin_access_token = linkedin_access_token
        self._linkedin_author_urn = linkedin_author_urn

    async def publish_all(self, content: dict[str, str]) -> List[PublishResult]:
        results: List[PublishResult] = []

        results.append(await self._publish_telegram(content.get("telegram", "")))
        results.append(await self._publish_medium(content.get("medium", "")))
        results.append(await self._publish_linkedin(content.get("linkedin", "")))
        results.append(self._manual_platform("threads"))
        results.append(self._manual_platform("habr"))
        return results

    async def _publish_telegram(self, text: str) -> PublishResult:
        if not self._telegram_bot_token or not self._telegram_chat_id:
            return PublishResult("telegram", "manual", "Missing Telegram credentials")
        payload = {
            "chat_id": self._telegram_chat_id,
            "text": text,
        }
        async with httpx.AsyncClient(timeout=30) as client:
            resp = await client.post(
                f"https://api.telegram.org/bot{self._telegram_bot_token}/sendMessage",
                json=payload,
            )
            if resp.is_success:
                return PublishResult("telegram", "published")
            return PublishResult("telegram", "failed", resp.text)

    async def _publish_medium(self, text: str) -> PublishResult:
        if not self._medium_token or not self._medium_user_id:
            return PublishResult("medium", "manual", "Missing Medium credentials")
        payload = {
            "title": _title_from_text(text),
            "contentFormat": "markdown",
            "content": text,
            "publishStatus": "public",
        }
        headers = {"Authorization": f"Bearer {self._medium_token}"}
        async with httpx.AsyncClient(timeout=30) as client:
            resp = await client.post(
                f"https://api.medium.com/v1/users/{self._medium_user_id}/posts",
                json=payload,
                headers=headers,
            )
            if resp.is_success:
                return PublishResult("medium", "published")
            return PublishResult("medium", "failed", resp.text)

    async def _publish_linkedin(self, text: str) -> PublishResult:
        if not self._linkedin_access_token or not self._linkedin_author_urn:
            return PublishResult("linkedin", "manual", "Missing LinkedIn credentials")
        payload = {
            "author": self._linkedin_author_urn,
            "lifecycleState": "PUBLISHED",
            "specificContent": {
                "com.linkedin.ugc.ShareContent": {
                    "shareCommentary": {"text": text},
                    "shareMediaCategory": "NONE",
                }
            },
            "visibility": {"com.linkedin.ugc.MemberNetworkVisibility": "PUBLIC"},
        }
        headers = {
            "Authorization": f"Bearer {self._linkedin_access_token}",
            "X-Restli-Protocol-Version": "2.0.0",
        }
        async with httpx.AsyncClient(timeout=30) as client:
            resp = await client.post(
                "https://api.linkedin.com/v2/ugcPosts",
                json=payload,
                headers=headers,
            )
            if resp.is_success:
                return PublishResult("linkedin", "published")
            return PublishResult("linkedin", "failed", resp.text)

    def _manual_platform(self, name: str) -> PublishResult:
        return PublishResult(name, "manual", "Manual publish required")


def _title_from_text(text: str) -> str:
    for line in text.splitlines():
        if line.strip():
            return line.strip()[:120]
    return "Untitled"
