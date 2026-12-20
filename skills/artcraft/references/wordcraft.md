# WordCraft из CLI

Проверено на WordCraft 0.20.2–0.21.0, macOS. Список команд и параметров: `wordcraft-cli commands --json`.

## Markdown → .docx

```sh
wordcraft-cli convert doc.md doc.docx
```

Заголовки, списки и таблицы Markdown переносятся. Картинки `![](img/x.png)` при конвертации не встраиваются —
вставлять их отдельным шагом.

## Картинки, стили, поля одним прогоном

В Markdown на месте каждой картинки оставить уникальную строку-метку (`PICTURE1`, `PICTURE2`…), сконвертировать,
затем выполнить скрипт:

```json
{
  "file": "doc_raw.docx",
  "commands": [
    {"command": "layout.margins", "params": {"top": 56.7, "bottom": 56.7, "left": 85.05, "right": 42.5}},
    {"command": "styles.modify", "params": {"style": "Normal", "chr": {"font": "Times New Roman", "size": 12}}},
    {"command": "styles.modify", "params": {"style": "Heading1", "chr": {"font": "Times New Roman", "size": 16, "color": "000000", "bold": true}}},
    {"command": "select.text", "params": {"text": "PICTURE1"}},
    {"command": "insert.picture", "params": {"path": "img/x.png", "width": 467.7, "alt": "Схема 1"}}
  ],
  "save": ["doc.docx"]
}
```

```sh
wordcraft-cli run --script build.json
```

- Размеры в пунктах; пути относительно папки скрипта. Поля выше — 2 / 2 / 3 / 1,5 см (ширина текста A4 467,7 pt).
- `insert.picture` заменяет выделенную метку. Ширину задавать явно, не больше ширины текста.
- По умолчанию в шаблоне шрифт Aptos и синие заголовки — для учебных работ менять через `styles.modify`.

## Проверка

```sh
wordcraft-cli validate doc.docx
wordcraft-cli info doc.docx          # страницы, слова
wordcraft-cli text doc.docx | grep PICTURE   # не осталось ли меток
wordcraft-cli render doc.docx p1.png --page 1 --scale 1 --strict   # exit 3, если символ не рисуется или картинка битая
```

Страницы смотреть глазами (рендер в PNG), а не только по `validate`.

## Схемы из Mermaid

Word Mermaid не понимает: схемы рендерить в PNG заранее (mermaid в браузере с `flowchart: {htmlLabels: false}`,
SVG → canvas → PNG ×3). Широкие деревья (больше ~800 px) на A4 дают шрифт мельче 8 pt — разворачивать в `flowchart LR`
и переносить подписи `<br/>`.
