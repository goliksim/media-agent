from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import httpx


@dataclass(frozen=True)
class LlmResult:
    content: dict[str, str]
    raw_text: str


class OllamaClient:
    def __init__(self, host: str, model: str) -> None:
        self._host = host.rstrip("/")
        self._model = model

    async def generate(self, note: str, prompts_dir: Path) -> LlmResult:
        prompt = _build_prompt(note, prompts_dir)
        payload = {
            "model": self._model,
            "prompt": prompt,
            "stream": False,
        }
        async with httpx.AsyncClient(timeout=90) as client:
            resp = await client.post(f"{self._host}/api/generate", json=payload)
            resp.raise_for_status()
            data = resp.json()

        raw = data.get("response", "")
        content = _extract_json(raw)
        return LlmResult(content=content, raw_text=raw)


def _build_prompt(note: str, prompts_dir: Path) -> str:
    platform_instructions = []
    for name in ["threads", "linkedin", "telegram", "habr", "medium"]:
        path = prompts_dir / f"{name}.txt"
        if path.exists():
            platform_instructions.append(f"[{name}]\n{path.read_text().strip()}")
    platform_blob = "\n\n".join(platform_instructions)
    return (
        "Ты — ассистент, который готовит публикации для разных площадок.\n"
        "Сгенерируй JSON строго в формате:\n"
        "{\"threads\": \"...\", \"linkedin\": \"...\", "
        "\"telegram\": \"...\", \"habr\": \"...\", \"medium\": \"...\"}\n"
        "Не добавляй никаких дополнительных полей или пояснений.\n\n"
        f"Инструкции по площадкам:\n{platform_blob}\n\n"
        "Исходный материал:\n"
        f"{note}\n"
    )


def _extract_json(raw: str) -> dict[str, str]:
    start = raw.find("{")
    end = raw.rfind("}")
    if start == -1 or end == -1 or end <= start:
        raise ValueError("LLM response did not include JSON object")
    snippet = raw[start : end + 1]
    data = json.loads(snippet)
    if not isinstance(data, dict):
        raise ValueError("LLM JSON is not an object")
    normalized: dict[str, str] = {}
    for key in ["threads", "linkedin", "telegram", "habr", "medium"]:
        value = data.get(key, "")
        if not isinstance(value, str):
            value = str(value)
        normalized[key] = value
    return normalized
