#!/usr/bin/env bash
# Команда check: НЕ змінює проєкт, лише перевіряє. Запуск: bash scripts/check.sh
cd "$(dirname "$0")/.."
FAIL=0
ok()   { echo "[ OK ] $1"; }
bad()  { echo "[FAIL] $1"; FAIL=1; }
has()  { grep -qi -- "$2" "$1" 2>/dev/null; }

# 1. manifest
M=.github/agents/build-engineer.agent.md
[ -f "$M" ] && ok "manifest exists" || bad "manifest missing: $M"
for s in "## Role" "## Scope" "## Forbidden" "## Done criteria"; do
  has "$M" "$s" && ok "manifest has '$s'" || bad "manifest lacks '$s'"
done

# 2. skills
for k in project-scaffold build-and-test github-actions; do
  f=.github/skills/$k/SKILL.md
  [ -f "$f" ] || { bad "skill missing: $f"; continue; }
  for s in "## Purpose" "## Inputs" "## Outputs" "## Verification" "## Failure"; do
    has "$f" "$s" || bad "$k lacks '$s'"
  done
  ok "skill $k checked"
done

# 3. commands
for c in git-init create-project create-build create-actions check init; do
  [ -f ".github/prompts/$c.prompt.md" ] && ok "command $c" || bad "command missing: $c"
done

# 4. orchestrator order
if [ -f .github/prompts/init.prompt.md ]; then
  order=$(grep -o -E 'git-init|create-project|create-build|create-actions|check' .github/prompts/init.prompt.md | awk '!s[$0]++' | tr '\n' ' ')
  [ "$order" = "git-init create-project create-build create-actions check " ] \
    && ok "init order: $order" || bad "init order wrong: $order"
fi

# 5. project files
for f in Cargo.toml src/main.rs src/lib.rs tests/basic.rs ci.sh ci.bat README.md docs/architecture.md docs/usage.md .gitignore; do
  [ -f "$f" ] && ok "file $f" || bad "file missing: $f"
done
has tests/basic.rs "fn BasicAddition" && ok "test BasicAddition present" || bad "test BasicAddition missing"

# 6. workflow
W=.github/workflows/ci.yml
for os in ubuntu-latest windows-latest macos-latest; do
  has "$W" "$os" && ok "workflow has $os" || bad "workflow lacks $os"
done
has "$W" "ci.sh" && has "$W" "ci.bat" && ok "workflow calls ci.sh/ci.bat" || bad "workflow must call ci.sh and ci.bat"
has "$W" "cargo " && bad "workflow must not call cargo directly (only scripts)"
if command -v python3 >/dev/null && python3 -c "import yaml" 2>/dev/null; then
  python3 -c "import yaml,sys;yaml.safe_load(open('$W'))" && ok "workflow YAML valid" || bad "workflow YAML invalid"
else echo "[SKIP] PyYAML not installed, YAML syntax not validated"; fi

# 7. git hygiene
for p in target dist; do has .gitignore "^/$p/" && ok ".gitignore has /$p/" || bad ".gitignore lacks /$p/"; done
if [ -d .git ]; then
  tracked=$(git ls-files | grep -E '^(target|dist|build)/|\.env$|\.pem$|\.key$' || true)
  [ -z "$tracked" ] && ok "no build dirs/secrets tracked" || bad "tracked forbidden files: $tracked"
fi

# 8. build & test (only if cargo exists)
if command -v cargo >/dev/null; then
  bash ci.sh >/tmp/ci.log 2>&1 && ok "ci.sh: build+tests passed" || { bad "ci.sh failed (see /tmp/ci.log)"; tail -20 /tmp/ci.log; }
  [ -x dist/hello ] && [ "$(./dist/hello)" = "Hello, World!" ] && ok "dist/hello prints Hello, World!" || bad "dist/hello wrong"
else echo "[SKIP] cargo not found: build/tests not run"; fi

[ $FAIL -eq 0 ] && { echo "CHECK PASSED"; exit 0; } || { echo "CHECK FAILED"; exit 1; }
