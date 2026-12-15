---
name: project-scaffold
description: Створює мінімальний Rust Hello World (Cargo.toml, src/lib.rs, src/main.rs, README, структуру каталогів). Використовуй, коли потрібен початковий проєкт.
---

# project-scaffold

## Purpose
Створити мінімальний кросплатформний проєкт Hello World з бінарним файлом `hello` та бібліотекою.

## When to use
Команда `/create-project` або запит «створи початковий проєкт».

## Inputs
| Параметр | Приклад | Обов'язковий |
|---|---|---|
| language | Rust | так |
| name | hello | так |

Приклад входу: `language=Rust, name=hello`.

## Actions
1. Створи каталоги `src/`, `tests/`, `docs/`.
2. `Cargo.toml`: `[package] name="hello", edition="2021"`, `[lib]` (`src/lib.rs`), `[[bin]] name="hello"` (`src/main.rs`).
3. `src/lib.rs`: `pub fn greeting() -> &'static str` повертає `"Hello, World!"`.
4. `src/main.rs`: `println!("{}", hello::greeting());`.
5. `README.md` (ПІП, група, варіант 4, опис, запуск), початковий `.gitignore` (якщо немає).
Існуючі файли не перезаписуй, якщо вони вже відповідають вимогам.

## Outputs
`Cargo.toml`, `src/lib.rs`, `src/main.rs`, `README.md`, `.gitignore`.

## Verification
- `test -f src/main.rs && test -f Cargo.toml`
- `grep -q "fn main" src/main.rs`
- `cargo run` виводить `Hello, World!`

## Failure scenarios
- `src/main.rs` існує з іншим вмістом → не перезаписувати; показати diff, запитати користувача.
- `cargo` не встановлено → завершити створення файлів, повідомити, що `cargo run` не перевірено.
