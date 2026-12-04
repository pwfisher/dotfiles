Import-Module posh-git
Import-Module git-aliases -DisableNameChecking
function gs { git status $args }
