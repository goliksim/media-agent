from dataclasses import dataclass


@dataclass(frozen=True)
class ValidationResult:
    ok: bool
    issues: list[str]


def validate_content(text: str) -> ValidationResult:
    return ValidationResult(ok=True, issues=[])
