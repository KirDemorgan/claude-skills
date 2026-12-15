# claude-skills

Личные скиллы для Claude Code. Один репозиторий на все машины: Windows и macOS.

## Скиллы

| Скилл | Для чего |
|---|---|
| [artcraft](skills/artcraft/SKILL.md) | Работа с приложениями ArtCraft (PhotoCraft, VectorCraft, EffectCraft, FilmCraft, FigCraft, SolidCraft и др.) через MCP и CLI: выбор приложения под задачу, подключение, проверка версий |

## Установка

Скрипт создаёт ссылку на каждый скилл в `~/.claude/skills`, поэтому `git pull` сразу обновляет скиллы.

Windows (PowerShell):

```powershell
git clone https://github.com/KirDemorgan/claude-skills.git
.\claude-skills\install.ps1
```

macOS / Linux:

```sh
git clone https://github.com/KirDemorgan/claude-skills.git
./claude-skills/install.sh
```

Скилл, который уже существует в `~/.claude/skills` как обычная папка, скрипт не трогает и сообщает об этом.

## Структура

```
skills/
  <name>/
    SKILL.md        описание и инструкции, frontmatter name/description
    references/     справочные материалы, подгружаются по необходимости
    scripts/        вспомогательные скрипты
```

## Добавление скилла

1. Создать `skills/<name>/SKILL.md` с frontmatter `name` и `description`.
2. Запустить установочный скрипт, чтобы появилась ссылка.
3. Коммит вида `feat: скилл <name>`.
