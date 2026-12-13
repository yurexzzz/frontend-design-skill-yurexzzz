# frontend-design-skill

Универсальный скилл для дизайна фронтенда. Работает в Claude Code и Codex (формат `SKILL.md`).
Содержит принципы, анти-шаблоны, рецепты компонентов и библиотеку стилей-референсов.

## Установка в проект

Клонируй репозиторий и запусти установщик из корня нужного проекта.

**Windows (PowerShell):**
```powershell
git clone <url-репозитория>
.\frontend-design-skill\install.ps1 -Target claude -Project .
```

**Mac / Linux:**
```sh
git clone <url-репозитория>
./frontend-design-skill/install.sh claude .
```

`Target`: `claude` (папка `.claude/skills/`), `codex` (папка `.agents/skills/`) или `both`.
Скилл подключается только в проектах, куда он установлен.

Обновление: `git pull` в репозитории и повторный запуск установщика.

## Использование

Попроси агента сделать интерфейс (лендинг, дашборд, компонент), и скилл подключится по описанию.
Явный вызов в Claude Code: `/frontend-design`.

## Как добавить свой стиль

1. Скопируй `frontend-design/styles/_template.md` в `styles/<название>.md`.
2. Заполни палитру, типографику, ритм, формы, motion и фирменные приёмы.
3. Общие закономерности переноси в `references/principles.md`, а то, что не нравится, в `references/anti-slop.md`.

## Лицензия

MIT
