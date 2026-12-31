class Cctabs < Formula
  desc "Use a different Claude Code account in every terminal tab"
  homepage "https://github.com/code4mk/claude-code-tabs"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.0/cctabs-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "883a643dbab0f5ef72facd92117cf6daa0d586ea27bd9b1ada45ce88157b13c2"
    end

    on_intel do
      url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.0/cctabs-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b83e3e37d1d2ea30e85d00dbdc1d59e7b352825e7dda992c57ee1d47df1a244e"
    end
  end

  def install
    bin.install "cctabs"
  end

  def caveats
    <<~EOS
      To finish, run this and then open a new tab:
        cctabs setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctabs --version")
  end
end
