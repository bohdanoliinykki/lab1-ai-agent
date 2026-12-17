# Журнал взаємодії з AI

Інструмент: GitHub Copilot Chat у VS Code, режим Agent, агент `build-engineer`.

| № | Запит | Важлива відповідь | Помилка / проблема | Рішення |
|---|---|---|---|---|
| 1 | «hi» (перевірка Copilot) | `422 The model 'Ollama (Deprecated)/qwen2.5:7b' returned an empty response` | Було вибрано локальну модель Ollama, а не модель Copilot | Перемкнуто модель на Copilot, відкрито новий чат, режим Agent |
| 2 | `/init` | Copilot створив `.github/copilot-instructions.md` і не виконав наш оркестратор | **Вбудована команда `/init` VS Code перекрила наш `init.prompt.md`** (тричі, також через Run Prompt) | Зайвий файл видалено; кроки запущено окремо: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check` |
| 3 | `/git-init` | Skipped: `.gitignore`, `.gitattributes` вже відповідають вимогам | — | Прийнято, `git status` перевірено |
| 4 | `/create-project` | Створено `Cargo.toml`, `src/lib.rs`, `src/main.rs`, `cargo run` → `Hello, World!`; README не перезаписано | — | Файли переглянуто вручну, прийнято |
| 5 | `/create-build` | Створено `tests/basic.rs`, `ci.sh`, `ci.bat` | У `ci.sh` немає фінального рядка `CI OK` (косметична відмінність від еталона) | Прийнято, `bash ci.sh` → `test BasicAddition ... ok`, `dist/hello` працює |
| 6 | `/create-actions` | Створено `ci.yml` з matrix ubuntu/windows/macos, лише виклики `ci.sh`/`ci.bat` | — | Переглянуто: прямих викликів `cargo` і секретів немає |
| 7 | `/check` | `CHECK PASSED` | — | Підтверджено ручним `bash scripts/check.sh` |
| 8 | (git) коміти | Автор комітів `Student <student@example.com>` | Локальний `.git/config` з архіву перекривав глобальні налаштування | `git config user.name/user.email` для репозиторію, коміти оновлено |

## Докази перевірки
- `bash scripts/check.sh` → `CHECK PASSED`
- `cargo test` → `test BasicAddition ... ok`
- `./dist/hello` → `Hello, World!`
- Посилання на успішні запуски GitHub Actions (3 ОС): _додати після пушу_

## Додаткові помилки: macOS-раннер у GitHub Actions

| № | Проблема | Причина | Рішення |
|---|---|---|---|
| 9 | `build-and-test (macos-latest)` довго `queued`, потім `cancelled` | Черга macOS-раннерів; скасування після ручного `gh run cancel` + `rerun` | Перезапуск `gh run rerun --failed`, без ручного скасування |
| 10 | `macos-14`: «The configuration 'macos-14-arm64-us-default' is not supported» | Образ `macos-14` більше не підтримується (немає в актуальній документації GitHub) | Заміна на `macos-15`, потім `macos-26` у ci.yml, check.sh, manifest, create-actions, skill github-actions (щоб агент не повернув стару мітку) |
| 11 | Попередження «Node.js 20 is deprecated» | actions/checkout@v4 та upload-artifact@v4 запускаються на Node.js 24 | Не помилка, ігноровано |

Локально на MacBook M2: `bash ci.sh` → `test BasicAddition ... ok`, `Hello, World!`.
