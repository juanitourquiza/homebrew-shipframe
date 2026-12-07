# Homebrew Tap for ShipFrame

<p align="center"><a href="https://github.com/juanitourquiza/shipframe"><img src="https://raw.githubusercontent.com/juanitourquiza/shipframe/main/docs/assets/brand/shipframe-lockup-universal.svg" alt="ShipFrame — AI coding workflows for teams" width="340"></a></p>

<p align="center"><a href="https://github.com/juanitourquiza/shipframe">ShipFrame on GitHub</a> · <a href="https://shipframe.hackeruna.com/?utm_source=github&utm_medium=tap-readme&utm_campaign=hero#demo">30-second demo</a> · <a href="https://github.com/juanitourquiza/shipframe/blob/main/docs/skills.md">Skills</a> · <a href="https://github.com/juanitourquiza/shipframe/blob/main/CHANGELOG.md">Changelog</a></p>
<p align="center"><a href="https://github.com/juanitourquiza/shipframe/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/juanitourquiza/shipframe?style=social"></a> <a href="https://github.com/juanitourquiza/homebrew-shipframe/actions/workflows/ci.yml"><img alt="Tap CI" src="https://github.com/juanitourquiza/homebrew-shipframe/actions/workflows/ci.yml/badge.svg"></a> <a href="https://github.com/juanitourquiza/shipframe/blob/main/LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-blue"></a></p>

**AI agents write code fast. ShipFrame makes them ship it like a team:** plan
before coding, write the failing test first, review the diff independently, and
show release evidence before anyone says "done".

44 plain-Markdown skills and agent workflows for **Claude Code, Codex CLI,
OpenCode, Hermes, and any AGENTS.md or MCP client** (Cursor, Gemini CLI, GitHub
Copilot, Windsurf, Cline, Claude Desktop, …). Works with GitHub Issues, GitLab,
Jira, Linear, ClickUp, or no tracker. MIT-licensed, no telemetry.

<p align="center"><img src="https://raw.githubusercontent.com/juanitourquiza/shipframe/main/docs/assets/how-it-works-light.svg" alt="How ShipFrame works: refresh context, discover, plan, test first, implement, review, release evidence, PR" width="760"></p>

## Install

```bash
brew tap juanitourquiza/shipframe
brew install shipframe
shipframe install --claude     # or --codex, --opencode, --all
```

Inside a project, for Cursor, Gemini CLI, Copilot, Windsurf, Cline and other
AGENTS.md agents:

```bash
shipframe install --agents
```

If your Homebrew version requires tap trust, run the trust command it prints,
then install again:

```bash
brew trust --formula juanitourquiza/shipframe/shipframe
brew install shipframe
```

The formula installs the toolkit only. Skills and agents are linked into each
tool when you run `shipframe install`.

## Keep it current

```bash
brew upgrade shipframe && shipframe upgrade   # re-links every installed target
shipframe doctor                              # diagnostics; says when a newer version exists
shipframe --version
```

`shipframe doctor` checks npm for a newer release with one anonymous request
(disable with `SHIPFRAME_NO_UPDATE_CHECK=1`).

## Try it

Open your agent in a repository and ask in plain language:

```text
Plan issue #42 and break it into subtasks.
Fix the login bug that returns 500, tests first.
Review my changes before I open the PR.
We're releasing v2.3 today: what evidence do we still need?
```

No repository handy? Clone [shipframe-demo](https://github.com/juanitourquiza/shipframe-demo):
it has real open issues to practice on.

## Other ways to use ShipFrame

| Surface | How |
|---|---|
| Any MCP client (Claude Desktop, Cursor, VS Code, Windsurf, Zed, …) | Add the stdio server `npx -y shipframe@latest mcp` ([setup](https://github.com/juanitourquiza/shipframe/blob/main/docs/mcp.md)) |
| npm / Windows | `npx shipframe install --claude` ([install guide](https://github.com/juanitourquiza/shipframe/blob/main/docs/install.md)) |
| Claude Code plugin | `/plugin install shipframe --marketplace juanitourquiza/shipframe` |
| Hermes Agent | `hermes plugins install shipframe` |
| Herdr | `herdr plugin install juanitourquiza/shipframe/herdr-plugin --yes` |

## Optional extras

- **AI PR/MR reviewer:** `shipframe install --codex --pr-review <provider>` adds a
  CI job that reviews every pull or merge request and keeps one comment updated.
  It cannot push code. Setup and security notes: [PR review guide](https://github.com/juanitourquiza/shipframe/blob/main/docs/pr-review.md).
- **Native Codex roles:** `shipframe install --codex --codex-agents` adds an
  explorer and an independent read-only reviewer.
- **Live library docs:** the optional `live-docs` workflow can use
  [Context MCP](https://github.com/neuledge/context); Homebrew never installs it
  or edits your agent configuration for you.

## About this tap

Every ShipFrame release opens a formula bump pull request here automatically.
Pull requests run the formula style check, strict online audit, livecheck,
source install, and formula smoke test on macOS and Linux.

Issues and feature requests: [juanitourquiza/shipframe/issues](https://github.com/juanitourquiza/shipframe/issues).
