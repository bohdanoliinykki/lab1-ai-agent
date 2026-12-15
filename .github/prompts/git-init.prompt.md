---
description: Command git-init: перевірити репозиторій, створити/оновити .gitignore, показати стан Git
agent: build-engineer
---
# /git-init

## Preconditions
- Поточний каталог — корінь проєкту.

## Actions
1. Якщо немає `.git` — виконай `git init` і `git checkout -b develop` (інакше нічого не перебудовуй).
2. Переконайся, що `.gitignore` містить `/target/`, `/dist/`, `/build/`, `.env`, `*.pem`, `*.key`. Додавай лише відсутні рядки, дублікатів не створюй.
3. Переконайся, що `.gitattributes` існує (`*.sh` → LF, `*.bat` → CRLF).
4. Покажи `git status --short` та `git branch --show-current`.

## Expected files
`.gitignore`, `.gitattributes`.

## Verification
`git check-ignore target dist` повертає обидва шляхи.

## On error
Якщо каталог не є репозиторієм і `git` недоступний — зупинись і повідом. Нічого не видаляй.
