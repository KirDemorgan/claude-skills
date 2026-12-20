# Каталог ArtCraft

Проверено 2026-12-15 по getartcraft.com, craft.wiki, github.com/storytold. Статусы и версии быстро устаревают —
перепроверяй скриптом `scripts/check-versions.ps1`.

Официальные приложения (getartcraft.com/apps). Репозиторий: `github.com/storytold/<repo>`.

| Приложение | Аналог | Статус | MCP-команда | Репо |
|---|---|---|---|---|
| PhotoCraft | Photoshop (PSD/PSB) | early alpha, v0.24.6 | `photocraft-cli mcp --automation-read-root <dir> --automation-write-root <dir>` | photocraft |
| VectorCraft | Illustrator | in development, v0.25.3 | `vectorcraft-cli mcp` | vectorcraft |
| EffectCraft | After Effects | in development, v0.26.0 | `effectcraft-cli mcp` (live: `--bridge <port>`) | effectcraft |
| FilmCraft | Premiere | in development, v0.21.1 | `filmcraft-cli mcp` | filmcraft |
| AniCraft | Animate | early alpha, v0.3.0 | `anicraft-cli mcp` | AniCraft (регистр не подтверждён) |
| LightCraft | Lightroom | in development, v0.23.0 | `lightcraft-cli mcp <папка фото>` | lightcraft |
| PdfCraft | Acrobat | early alpha, v0.23.2 | `pdfcraft-cli mcp --root <dir>` | pdfcraft |
| DesignCraft | InDesign | in development, v0.22.0 | `designcraft-cli mcp` | designcraft |
| FigCraft | Figma | early alpha, v0.20.0 | `figcraft-cli mcp` | figcraft |
| TextureCraft | Substance Painter | in development, v0.7.3 | `texturecraft-cli mcp --read-root <dir> --write-root <dir>` | texturecraft |
| MaterialCraft | Substance Designer | in development, v0.5.0 | `materialcraft-cli mcp --read-root <dir> --write-root <dir>` | materialcraft |
| SoundCraft | DAW | in development, v0.21.0 | `soundcraft-cli mcp` | soundcraft |
| WordCraft | Word | in development, v0.21.0 | `wordcraft-cli mcp` | wordcraft |
| DeckCraft | PowerPoint | in development, v0.20.0 | `deckcraft-cli mcp` | deckcraft |
| GridCraft | Excel | in development, v0.20.0 | `gridcraft-cli mcp` | gridcraft |
| CADCraft | AutoCAD (DWG/DXF, LISP) | in development, v0.21.0 | `cadcraft-cli mcp` | cadcraft |
| Craft Anything | исследование и создание софта | early alpha, v0.7.0 | `craft-anything-cli mcp` | craft-anything |

Инфраструктура: ArtCraft Launcher (установка/обновление, `storytold/craft-launcher`, v0.21.0), ArtCraft Studio (AI image/video, app.getartcraft.com).

Community-приложения:

| Приложение | Что | MCP-команда | Репо |
|---|---|---|---|
| SolidCraft | параметрический 3D CAD, Tangency Labs, v0.65.0 | `solidcraft-cli mcp` (live: `--connect 127.0.0.1:27878`, HTTP: `--http`) | github.com/tangency-labs/solidcraft, docs.solidcraft.io |
| MailCraft | почта | `mailcraft-cli mcp` | не подтверждён |
| NoteCraft | заметки | не подтверждено | не подтверждён |
| LoopCraft | (не уточнено) | `loopcraft-cli mcp` | не подтверждён |
| StencilCraft | (не уточнено) | `stencilcraft-cli mcp` | не подтверждён |
| FontCraft | менеджер шрифтов | не подтверждено | storytold/fontcraft |

## Документация

- Подключение ИИ: https://craft.wiki/apps/connect-ai/overview/ , /find-your-app/ , /claude-code/ , /troubleshooting/
- Per-app: `https://craft.wiki/apps/<app>/ai-agents/` (PhotoCraft и CADCraft — `/automation/`)
- MCP-контракты: `docs/mcp.md` в репозитории приложения (photocraft, solidcraft подтверждены)
- PhotoCraft control protocol: storytold/photocraft/docs/control-protocol.md
- Релизы: `https://github.com/<org>/<repo>/releases`, API `https://api.github.com/repos/<org>/<repo>/releases/latest`

## Установки пользователя

Windows (на 2026-12-15): всё в `F:\art\<App>\` — AniCraft, CADCraft, DeckCraft, DesignCraft, EffectCraft, FigCraft,
FilmCraft, PdfCraft, PhotoCraft, SolidCraft, VectorCraft. Все версии актуальны на эту дату.

Зарегистрированы в Claude Code (`--scope user`), все `Connected`:
- `photocraft`, `vectorcraft`, `anicraft`, `figcraft`, `designcraft`, `deckcraft`, `pdfcraft`, `cadcraft` —
  `<app>-cli mcp --automation-read-root C:\Users\XABAR\RustroverProjects --automation-write-root C:\Users\XABAR\RustroverProjects`;
- `effectcraft`, `filmcraft` — `<app>-cli mcp` без ограничений (у EffectCraft ограничение папок отключает скрипты);
- `solidcraft` — `--allow-path` на `bambu projects` на рабочем столе; `solidcraft-live` — то же + `--connect 127.0.0.1:27878`.

Нужна другая папка — перерегистрировать сервер или попросить пользователя положить файлы внутрь RustroverProjects.

macOS (на 2026-12-20): приложения в `/Applications/<App>.app`, обновляются через ArtCraft Launcher (может обновить посреди сессии).

| Приложение | Версия | CLI |
|---|---|---|
| WordCraft | 0.21.0 | `/Applications/WordCraft.app/Contents/MacOS/wordcraft-cli` |
| FigCraft | 0.21.0 | `/Applications/FigCraft.app/Contents/MacOS/figcraft-cli` |
| DeckCraft | 0.20.0 | в .app CLI нет; отдельный `~/Downloads/deckcraft-cli/unpacked/deckcraft-cli-0.20.0-macos-universal/deckcraft-cli` |
| FilmCraft | 0.21.1 | в .app CLI нет |
| PdfCraft | 0.23.2 | в .app CLI нет |
| ArtCraft Launcher | 0.21.0 | шлюз `/Applications/ArtCraft Launcher.app/Contents/MacOS/craft-ai-mcp` |

Зарегистрирован в Claude Code (`--scope user`): `deckcraft` — `deckcraft-cli mcp --connect 7990`, работает только при открытом
окне `DeckCraft --control 7990`. Остальные приложения на macOS как MCP не зарегистрированы: WordCraft удобно вызывать CLI напрямую
(см. [wordcraft.md](wordcraft.md)).

PowerShell на macOS не установлен, поэтому `check-versions.ps1` не запускается: версию смотреть `<app>-cli --version`
или `defaults read /Applications/<App>.app/Contents/Info.plist CFBundleShortVersionString`, последнюю — через GitHub API.
