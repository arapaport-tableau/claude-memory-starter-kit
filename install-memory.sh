#!/bin/bash
# Claude Code Memory Starter Kit — Installer
# Run from inside your project folder:
#   curl -fsSL https://raw.githubusercontent.com/arapaport-tableau/claude-memory-starter-kit/main/install-memory.sh | bash

set -e

REPO="https://github.com/arapaport-tableau/claude-memory-starter-kit"
RAW="https://raw.githubusercontent.com/arapaport-tableau/claude-memory-starter-kit/main"
TMP=$(mktemp -d)

echo ""
echo "Installing Claude Code Memory Starter Kit..."
echo ""

# Check for required tools
if ! command -v curl &> /dev/null; then
    echo "Error: curl is required but not installed."
    exit 1
fi

# Download memory-starter-kit/ folder contents
FILES=(
    "memory-starter-kit/README.md"
    "memory-starter-kit/CLAUDE.md"
    "memory-starter-kit/.gitignore"
    "memory-starter-kit/claude_memory_guide.md"
    "memory-starter-kit/memory/MEMORY.md"
    "memory-starter-kit/memory/_template.md"
    ".claude/commands/setup-memory.md"
)

for FILE in "${FILES[@]}"; do
    DIR=$(dirname "$FILE")
    mkdir -p "$TMP/$DIR"
    curl -fsSL "$RAW/$FILE" -o "$TMP/$FILE"
done

# Copy into current directory (don't overwrite existing CLAUDE.md)
cp -r "$TMP/memory-starter-kit" ./

mkdir -p .claude/commands
if [ -f ".claude/commands/setup-memory.md" ]; then
    echo "  ⚠️  .claude/commands/setup-memory.md already exists — skipping"
else
    cp "$TMP/.claude/commands/setup-memory.md" .claude/commands/setup-memory.md
fi

if [ -f "CLAUDE.md" ]; then
    echo "  ⚠️  CLAUDE.md already exists in this project — skipping"
    echo "     Manually add the Memory and Build Tracking Rules from memory-starter-kit/CLAUDE.md"
else
    cp "$TMP/memory-starter-kit/CLAUDE.md" ./CLAUDE.md
fi

# Clean up
rm -rf "$TMP"

echo ""
echo "✅ Done! Memory Starter Kit installed."
echo ""
echo "Next step: open Claude Code in this folder and type /setup-memory"
echo ""
