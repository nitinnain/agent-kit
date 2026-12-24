#!/usr/bin/env bash
set -euo pipefail

echo "=== Repo Probe ==="
echo "PWD: $(pwd)"

# Base branch detection
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  base=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's|^origin/||' || true)
  if [ -z "$base" ]; then
    for b in develop main master; do
      if git show-ref --verify --quiet "refs/heads/$b"; then
        base="$b"
        break
      fi
    done
  fi
  echo "Git base branch: ${base:-unknown}"
  echo "Current branch: $(git branch --show-current 2>/dev/null || echo detached)"
else
  echo "Git: not a git repository"
fi

# Existing context files
echo ""
echo "=== Existing Context Files ==="
for f in AGENTS.md CONTEXT.md docs/adr; do
  [ -e "$f" ] && echo "found: $f"
done

# Stack Manifests, lockfiles, Task Runners, and local services
echo ""
echo "=== Stack Manifests & Task Runners ==="
for f in \
  package.json pnpm-lock.yaml yarn.lock bun.lock bun.lockb pnpm-workspace.yaml tsconfig.json \
  Cargo.toml \
  build.gradle.kts build.gradle settings.gradle.kts settings.gradle \
  Package.swift \
  pyproject.toml uv.lock poetry.lock requirements.txt manage.py \
  docker-compose.yml docker-compose.yaml compose.yml .env.example \
  Makefile justfile .github/workflows; do
  [ -e "$f" ] && echo "found: $f"
done

# Check for Xcode project/workspace
ls -d *.xcodeproj *.xcworkspace 2>/dev/null | sed 's/^/found: /' || true

# Print package.json scripts if present
if [ -f package.json ] && command -v jq >/dev/null 2>&1; then
  echo ""
  echo "=== package.json scripts ==="
  jq -r '.scripts // {} | to_entries[] | "\(.key): \(.value)"' package.json
fi
