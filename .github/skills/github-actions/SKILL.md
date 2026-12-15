---
name: github-actions
description: Створює .github/workflows/ci.yml з однією job і matrix Windows/Linux/macOS, яка лише запускає ci.sh/ci.bat та зберігає виконувані файли як artifact.
---

# github-actions

## Purpose
Налаштувати CI, що автоматично збирає й тестує проєкт на трьох ОС.

## When to use
Команда `/create-actions`.

## Inputs
- Наявні `ci.sh` та `ci.bat`.
- Гілки запуску: `develop`, `master`.

## Actions
1. Створи `.github/workflows/ci.yml`.
2. Тригери: `push` та `pull_request` до `develop`, `master`.
3. Одна job `build-and-test`, `strategy.matrix.os: [ubuntu-latest, windows-latest, macos-latest]`, `fail-fast: false`.
4. Кроки: `actions/checkout@v4` → `bash ci.sh` (Linux/macOS) / `ci.bat` з `shell: cmd` (Windows) → `actions/upload-artifact@v4` (`dist/`, ім'я `hello-${{ runner.os }}`).
5. У workflow **немає** прямих викликів `cargo` і секретів.

## Outputs
`.github/workflows/ci.yml`.

## Verification
- `python3 -c "import yaml;yaml.safe_load(open('.github/workflows/ci.yml'))"`
- `grep` усіх трьох ОС; `! grep -q "cargo " .github/workflows/ci.yml`
- Після push — зелена job у вкладці Actions для 3 ОС.

## Failure scenarios
- Немає `ci.sh`/`ci.bat` → зупинитись, запропонувати `/create-build`.
- Windows-job падає на `ci.bat` → перевірити CRLF (`.gitattributes`) та `if errorlevel`.
- `permission denied: ci.sh` → викликати через `bash ci.sh`.
