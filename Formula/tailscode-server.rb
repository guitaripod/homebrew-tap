class TailscodeServer < Formula
  desc "Server that runs coding agents on this Mac for Tailscode, over Tailscale"
  homepage "https://github.com/guitaripod/tailscode-server"
  url "https://github.com/guitaripod/tailscode-server/releases/download/1.52.0/tailscode-server-1.52.0-darwin-arm64.tar.gz"
  sha256 "3d1a0a86939d2438ac4ea00282a14c22091a5614f832a35e8f1b8b78f1a2689e"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tailscode-server"
    sign_with_fixed_identity bin/"tailscode-server"
  end

  def sign_with_fixed_identity(binary)
    identifier = "com.guitaripod.tailscode-server"
    system "codesign", "--force", "--sign", "-", "--identifier", identifier,
           "--requirements", "=designated => identifier \"#{identifier}\"", binary
  end

  service do
    run [opt_bin/"tailscode-server"]
    keep_alive true
    log_path var/"log/tailscode-server.log"
    error_log_path var/"log/tailscode-server.log"
  end

  def caveats
    <<~EOS
      Start it with:  brew services start tailscode-server
      Then run:       tailscode-server pair
      to show the code Tailscode scans.

      This formula was called claude-bridge. If that service is running, stop it first:
        brew services stop claude-bridge
      Your chats and settings in ~/.claude-bridge are used as they are.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tailscode-server --version")
  end
end
