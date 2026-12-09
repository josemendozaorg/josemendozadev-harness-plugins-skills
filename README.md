# Harness plugins and skills

Plugins and skills, written once and used in every AI coding harness: Claude Code, Codex, Copilot CLI, OpenCode, Antigravity and Cursor.

## Install

The repository is public, so you don't need an SSH key or a GitHub login.

**Claude Code, Codex and Copilot CLI** use it as a marketplace:

| Harness | Add the marketplace (once) | Install a plugin |
| --- | --- | --- |
| Claude Code | `claude plugin marketplace add josemendozaorg/josemendozadev-harness-plugins-skills` | `claude plugin install ambition@josemendozadev-harness-plugins-skills-public` |
| Codex | `codex plugin marketplace add josemendozaorg/josemendozadev-harness-plugins-skills` | `codex plugin add ambition@josemendozadev-harness-plugins-skills-public` |
| Copilot CLI | `copilot plugin marketplace add josemendozaorg/josemendozadev-harness-plugins-skills` | `copilot plugin install ambition@josemendozadev-harness-plugins-skills-public` |

**OpenCode, Antigravity and Cursor** link to a clone. Leave out the plugin name to link all of them:

```sh
git clone https://github.com/josemendozaorg/josemendozadev-harness-plugins-skills.git
cd josemendozadev-harness-plugins-skills
./install.sh opencode ambition
./install.sh antigravity ambition
./install.sh cursor ambition
```

Keep the clone, because the links point to it. To remove a skill, delete its link.

## Update

| Harness | Command |
| --- | --- |
| Claude Code | `claude plugin marketplace update josemendozadev-harness-plugins-skills-public`, then `claude plugin update ambition@josemendozadev-harness-plugins-skills-public` |
| Codex | `codex plugin marketplace upgrade josemendozadev-harness-plugins-skills-public` |
| Copilot CLI | `copilot plugin marketplace update josemendozadev-harness-plugins-skills-public`, then `copilot plugin update ambition@josemendozadev-harness-plugins-skills-public` |
| OpenCode, Antigravity, Cursor | `git pull` in the clone |

## Plugins

| Plugin | What it does |
| --- | --- |
| `ambition` | Rewrites a prompt into a more ambitious one. Best for big, open-ended work. |
| `delusional` | Rewrites a prompt to aim for a result most people think is out of reach, with a floor, a target and a moonshot, each with a check the model can't edit. |

## Add a plugin

```text
plugins/<plugin>/
├── plugin.json                 Agent Plugins 1.0 manifest
└── skills/<skill>/SKILL.md     Agent Skills format
```

1. Copy the shape of `plugins/ambition`. Use lowercase names with hyphens. The skill's `name` must match its folder.
2. List the plugin in `.claude-plugin/marketplace.json`. Claude Code, Codex and Copilot all read that file. Keep its name and description the same as in `plugin.json`.
3. Add it to the table above, then run `./check.sh`, `claude plugin validate .` and `agy plugin validate plugins/<plugin>`. Antigravity's warning about a missing version is expected.

Leave out `version`, so updates follow commits. This repository is public: never commit secrets, personal details or text you may not publish.

Only skills work in all six harnesses. Agents, hooks, commands and MCP servers need different files in each one, so add them only when a plugin needs them, and say here where they work.

## License

[MIT](LICENSE)
