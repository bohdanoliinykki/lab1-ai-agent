---
description: Command create-build: створити систему складання (Cargo, ci.sh, ci.bat) і юніт-тести через skill build-and-test
agent: build-engineer
---
# /create-build

## Preconditions
- Існують `Cargo.toml`, `src/lib.rs`, `src/main.rs`.

## Actions
Застосуй skill [build-and-test](../skills/build-and-test/SKILL.md): функція `add`, тест `BasicAddition` у `tests/basic.rs`, скрипти `ci.sh` та `ci.bat`, які збирають, тестують і копіюють виконуваний файл у `dist/`.

## Expected files
`tests/basic.rs`, `ci.sh`, `ci.bat`.

## Verification
`cargo build --release` → `target/release/hello`; `cargo test` → `BasicAddition ... ok`.

## On error
Покажи вивід компілятора, виправ причину у джерелі (код/skill), перезапусти. Не вимикай тести.
