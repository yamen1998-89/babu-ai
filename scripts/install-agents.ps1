# Copies the agent files from babu-ai\agents into babu-ai\.claude\agents so Claude Code loads them.
# Run again whenever you change an agent file.
$root = Split-Path $PSScriptRoot -Parent
$dest = Join-Path $root '.claude\agents'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $root 'agents\*.md') $dest -Force
Get-ChildItem $dest -Filter *.md | ForEach-Object { Write-Output "installed $($_.Name)" }
