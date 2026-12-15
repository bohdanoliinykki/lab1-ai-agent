# Гайд: лабораторна № 1, варіант 4 (Rust + Cargo + cargo test)

## 0. Що ви отримали
Готовий репозиторій: агент `build-engineer`, 3 skills, 6 commands (у т.ч. оркестратор `init`), проєкт Hello World,
`ci.sh`/`ci.bat`, `ci.yml` (Windows/Linux/macOS), документація, скрипт `check`. У git вже створено гілки
`master`, `develop` (агент + інструкції) і `feature/hello-world` (повний проєкт + CI).

> ⚠️ Вимога лаби: **агентські файли та код мають створюватися AI-інструментом** і ви маєте їх переглянути й пояснити.
> Тому використовуйте цей репозиторій як еталон: відтворіть його через Copilot Chat (див. розділ 4) та зафіксуйте
> **власний** журнал у `docs/ai-log.md`. Дані ПІП/групи/GitHub у `README.md` — ваші.

## 1. Підготовка (етап 0)
1. GitHub → Education → заявка студента (академічна пошта або документ), 2FA.
2. Після схвалення: Settings → Copilot → переконайтесь, що план активний.
3. VS Code → розширення **GitHub Copilot** (+ Chat) → вхід під цим же акаунтом.
4. Встановіть Rust: <https://rustup.rs> (`rustc --version`, `cargo --version`). На Windows потрібні MSVC Build Tools.
5. Скріншоти для звіту: GitHub Education / Copilot plan, Copilot у VS Code. Без токенів і платіжних даних.

## 2. Репозиторій і гілки
```bash
# створіть порожній репозиторій на GitHub (без README), потім:
cd lab1                      # розпакований архів
git remote add origin https://github.com/<user>/<repo>.git
git push -u origin master develop feature/hello-world
```
Захист гілок не змінюйте (заборонено правилами агента).

## 3. Що перевірити перед пушем
```bash
bash scripts/check.sh        # structure + build + tests
bash ci.sh                   # (Windows: ci.bat) → dist/hello
git status                   # target/ і dist/ не мають з'являтись
```
Якщо чогось у файлах не розумієте — запитайте Copilot «поясни цей файл», і запишіть це в журнал.

## 4. Відтворення через агента (етап 4, обов'язково для демонстрації)
1. `git checkout develop` — у ній лише агент з інструкціями.
2. Створіть чисту гілку `feature/hello-world-regen` від `develop`.
3. Copilot Chat → Agent → `build-engineer` → `/init`.
4. Порівняйте результат з `feature/hello-world` (`git diff feature/hello-world`).
5. Помилки виправляйте **змінюючи skills/commands** через Copilot і запускайте `/init` ще раз.
6. Повторний `/init` має дати `skipped` для всіх файлів і `CHECK PASSED` (ідемпотентність).

## 5. GitHub Actions (етап 5)
1. `git push` у `feature/...` → вкладка **Actions**: один job `build-and-test` × 3 ОС.
2. Скріншот зелених запусків + посилання. Скачайте artifacts (`hello-Linux/Windows/macOS`).
3. Workflow спрацьовує на push/PR у `develop`/`master`; для feature-гілки він запуститься на PR у `develop`.

## 6. Pull request і злиття (етап 7)
```bash
gh pr create --base develop --head feature/hello-world --title "lab1/finish" \
  --body "Журнал AI: docs/ai-log.md; архітектура: docs/architecture.md; Actions: <посилання>"
```
(або через вебінтерфейс). Після перевірки: `develop → master`.
Коміти — окремі: агент → skills/commands → проєкт → CI (так вже зроблено в історії).

## 7. Демонстрація викладачу / відео
1. Запуск `/init`.
2. Запуск `/check` → `CHECK PASSED`.
3. Покажіть структуру агента (manifest, skills, commands).
4. **Навмисна поломка:** змініть у `tests/basic.rs` `assert_eq!(add(2, 3), 5)` на `6` → `cargo test` падає → `/check` показує `CHECK FAILED`. Верніть назад. (Або видаліть `windows-latest` з `ci.yml` → `check` падає.)
5. Запишіть екран (OBS/Win+G), завантажте у папку викладача.

## 8. Шаблон звіту (відповідність розділу 7 методички)
1. Титулка, тема, мета, варіант 4 (Rust/Cargo/cargo test).
2. Задача агента → `docs/architecture.md` («Які проблеми вирішує агент»).
3. Схема взаємодії → діаграма/таблиця з `docs/architecture.md`.
4. Лістинг manifest → `.github/agents/build-engineer.agent.md`.
5. Skills → 3 файли `SKILL.md`.
6. Commands → 6 файлів `.prompt.md` (включно з `init`, `check`).
7. Структура проєкту (`tree`), лістинги `Cargo.toml`, `tests/basic.rs`, `ci.yml`.
8. Журнал AI з ≥1 помилкою та виправленням → `docs/ai-log.md` (приклад з `ci.yml` уже є — замініть своїм реальним).
9. Локальні `cargo test` / `ci.sh` (скріншот).
10. Actions: 3 ОС (скріншоти/посилання).
11. Посилання на PR і відео.
12. Висновок: автоматизовано — скелет, складання, тест, CI, самоперевірка; обмеження — залежність від якості LLM, `check.sh` потребує bash, лише приклад Hello World, не перевіряє семантику коду глибше за тести; перевірки — `check`, `cargo test`, 3 ОС у CI, заборони в manifest, `.gitignore` для `target/dist`.

## 9. Типові проблеми
| Проблема | Рішення |
|---|---|
| `cargo: command not found` | Перевідкрити термінал після rustup; на Windows — MSVC Build Tools |
| `permission denied ci.sh` | `bash ci.sh` або `git update-index --chmod=+x ci.sh` |
| Windows job: `ci.bat` падає | Перевірити CRLF (`.gitattributes`), `target\release\hello.exe` |
| Copilot не бачить агента/prompts | Оновити VS Code; Chat → Agent; перевірити шляхи `.github/agents`, `.github/prompts` |
| `check.sh` на Windows | Git Bash або WSL |
| Actions не стартують | Є тригер лише для `develop`/`master`: відкрийте PR у `develop` |
