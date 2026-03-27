# Claude Folder Setup — Uninstaller (Windows)

$Target   = "$env:USERPROFILE\.claude"
$ClaudeMd = "$env:USERPROFILE\CLAUDE.md"

$confirm = Read-Host "Remove .claude and CLAUDE.md? This cannot be undone. [y/N]"
if ($confirm -notmatch '^[Yy]$') { Write-Host "Aborted."; exit 0 }

if (Test-Path $Target)   { Remove-Item -Recurse -Force $Target;   Write-Host "Removed .claude" -ForegroundColor Yellow }
if (Test-Path $ClaudeMd) { Remove-Item -Force $ClaudeMd;          Write-Host "Removed CLAUDE.md" -ForegroundColor Yellow }

Write-Host "Uninstall complete."
