# AI Media Agent — Admin Panel

Flutter web admin panel to manage content generation and publishing.

## Content

1. [Description](#description)
2. [Stack](#stack)
3. [Installation](#installation)
4. [Configuration](#configuration)
5. [Usage](#usage)
6. [Testing](#testing)

## Description

The admin panel shows Notion notes, AI generations, and edit history.
You can edit platform texts, compare versions, restore, and publish.

Features:
- items list + statuses
- editor for Threads/LinkedIn/Telegram/Habr/Medium
- version diff + restore
- publish + manual fallback
- Markdown rendering for Notion notes

## Stack

- **Flutter/Dart**
- **State Management**: Riverpod
- **HTTP**: Dio
- **Markdown/HTML**: flutter_html + markdown
- **Diff**: diff_match_patch

## Installation

```bash
cd web_app
fvm flutter pub get
```

## Configuration

Default API URL: `http://localhost:8000`

If backend is on a different host:

```bash
fvm flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

## Usage

```bash
fvm flutter run -d chrome
```

## Testing

```bash
fvm flutter analyze
fvm flutter test
```
