# Claude workspace starter installer (Windows PowerShell 5.1+ or PowerShell 7)
# Messages are ASCII on purpose: Windows PowerShell 5.1 misreads UTF-8 files without a BOM.
# Rule/template files are copied as-is (binary safe), so Korean text is preserved.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File .\install.ps1          # Claude Code only
#   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Agy     # Claude Code + Antigravity CLI
[CmdletBinding()]
param([switch]$Agy)

$ErrorActionPreference = 'Stop'
$Here  = Split-Path -Parent $MyInvocation.MyCommand.Path
$Root  = Join-Path $HOME 'Claude'
$Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Ask([string]$msg) {
    $a = Read-Host "$msg [y/N]"
    return ($a -match '^[yY]')
}

# Create a file from a template only if it does not exist yet (never overwrites).
function Copy-IfAbsent([string]$src, [string]$dst) {
    if (Test-Path -LiteralPath $dst) { Write-Host "skip (already exists): $dst"; return }
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
    Copy-Item -LiteralPath $src -Destination $dst
    Write-Host "created: $dst"
}

# Install the rules file. If one exists, ask first and keep a backup copy.
function Install-Rules([string]$dst) {
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
    if (Test-Path -LiteralPath $dst) {
        if (-not (Ask "A rules file already exists: $dst`nOverwrite it? (a backup copy is kept)")) {
            Write-Host "skip: $dst"
            return
        }
        Copy-Item -LiteralPath $dst -Destination "$dst.bak-$Stamp"
        Write-Host "backup: $dst.bak-$Stamp"
    }
    Copy-Item -LiteralPath (Join-Path $Here 'agents.md') -Destination $dst -Force
    Write-Host "installed: $dst"
}

Write-Host "Workspace root: $Root"
foreach ($d in @($Root, (Join-Path $Root 'work'), (Join-Path $Root 'code'))) {
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

Copy-IfAbsent (Join-Path $Here 'templates\root-README.md')    (Join-Path $Root 'README.md')
Copy-IfAbsent (Join-Path $Here 'templates\work-INDEX.md')     (Join-Path $Root 'work\INDEX.md')
Copy-IfAbsent (Join-Path $Here 'templates\work-moves.md')     (Join-Path $Root 'work\moves-log.md')
Copy-IfAbsent (Join-Path $Here 'templates\install-log.md')    (Join-Path $Root 'install-log.md')

Install-Rules (Join-Path $HOME '.claude\CLAUDE.md')
if ($Agy) { Install-Rules (Join-Path $HOME '.gemini\GEMINI.md') }

Write-Host ""
Write-Host "Done. Next steps:"
Write-Host "  1) Open a terminal and run:  cd ~/Claude ; claude"
Write-Host "  2) Edit the 'preferences' section of the installed rules file to fit you."
Write-Host "  3) Say what you want to do. Claude will create work folders for you."
