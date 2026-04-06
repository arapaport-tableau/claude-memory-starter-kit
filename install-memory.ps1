# Claude Code Memory Starter Kit — Windows Installer
# Run from inside your project folder in VS Code terminal:
#   Invoke-WebRequest -Uri "https://raw.githubusercontent.com/arapaport-tableau/claude-memory-starter-kit/main/install-memory.ps1" -OutFile "install-memory.ps1"; .\install-memory.ps1

$REPO_RAW = "https://raw.githubusercontent.com/arapaport-tableau/claude-memory-starter-kit/main"

$FILES = @(
    "memory-starter-kit/README.md",
    "memory-starter-kit/CLAUDE.md",
    "memory-starter-kit/.gitignore",
    "memory-starter-kit/claude_memory_guide.md",
    "memory-starter-kit/memory/MEMORY.md",
    "memory-starter-kit/memory/_template.md",
    ".claude/commands/setup-memory.md"
)

Write-Host ""
Write-Host "Installing Claude Code Memory Starter Kit..."
Write-Host ""

foreach ($FILE in $FILES) {
    $DIR = Split-Path $FILE
    if ($DIR -and !(Test-Path $DIR)) {
        New-Item -ItemType Directory -Path $DIR -Force | Out-Null
    }
    $URL = "$REPO_RAW/$FILE"
    Invoke-WebRequest -Uri $URL -OutFile $FILE -ErrorAction Stop
}

# Handle CLAUDE.md — don't overwrite if it already exists
if (Test-Path "CLAUDE.md") {
    Write-Host "  ⚠️  CLAUDE.md already exists — skipping"
    Write-Host "     Manually add the Memory and Build Tracking Rules from memory-starter-kit/CLAUDE.md"
} else {
    Copy-Item "memory-starter-kit/CLAUDE.md" "CLAUDE.md"
}

# Handle setup-memory.md — don't overwrite if it already exists
if (Test-Path ".claude/commands/setup-memory.md") {
    $existing = Get-Content ".claude/commands/setup-memory.md" -Raw
    $downloaded = Get-Content ".claude/commands/setup-memory.md" -Raw
    if ($existing -ne $downloaded) {
        Write-Host "  ⚠️  .claude/commands/setup-memory.md already exists — skipping"
    }
}

Write-Host ""
Write-Host "✅ Done! Memory Starter Kit installed."
Write-Host ""
Write-Host "Next step: open Claude Code in this folder and type /setup-memory"
Write-Host ""
