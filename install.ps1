# =============================================================================
# Claude Folder Setup — Installer for Windows (PowerShell)
# https://github.com/YOUR_USERNAME/claude-folder-setup
# Run: powershell -ExecutionPolicy Bypass -File install.ps1
# =============================================================================

$ErrorActionPreference = "Stop"

$RepoDir   = Split-Path -Parent $MyInvocation.MyCommand.Path
$Target    = "$env:USERPROFILE\.claude"
$ClaudeMd  = "$env:USERPROFILE\CLAUDE.md"

function Log   ($msg) { Write-Host "  [OK] $msg" -ForegroundColor Green }
function Warn  ($msg) { Write-Host "  [!!] $msg" -ForegroundColor Yellow }
function Header($msg) { Write-Host "`n$msg" -ForegroundColor Cyan }

# ── Backup existing .claude ──────────────────────────────────────────────────
if (Test-Path $Target) {
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $backup = "$env:USERPROFILE\.claude.backup.$timestamp"
    Warn "Existing .claude found. Backing up to $backup"
    Copy-Item -Recurse -Force $Target $backup
}

Header "Creating .claude folder structure..."
$folders = @(
    "$Target\agents",
    "$Target\commands",
    "$Target\hooks",
    "$Target\rules",
    "$Target\skills\frontend-design"
)
foreach ($folder in $folders) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}
Log "Folders created"

Header "Copying config files..."
Copy-Item -Recurse -Force "$RepoDir\.claude\*" "$Target\"
Log "Agents, commands, hooks, rules, skills, settings.json copied"

# ── CLAUDE.md ────────────────────────────────────────────────────────────────
if (-not (Test-Path $ClaudeMd)) {
    Copy-Item "$RepoDir\CLAUDE.md" $ClaudeMd
    Log "CLAUDE.md created at $ClaudeMd"
} else {
    Warn "CLAUDE.md already exists — skipping (not overwriting)"
}

Header "Done! Claude folder setup complete."
Write-Host ""
Write-Host "  ~/.claude    -> agents, commands, hooks, rules, skills, settings" -ForegroundColor White
Write-Host "  ~/CLAUDE.md  -> project brain (edit this!)" -ForegroundColor White
Write-Host ""
Write-Host "  Next: Open ~/CLAUDE.md and add your projects and stack." -ForegroundColor Yellow
Write-Host ""
