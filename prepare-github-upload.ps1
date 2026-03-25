# Builds a clean folder you can drag onto GitHub (Add file -> Upload files).
# Excludes node_modules, dist, and this output folder so uploads stay small and work.

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$dest = Join-Path $root 'github-upload'

$excludeNames = @(
  'node_modules',
  'dist',
  'dist-ssr',
  'github-upload',
  '.git'
)

if (Test-Path $dest) {
  Remove-Item -LiteralPath $dest -Recurse -Force
}
New-Item -ItemType Directory -Path $dest | Out-Null

Get-ChildItem -LiteralPath $root -Force | Where-Object {
  $excludeNames -notcontains $_.Name
} | ForEach-Object {
  Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $dest $_.Name) -Recurse -Force
}

Write-Host ""
Write-Host "Ready. Open this folder and upload its contents to GitHub:" -ForegroundColor Green
Write-Host $dest
Write-Host ""
Write-Host "In your repo: Add file -> Upload files -> select EVERYTHING inside the folder (Ctrl+A) -> Commit to main."
Write-Host ""
