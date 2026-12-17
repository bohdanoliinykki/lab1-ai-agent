# Архітектура AI-агента

## Які проблеми вирішує агент
- Одноманітне ручне створення Rust-проєкту, складання, тестів і CI.
- Ризик «забути» перевірку: оркестратор завжди завершується командою `check`.
- Ризик небезпечних дій: manifest забороняє видалення файлів, force-push, роботу із секретами.

## Відповідність файлів ролям
Інструмент — GitHub Copilot у VS Code; використано стандартний формат `.github/`.

| Файл | Роль |
|---|---|
| `.github/agents/build-engineer.agent.md` | Agent manifest: роль, межі, правила, заборони, критерії завершення |
| `.github/skills/project-scaffold/SKILL.md` | Skill: початковий проєкт |
| `.github/skills/build-and-test/SKILL.md` | Skill: Cargo, `add`, `BasicAddition`, `ci.sh`/`ci.bat` |
| `.github/skills/github-actions/SKILL.md` | Skill: `ci.yml` |
| `.github/prompts/git-init.prompt.md` | Command `/git-init` |
| `.github/prompts/create-project.prompt.md` | Command `/create-project` → skill project-scaffold |
| `.github/prompts/create-build.prompt.md` | Command `/create-build` → skill build-and-test |
| `.github/prompts/create-actions.prompt.md` | Command `/create-actions` → skill github-actions |
| `.github/prompts/check.prompt.md` | Command `/check` (read-only) → `scripts/check.sh` |
| `.github/prompts/init.prompt.md` | Orchestrator `/init` |
| `ci.sh`, `ci.bat` | Скрипти збірки, тестів і створення `dist/hello` |
| `.github/workflows/ci.yml` | Лише викликає `ci.sh` / `ci.bat` на 3 ОС |

## Взаємодія
```
manifest (build-engineer)
   │ правила, заборони, критерії
   ▼
/init ──► /git-init ──► /create-project ──► /create-build ──► /create-actions ──► /check
               │              │                   │                  │               │
               │       project-scaffold     build-and-test     github-actions   scripts/check.sh
               ▼              ▼                   ▼                  ▼               ▼
         .gitignore   Cargo.toml, src/*   tests/basic.rs,     .github/workflows/   CHECK PASSED
                                          ci.sh, ci.bat            ci.yml
```

## Дані між етапами
| Від → До | Дані |
|---|---|
| git-init → create-project | чистий репозиторій, `.gitignore`, гілка |
| create-project → create-build | `Cargo.toml`, `src/lib.rs`, `src/main.rs` |
| create-build → create-actions | `ci.sh`, `ci.bat` (їх імена використовує workflow) |
| create-actions → check | `ci.yml` для перевірки YAML та ОС |

## Обробка помилок оркестратором
Після кожного кроку перевіряється його секція Verification. При помилці `init` **зупиняється**, виводить
крок, причину та вже створені файли; наступні кроки не запускаються. Успіх — лише за `CHECK PASSED`.

## Ідемпотентність
Кожна command спершу перевіряє наявність файлів/рядків; наявне, що відповідає вимогам, пропускає
(`skipped`). Файли, що відрізняються, не перезаписуються без показу diff.
