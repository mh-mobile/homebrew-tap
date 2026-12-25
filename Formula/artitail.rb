class Artitail < Formula
  desc "Keep agent-made HTML, videos and slides, and browse them over Tailscale"
  homepage "https://github.com/mh-mobile/artitail"
  url "https://github.com/mh-mobile/artitail/archive/refs/tags/v0.107.13.tar.gz"
  sha256 "507d9982390084e7c944904c743f7de3df00ac5b9d9110e3cffcb3cc071d3a0e"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}")
  end

  def caveats
    <<~EOS
      ArtiTail joins your tailnet as two nodes, artitail and artitail-files.
      The tailnet needs MagicDNS and HTTPS Certificates enabled.

      Start it at login: `brew services start artitail`.
      The first start prints two login URLs (one per node) to
        #{var}/log/artitail.log
      Data and node keys live in ~/Library/Application Support/artitail.
      Optional: `brew install ffmpeg` for video thumbnails rendered on the server.

      Connect an agent:
        claude mcp add --transport http artitail https://artitail.<tailnet>.ts.net/mcp
    EOS
  end

  service do
    run opt_bin/"artitail"
    keep_alive true
    environment_variables PATH: std_service_path_env # finds ffmpeg for video thumbnails
    log_path var/"log/artitail.log"
    error_log_path var/"log/artitail.log"
  end

  test do
    assert_match "artitail v#{version}", shell_output("#{bin}/artitail -version")
  end
end
