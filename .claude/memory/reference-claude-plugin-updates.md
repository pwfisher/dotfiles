---
name: reference-claude-plugin-updates
description: How Claude Code plugin updates really work; git pull alone changes nothing; marketplace update, plugin update, verify the pin, restart; personal skills belong in a plugin
metadata:
  type: reference
---
**Plugin updates: `git pull` alone changes nothing.** Claude Code loads a version-pinned copy from `~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/` (pin in `installed_plugins.json`), and the catalog is cached in `~/.claude/plugins/plugin-catalog-cache.json`. A fix needs a version bump in `plugin.json` to be updatable. Update in order:
```
claude plugin marketplace update <marketplace>
claude plugin update <plugin>@<marketplace>
```
Then verify (the success line prints even on a no-op re-pin):
```
python3 -c "import json,os;d=json.load(open(os.path.expanduser('~/.claude/plugins/installed_plugins.json')));[print(k,e['version']) for k,v in d['plugins'].items() for e in v]"
```
Restart to load it. Old cache dirs are harmless.

- The injected skill listing isn't the inventory: list a marketplace's `skills/` folder before concluding a skill doesn't exist.
- Skills with `disable-model-invocation: true` are Patrick's to invoke.
- Don't run a marketplace repo's own install script that symlinks plugin skills into `~/.claude/skills`; that double-registers them.

## Config sources
**`pwfisher/dotfiles`** (public): installs `~/.claude/CLAUDE.md`, `~/.claude/memory/public/` and `~/.claude/rules/public/`. Never save secrets, employer-internal hosts, people or ticket details here.
Org-specific config (workspace CLAUDE.md, org memory and rules, settings, MCP setup) lives in that org's private dotfiles repo, linked beside `public/`.
