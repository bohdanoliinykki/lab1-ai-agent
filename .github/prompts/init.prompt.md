---
description: Orchestrator init: послідовно виконує git-init, create-project, create-build, create-actions, check
agent: build-engineer
---
# /init (orchestrator)

Виконує повний сценарій. Кожен крок — окрема command; після кожного кроку читай її Verification.

## Preconditions
- Є `git` і (для локальної перевірки) `cargo`; якщо `cargo` немає — повідом, що `check` пропустить складання.

## Steps (строго в такому порядку)
1. `/git-init` — [git-init](git-init.prompt.md)
2. `/create-project` — [create-project](create-project.prompt.md)
3. `/create-build` — [create-build](create-build.prompt.md)
4. `/create-actions` — [create-actions](create-actions.prompt.md)
5. `/check` — [check](check.prompt.md)

## Error handling
- Якщо будь-який крок завершився помилкою — **зупини** сценарій, не переходь далі, виведи крок, причину, файли, що вже створені.
- Не вважай роботу успішною без `CHECK PASSED` на кроці 5.

## Idempotency
Повторний `/init` на готовому проєкті має дати «skipped» для всіх файлів і `CHECK PASSED`.

## Final report
Таблиця: крок → created/updated/skipped/failed → результат перевірки.
