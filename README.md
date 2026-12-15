# Лабораторна робота № 1 — AI-агент для автоматизації розробки та CI/CD

- **ПІП:** Олійник Богдан Романович
- **Група:** _KI-401_
- **Варіант:** 4 — Rust, Cargo, `cargo test`
- **GitHub:** _https://github.com/bohdanoliinykki 

## Опис
Репозиторій містить AI-агента `build-engineer` (GitHub Copilot, VS Code), який за командою `/init`
створює кросплатформний проєкт **Hello World на Rust**, систему складання Cargo, юніт-тест
`BasicAddition` та GitHub Actions для Windows, Linux і macOS.

## Запуск агента
1. VS Code + розширення GitHub Copilot (акаунт зі студентським доступом).
2. Відкрити Copilot Chat → режим **Agent**, вибрати агента `build-engineer`.
3. Ввести `/init`. Окремі кроки: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`.

## Запуск збудованого проєкту
```bash
# Linux / macOS
bash ci.sh && ./dist/hello
# Windows (cmd)
ci.bat && dist\hello.exe
```
Очікуваний вивід: `Hello, World!`. Тести: `cargo test`.

## Документація
[docs/architecture.md](docs/architecture.md) · [docs/usage.md](docs/usage.md) · [docs/ai-log.md](docs/ai-log.md) · [docs/GUIDE.md](docs/GUIDE.md)
