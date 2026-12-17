---
name: build-and-test
description: Налаштовує складання Cargo, тестову функцію add, юніт-тест BasicAddition та скрипти ci.sh/ci.bat, що створюють виконуваний файл. Використовуй для створення складання і тестів.
---

# build-and-test

## Purpose
Створити систему складання (Cargo), тестовану функцію, юніт-тест `BasicAddition` і скрипти `ci.sh` / `ci.bat`, які збирають, тестують та кладуть виконуваний файл у `dist/`.

## When to use
Команда `/create-build`.

## Inputs
- Існуючі `Cargo.toml`, `src/lib.rs`, `src/main.rs`.
- Приклад: `crate=hello, test=BasicAddition`.

## Actions
1. У `src/lib.rs` додай (якщо немає) `pub fn add(a: i32, b: i32) -> i32`.
2. `tests/basic.rs`: `#![allow(non_snake_case)]`, `#[test] fn BasicAddition()` з `assert_eq!(add(2,3),5)` тощо.
3. `ci.sh` (`set -euo pipefail`): `cargo build --release`, `cargo test --release`, `mkdir -p dist`, `cp target/release/hello dist/hello`, запуск `./dist/hello`.
4. `ci.bat`: те саме для Windows (`hello.exe`), після кожної команди `if errorlevel 1 exit /b 1`.
5. `.gitignore` має містити `/target/` та `/dist/`.

## Outputs
`tests/basic.rs`, `ci.sh`, `ci.bat`, оновлений `src/lib.rs`.

## Verification
- `cargo build --release` → існує `target/release/hello[.exe]`.
- `cargo test` → `test BasicAddition ... ok`.
- `bash ci.sh` → створено `dist/hello`, вивід `Hello, World!`.
- `git check-ignore target dist` → обидва ігноруються.

## Failure scenarios
- Тест падає → виправити код або skill; **заборонено** видаляти чи послаблювати assert.
- Помилка компіляції → показати вивід, виправити причину, повторити.
- `ci.sh` без прав виконання → запускати як `bash ci.sh`.
