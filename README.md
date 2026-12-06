# Homebrew Tap for ShipFrame

<p align="center"><a href="https://shipframe.hackeruna.com/"><img src="https://shipframe.hackeruna.com/brand/shipframe-lockup.svg" alt="ShipFrame — AI coding workflows for teams" width="308"></a></p>

<p align="center"><a href="https://shipframe.hackeruna.com/#install">Install with Homebrew</a> · <a href="https://shipframe.hackeruna.com/#demo">Watch the 30-second demo</a> · <a href="https://github.com/juanitourquiza/shipframe">Visit & star on GitHub</a> · <a href="https://github.com/juanitourquiza/shipframe/blob/main/LICENSE">MIT License</a> · <a href="https://github.com/juanitourquiza/shipframe/security">Security</a> · <a href="https://github.com/juanitourquiza/shipframe/blob/main/CONTRIBUTING.md">Contributing</a></p>

Install ShipFrame on macOS or Linux with Homebrew:

```bash
brew tap juanitourquiza/shipframe
brew install shipframe
shipframe install --codex

# Optional native Codex delegation roles (explorer + independent reviewer)
shipframe install --codex --codex-agents
```

If your Homebrew version requires tap trust, run the exact trust command it
prints, then install again:

```bash
brew trust --formula juanitourquiza/shipframe/shipframe
brew install shipframe
```

Pull requests run the formula style check, strict online audit, release livecheck, source install, and formula smoke test on macOS and Linux.

## Optional: AI PR/MR reviewer

Add an automatic gatekeeper review to the repository where you run the installer.
ShipFrame detects GitHub Actions vs GitLab CI from the repo's `origin`, then
reviews each pull/merge request and keeps one comment updated on later pushes.
This is a major step beyond local code review: the ShipFrame review policy now
runs continuously where the team already collaborates, without giving the job
permission to push code.

### Step by step

1. Open a terminal at the root of your GitHub or GitLab repository. If the
   remote host is self-hosted or ambiguous, pass `--pr-review-platform`.
2. Run the install command for your coding agent and choose an AI API provider:

```bash
shipframe install --codex --pr-review nan-builders
# Choose another AI API: claude | openai | custom
# Use --claude, --openwork, --opencode, or --all instead of --codex when needed.
# Change the suggested model when desired:
shipframe install --codex --pr-review nan-builders --pr-review-model glm5.3
```

3. Add `SF_REVIEW_API_KEY` in repository CI secrets/variables. On GitLab also
   create `SF_REVIEW_GITLAB_TOKEN` (project access token with `api` scope and
   permission to create MR notes) as a masked CI/CD variable. Configure custom
   AI endpoints with `SF_REVIEW_BASE_URL` and `SF_REVIEW_MODEL` at installation.
4. Commit the generated workflow and open a same-repository PR/MR. Forks are
   skipped; the review posts/updates one comment and cannot push code. GitLab
   pipelines use source-branch CI config, so only enable the token for trusted
   contributors and protect it where the branch policy permits.

NaN Builders uses `glm5.3-flash` by default; premium users can choose `glm5.3`.
Other providers use a suggested model that can be overridden with
`--pr-review-model <model-id>`. For the complete setup, security notes, and
self-hosted provider override, see the [core setup guide](https://github.com/juanitourquiza/shipframe#ai-prmr-reviewer-opt-in).

## Optional: Herdr plugin

Homebrew installs the base ShipFrame toolkit only. Install the Herdr surface separately:

```bash
herdr plugin install juanitourquiza/shipframe/herdr-plugin --yes
```

Docs: https://github.com/juanitourquiza/shipframe#herdr-local-workflow-plugin

## Optional: concise agent responses with Caveman

Homebrew installs ShipFrame only. If you want shorter internal agent responses,
add Caveman separately:

```bash
npx skills add JuliusBrussee/caveman
```

Caveman is opt-in: activate it with `/caveman` when concise responses help, and
return to normal wording with `normal mode` for release evidence, customer copy,
security work, or destructive actions.

## Usage

```bash
shipframe install --claude
shipframe install --openwork
shipframe install --opencode
shipframe install --codex
shipframe install --agents   # Cursor, Gemini CLI, Copilot, Windsurf, Cline, ... (run in your project)
shipframe install --all
```

ShipFrame v0.8.1 adds opt-in native Codex subagent roles for exploration and independent read-only review. ShipFrame v0.8.0 added opt-in Git-backed project memory with an explicit, reviewed
Draft PR flow; Engram remains optional. It also includes the OpenWork Library-
compatible physical skill copies introduced in v0.7.4 and exposes installer
maintenance commands through the same wrapper:

```bash
shipframe --version
shipframe upgrade            # after `brew upgrade shipframe`: re-link every installed target
shipframe doctor             # same as install --doctor
shipframe install --doctor --repo-only
shipframe install --doctor
shipframe install --repair --opencode --yes
shipframe install --uninstall --all --yes --purge
```

For OpenWork, `shipframe install --openwork` copies the shared skill catalog into
`~/.claude/skills` as managed physical folders because OpenWork Library does not
index symlinks. Restart or refresh OpenWork after installation; it lists skills
individually, rather than as a single `shipframe` item. Modified or unmanaged
folders are preserved. The Homebrew formula installs the toolkit; these
per-tool skill copies are created only when you run the installer.

## Optional: cross-host prompt fast path

ShipFrame v0.7.2 adds CI validation for skill and agent metadata contracts and formalizes the QA `small` path as reduced test depth only; it never skips final review. It also includes the bilingual preventive security-hardening workflow, evidence-based security review, optional technology packs, and the advisory prompt fast path. These are workflow/review guides, not installed libraries. Explicit user direction takes precedence. Codex hooks require user trust, and OpenCode plugin registration stays under your control.

## Optional: Live Docs with Context MCP

ShipFrame recommends Context MCP when you want versioned local library docs for the optional `live-docs` workflow. ShipFrame works without it; Homebrew installs only ShipFrame and never runs npm or edits Claude Code, Codex CLI, or OpenCode configuration for you.

```bash
npm install -g @neuledge/context
claude mcp add context -- context serve
codex mcp add context -- context serve
# OpenCode v2: add command ["context", "serve"] under mcp.servers.context in ~/.config/opencode/opencode.json
shipframe install --doctor
```
