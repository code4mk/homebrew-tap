class Cctabs < Formula
  desc "Use a different Claude Code account in every terminal tab"
  homepage "https://github.com/code4mk/claude-code-tabs"
  license "MIT"

  # Bottles install without Command Line Tools. Homebrew also uses them on
  # every macOS newer than the one they are named after.
  bottle do
    root_url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "67ee6dc99128e86e2cdf14296bfe644e502a14e24239401dabb970d40d63d481"
    sha256 cellar: :any_skip_relocation, big_sur:       "107b4e7418afa822da6f4408ffb46989aea4eac0015cefe79a7263ac2c856073"
  end

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.3/cctabs-0.1.3-aarch64-apple-darwin.tar.gz"
    sha256 "7c1549dd73abfab0523b3744d3a51851971aeb80abef08ea21dc1e0b89df00dc"
  else
    url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.3/cctabs-0.1.3-x86_64-apple-darwin.tar.gz"
    sha256 "e72ff6f09b21a28ed9c770853d3b99aa5d1511c555eee0bbc10d3cc6eb19c555"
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
