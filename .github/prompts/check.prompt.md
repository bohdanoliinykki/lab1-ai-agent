---
description: Command check: лише перевірити структуру, складання, тести та workflow (нічого не змінює)
agent: build-engineer
---
# /check

**Не змінює жодних файлів проєкту.**

## Preconditions
- Є `scripts/check.sh` (запуск у Git Bash/WSL/Linux/macOS).

## Actions
1. Виконай `bash scripts/check.sh`.
2. Перекажи вивід: які перевірки `OK`, `FAIL`, `SKIP`.

Скрипт перевіряє: manifest (Role/Scope/Forbidden/Done criteria), skills (Purpose/Inputs/Outputs/Verification/Failure), 6 commands, порядок у `init`, файли проєкту, тест `BasicAddition`, три ОС у workflow та валідність YAML, відсутність `target/dist/build` і секретів у Git, `ci.sh` (build+test) та вивід `dist/hello`.

## Expected result
Код виходу 0 і рядок `CHECK PASSED`.

## On error
`CHECK FAILED` → перелічи FAIL-пункти, **не виправляй мовчки**; запропонуй відповідну command для виправлення.
