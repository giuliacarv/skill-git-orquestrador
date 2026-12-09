# Instala a skill git-orchestrator (Windows). Não altera settings globais nem hooks.
# Uso: .\install.ps1 [-Claude] [-Codex] [-Antigravity] [-Project <pasta>]
param([switch]$Claude, [switch]$Codex, [switch]$Antigravity, [string]$Project)
$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "git-orchestrator"
if (-not ($Claude -or $Codex -or $Antigravity -or $Project)) { $Claude = $true }
function Copy-Skill($base) {
  New-Item -ItemType Directory -Force -Path $base | Out-Null
  $dest = Join-Path $base "git-orchestrator"
  $tmp = "$dest.new"
  if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
  Copy-Item -Recurse $src $tmp
  Get-ChildItem $tmp -Recurse -Directory -Filter __pycache__ | Remove-Item -Recurse -Force
  if (Test-Path $dest) { Move-Item $dest "$dest.bak.$(Get-Date -Format yyyyMMddHHmmss)" }
  Move-Item $tmp $dest
  Write-Host "Instalada em $dest"
}
if ($Claude) { Copy-Skill (Join-Path $env:USERPROFILE ".claude\skills") }
if ($Codex) { Copy-Skill (Join-Path $env:USERPROFILE ".agents\skills") }
if ($Antigravity) { Copy-Skill (Join-Path $env:USERPROFILE ".gemini\config\skills") }
if ($Project) { Copy-Skill (Join-Path $Project ".claude\skills") }
Write-Host "Pronto. Hooks de segurança são opcionais: veja git-orchestrator\integrations\."
