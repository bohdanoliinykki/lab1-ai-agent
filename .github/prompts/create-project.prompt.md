---
description: Command create-project: створити початковий Rust Hello World через skill project-scaffold
agent: build-engineer
---
# /create-project

## Preconditions
- Виконано `/git-init` (або є `.gitignore`).
- Параметри: `language=Rust`, `name=hello`.

## Actions
Застосуй skill [project-scaffold](../skills/project-scaffold/SKILL.md): `Cargo.toml`, `src/lib.rs`, `src/main.rs`, `README.md`, `docs/`.
Існуючі файли, що відповідають вимогам, пропускай.

## Expected files
`Cargo.toml`, `src/lib.rs`, `src/main.rs`, `README.md`.

## Verification
Файли існують; у `src/main.rs` є `fn main`; команда запуску — `cargo run`.

## On error
Якщо файл існує, але відрізняється, — не перезаписуй мовчки: покажи diff і запитай користувача.
