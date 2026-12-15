---
description: Command create-actions: створити GitHub Actions workflow для Windows, Linux, macOS через skill github-actions
agent: build-engineer
---
# /create-actions

## Preconditions
- Існують `ci.sh` та `ci.bat`.

## Actions
Застосуй skill [github-actions](../skills/github-actions/SKILL.md): `.github/workflows/ci.yml` з однією job і matrix `ubuntu-latest`, `windows-latest`, `macos-latest`. Workflow викликає лише `ci.sh` / `ci.bat` та завантажує `dist/` як artifact.

## Expected files
`.github/workflows/ci.yml`.

## Verification
YAML валідний; є три ОС; у файлі немає прямих викликів `cargo` і секретів.

## On error
Якщо `ci.sh`/`ci.bat` відсутні — зупинись і запропонуй `/create-build`.
