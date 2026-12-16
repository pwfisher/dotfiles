Import-Module posh-git
Import-Module git-aliases -DisableNameChecking
function gs { git status $args }
$GitPromptSettings.DefaultPromptPath.Text = '$(Split-Path -Leaf $PWD)'
