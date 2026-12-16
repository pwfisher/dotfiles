# Install global Claude config on Windows (install.sh covers macOS).
# Symlinks need admin or Developer Mode, so:
#   ~/.claude/CLAUDE.md      symlink if allowed, else a one-line stub importing the repo copy
#   ~/.claude/settings.json  symlink if allowed, else a hard link (an app that rewrites
#                            the file by replacing it breaks the link; re-run this script)
#   ~/.claude/memory/public  directory junction (no admin needed)
#   ~/.claude/rules/public   directory junction (no admin needed)
#   ~/.claude/skills/<name>  directory junction per skill (no admin needed)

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

$settings = Join-Path $claude 'settings.json'
$settingsSrc = Join-Path $repo '.claude\settings.json'
$item = Get-Item $settings -Force -ErrorAction SilentlyContinue
if ($item -and -not $item.LinkType) {
  $backup = "$settings.bak.$(Get-Date -Format yyyyMMdd-HHmmss)"
  Move-Item $settings $backup
  "Existing $settings backed up to $backup; merge anything worth keeping into $settingsSrc"
} elseif ($item) {
  Remove-Item $settings -Force
}
try {
  New-Item -ItemType SymbolicLink -Path $settings -Target $settingsSrc -ErrorAction Stop | Out-Null
  "Linked $settings"
} catch {
  New-Item -ItemType HardLink -Path $settings -Target $settingsSrc | Out-Null
  "Hard-linked $settings (symlinks need admin or Developer Mode)"
}

# Link this repo's memory and rules as ~/.claude/{memory,rules}/public. Both stay
# real directories so an org's private dotfiles can link theirs beside public.
foreach ($d in 'memory', 'rules') {
  $dir = Join-Path $claude $d
  $item = Get-Item $dir -Force -ErrorAction SilentlyContinue
  if ($item -and $item.LinkType) { $item.Delete() }  # older install linked the whole dir
  New-Item -ItemType Directory -Force $dir | Out-Null
  $link = Join-Path $dir 'public'
  $src = Join-Path $repo ".claude\$d"
  $item = Get-Item $link -Force -ErrorAction SilentlyContinue
  if ($item) { $item.Delete() }
  New-Item -ItemType Junction -Path $link -Target $src | Out-Null
  "Linked $link -> $src"
}
$old = Get-Item (Join-Path $claude 'rules\general') -Force -ErrorAction SilentlyContinue
if ($old) { $old.Delete() }  # older name for public

# Link each of this repo's skills into ~/.claude/skills. Claude Code finds skills
# only one level down, and the Claude app keeps its own folders there too.
$skills = Join-Path $claude 'skills'
$item = Get-Item $skills -Force -ErrorAction SilentlyContinue
if ($item -and $item.LinkType) { $item.Delete() }  # an install that linked the whole dir
New-Item -ItemType Directory -Force $skills | Out-Null
foreach ($s in Get-ChildItem -Directory (Join-Path $repo '.claude\skills')) {
  $link = Join-Path $skills $s.Name
  $item = Get-Item $link -Force -ErrorAction SilentlyContinue
  if ($item) { $item.Delete() }
  New-Item -ItemType Junction -Path $link -Target $s.FullName | Out-Null
  "Linked $link -> $($s.FullName)"
}
