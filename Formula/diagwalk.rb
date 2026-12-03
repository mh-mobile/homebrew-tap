class Diagwalk < Formula
  desc "Read archify diagrams in the terminal, and ask questions where you look"
  homepage "https://github.com/mh-mobile/diagwalk"
  url "https://github.com/mh-mobile/diagwalk/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "98625e36a61a2f75319ffa8a6a8bedf38c8a5f82ad4af53a77043b385a67f34a"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args

    # The skill folder: SKILL.md and beside, with run and target/release/diagwalk
    # pointing at the installed binary, so the paths in SKILL.md work as in a clone.
    pkgshare.install "SKILL.md", "beside"
    (pkgshare/"run").write <<~SH
      #!/bin/sh
      exec "#{opt_bin}/diagwalk" "$@"
    SH
    chmod 0755, pkgshare/"run"
    (pkgshare/"target/release").install_symlink bin/"diagwalk"
  end

  def caveats
    <<~EOS
      diagwalk is a skill for Claude Code and Codex. Link it where they look:
        ln -s #{opt_pkgshare} ~/.claude/skills/diagwalk
        ln -s #{opt_pkgshare} ~/.agents/skills/diagwalk

      It needs archify (and Node.js):
        npx -y skills@latest add https://archify.si --skill archify --agent claude-code --global --copy --yes

      To let the agent see and point at your diagwalk window (MCP):
        claude mcp add --scope user diagwalk -- #{opt_bin}/diagwalk mcp
        codex mcp add diagwalk -- #{opt_bin}/diagwalk mcp
    EOS
  end

  test do
    assert_match "archify", shell_output("#{bin}/diagwalk --help")
    assert_path_exists pkgshare/"SKILL.md"
  end
end
