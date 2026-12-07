class Shipframe < Formula
  desc "AI coding workflows for teams that plan, prove, and ship"
  homepage "https://shipframe.hackeruna.com/"
  url "https://github.com/juanitourquiza/shipframe/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "dc4f2293ec1fbe64d9cd1eacd4983459e1322fac1a5958148aaf19864011da13"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"
  depends_on "python@3.14"

  resource "readme" do
    url "https://raw.githubusercontent.com/juanitourquiza/shipframe/v1.4.1/README.md"
    sha256 "5f0668322f8d278df350c3178a21cd714faa38dd8a3cb5ec4f12766ca2b5cf7d"
  end

  def install
    libexec.install Dir["*"]
    resource("readme").stage { (libexec/"SHIPFRAME_README.md").write File.read("README.md") }
    libexec.install ".claude-plugin" if File.directory?(".claude-plugin")

    (bin/"shipframe").write <<~BASH
      #!/usr/bin/env bash
      set -euo pipefail

      usage() {
        cat <<'USAGE'
      Usage: shipframe <command> [options]

      Commands:
        install --claude       Install for Claude Code (plugin + shared skills).
        install --openwork     Install physical shared skills for OpenWork Library discovery.
        install --opencode     Install for OpenCode (skills + converted agents + prompt router).
        install --codex        Install for Codex CLI (skills + workflow + optional prompt hook).
        install --codex-agents Install optional native Codex explorer/reviewer roles (use with --codex).
        install --agents       Install for AGENTS.md agents (Cursor, Gemini CLI, Copilot,
                               Windsurf, Cline, ...) in the current project.
        install --all          Install for Claude Code, OpenCode, and Codex.
        install --pr-review   Install optional AI PR review (requires a target + provider).
        install --doctor       Run diagnostics. Use --repo-only for CI-safe checks.
        install --repair       Repair ShipFrame-owned artifacts. Dry-run unless --yes is passed.
        install --uninstall    Remove ShipFrame-owned artifacts. Dry-run unless --yes is passed.
        upgrade                Re-run install for every recorded target (after brew upgrade).
        doctor                 Shortcut for install --doctor.
        uninstall              Shortcut for install --uninstall (dry-run unless --yes).
        version, --version     Print the ShipFrame version.
        star                   Star the ShipFrame GitHub repo (uses your gh login).

      Examples:
        shipframe install --codex
        shipframe install --agents
        shipframe upgrade
        shipframe install --codex --codex-agents
        shipframe install --doctor --repo-only
        shipframe install --doctor
        shipframe install --repair --opencode --yes
        shipframe install --uninstall --all --yes --purge
      USAGE
      }

      case "${1:-}" in
        install)
          shift
          doctor=false
          repo_only=false
          project_dir_set=false
          project_dir="$PWD"
          for arg in "$@"; do
            [ "$arg" = "--doctor" ] && doctor=true
            [ "$arg" = "--repo-only" ] && repo_only=true
            [ "$arg" = "--project-dir" ] && project_dir_set=true
          done
          if [ "$doctor" = true ] && [ "$repo_only" = true ] && [ ! -e "#{libexec}/README.md" ]; then
            source_tmp="$(mktemp -d "${TMPDIR:-/tmp}/shipframe-homebrew-source.XXXXXX")"
            for path in "#{libexec}"/* "#{libexec}"/.claude-plugin; do
              [ -e "$path" ] || continue
              name="$(basename "$path")"
              [ "$name" = "README.md" ] && continue
              if [ -d "$path" ]; then
                cp -R "$path" "$source_tmp/$name"
              else
                ln -s "$path" "$source_tmp/$name"
              fi
            done
            ln -s "#{libexec}/SHIPFRAME_README.md" "$source_tmp/README.md"
            "$source_tmp/install.sh" "$@"
            exit $?
          fi
          if [ "$project_dir_set" = false ]; then
            set -- --project-dir "$project_dir" "$@"
          fi
          SHIPFRAME_SOURCE_DIR="#{opt_libexec}" exec "#{opt_libexec}/install.sh" "$@"
          ;;
        upgrade|doctor|uninstall)
          cmd="$1"
          shift
          case "$cmd" in
            upgrade) exec "$0" install upgrade "$@" ;;
            doctor) exec "$0" install --doctor "$@" ;;
            uninstall) exec "$0" install --uninstall "$@" ;;
          esac
          ;;
        version|--version|-V)
          echo "shipframe #{version}"
          ;;
        star)
          SHIPFRAME_SOURCE_DIR="#{opt_libexec}" exec "#{opt_libexec}/install.sh" --star
          ;;
        -h|--help|help|"")
          usage
          ;;
        *)
          echo "Unknown command: $1" >&2
          usage >&2
          exit 1
          ;;
      esac
    BASH
  end

  def caveats
    <<~EOS
      Next step: connect ShipFrame to your agent, for example:

        shipframe install --claude     # or --codex, --opencode, --all

      After `brew upgrade shipframe`, run `shipframe upgrade` so every
      installed agent target follows the new version.

      If ShipFrame saves you time, star it on GitHub:

        shipframe star

      or visit https://github.com/juanitourquiza/shipframe
    EOS
  end

  test do
    assert_match "Usage: shipframe", shell_output("#{bin}/shipframe --help")
    assert_match "shipframe #{version}", shell_output("#{bin}/shipframe --version")
    assert_match "--agents", shell_output("#{bin}/shipframe install --help")
    assert_match "--doctor", shell_output("#{bin}/shipframe install --help")
    assert_match "--codex-agents", shell_output("#{bin}/shipframe install --help")
    assert_match "--pr-review", shell_output("#{bin}/shipframe install --help")
    assert_match "--star", shell_output("#{bin}/shipframe install --help")
    assert_match "--no-star-ask", shell_output("#{bin}/shipframe install --help")
    assert_match "Star the ShipFrame GitHub repo", shell_output("#{bin}/shipframe --help")
    assert_match "Doctor summary:", shell_output("#{bin}/shipframe install --doctor --repo-only")

    home = testpath/"home"
    with_env("HOME" => home.to_s, "XDG_STATE_HOME" => (testpath/"state").to_s) do
      shell_output("#{bin}/shipframe install --openwork")
      skill = home/".claude/skills/code-review"
      assert_predicate skill, :directory?
      assert_path_exists skill/"SKILL.md"
      assert_path_exists skill/".shipframe-openwork.json"
      shell_output("#{bin}/shipframe install --uninstall --openwork --yes")
      refute_path_exists skill
    end

    # The wrapper must keep project artifacts out of Homebrew's read-only libexec.
    assert_path_exists libexec/"scripts/sf_pr_review.py"
  end
end
