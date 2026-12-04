# Install PowerShell profile on Windows: $PROFILE dot-sources pwfisher-profile.ps1.
# Needs the posh-git and git-aliases modules (installed here if missing).

foreach ($module in 'posh-git', 'git-aliases') {
  if (-not (Get-Module -ListAvailable $module)) {
    Install-Module $module -Scope CurrentUser -AllowClobber -Force
  }
}

$src = Join-Path $PSScriptRoot 'pwfisher-profile.ps1'
$stub = ". `"$src`""
if ((Test-Path $PROFILE) -and (Get-Content $PROFILE -Raw).Trim() -ne $stub) {
  $backup = "$PROFILE.bak.$(Get-Date -Format yyyyMMdd-HHmmss)"
  Move-Item $PROFILE $backup
  "Existing $PROFILE backed up to $backup; merge anything worth keeping into $src"
}
New-Item -ItemType Directory -Force (Split-Path $PROFILE) | Out-Null
Set-Content -Path $PROFILE -Value $stub
"Wrote $PROFILE to load $src"
