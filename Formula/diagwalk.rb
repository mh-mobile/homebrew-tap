class Diagwalk < Formula
  desc "Read archify diagrams in the terminal, and ask questions where you look"
  homepage "https://github.com/mh-mobile/diagwalk"
  url "https://github.com/mh-mobile/diagwalk/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "b2f61fd7b917571aa4dd24dc92f2f0fdc136059f8f91e19e5fdbad5f9060cf21"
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
      diagwalk is a skill for Claude Code and Codex, and needs archify (and Node.js).
      To see what is still missing, run:
        diagwalk doctor
      It changes nothing, and prints the line that fixes each missing step
      (archify, the skill links, the MCP registrations).
    EOS
  end

  test do
    assert_match "archify", shell_output("#{bin}/diagwalk --help")
    assert_path_exists pkgshare/"SKILL.md"
  end
end
