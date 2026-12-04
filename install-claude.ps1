# Install global Claude config on Windows (install.sh covers macOS).
# Symlinks need admin or Developer Mode, so:
#   ~/.claude/CLAUDE.md  symlink if allowed, else a one-line stub importing the repo copy
#   ~/.claude/memory     directory junction (no admin needed)

$repo = $PSScriptRoot
$claude = Join-Path $HOME '.claude'
New-Item -ItemType Directory -Force $claude | Out-Null

$md = Join-Path $claude 'CLAUDE.md'
$src = Join-Path $repo '.claude\CLAUDE.md'
if (Test-Path $md) { Remove-Item $md -Force }
try {
  New-Item -ItemType SymbolicLink -Path $md -Target $src -ErrorAction Stop | Out-Null
  "Linked $md"
} catch {
  $import = '@' + ($src -replace [regex]::Escape($HOME), '~' -replace '\\', '/')
  Set-Content -Path $md -Value $import -NoNewline
  "Wrote $md as an import of $src (symlinks need admin or Developer Mode)"
}

$mem = Join-Path $claude 'memory'
$memSrc = Join-Path $repo '.claude\memory'
$item = Get-Item $mem -Force -ErrorAction SilentlyContinue
if ($item -and $item.LinkType) {
  $item.Delete()
} elseif ($item) {
  $backup = "$mem.bak.$(Get-Date -Format yyyyMMdd-HHmmss)"
  Move-Item $mem $backup
  "Existing $mem backed up to $backup; merge anything worth keeping into $memSrc"
}
New-Item -ItemType Junction -Path $mem -Target $memSrc | Out-Null
"Linked $mem -> $memSrc"
