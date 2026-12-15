# Інструкція з використання

## Запуск агента (VS Code + GitHub Copilot)
1. `git clone <repo> && cd <repo> && git checkout develop`
2. Відкрити папку у VS Code, увійти в Copilot під підтвердженим акаунтом.
3. Copilot Chat → **Agent** → `build-engineer`.
4. Ввести `/init` (або `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`).
5. Переглянути кожен створений файл перед комітом.

## Локальна перевірка
Потрібен Rust (<https://rustup.rs>).

| ОС | Команда |
|---|---|
| Linux / macOS | `bash ci.sh` |
| Windows | `ci.bat` |
| Лише тести | `cargo test` |
| Один тест | `cargo test BasicAddition` |
| Повна перевірка агента | `bash scripts/check.sh` (Git Bash / WSL / Linux / macOS) |

## Запуск збудованого проєкту
```bash
./dist/hello        # Linux/macOS
dist\hello.exe      # Windows
```
Вивід: `Hello, World!`

## GitHub Actions
Запускається на `push` і `pull_request` до `develop`/`master`. Виконувані файли — у **Actions → run → Artifacts**
(`hello-Linux`, `hello-Windows`, `hello-macOS`).
