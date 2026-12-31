class Cctabs < Formula
  desc "Use a different Claude Code account in every terminal tab"
  homepage "https://github.com/code4mk/claude-code-tabs"
  license "MIT"

  # Bottles install without Command Line Tools. Homebrew also uses them on
  # every macOS newer than the one they are named after.
  bottle do
    root_url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1dfc4a99b2d23195092e47f49dc376b7a21b44fb2140345e6d72c07752e74590"
    sha256 cellar: :any_skip_relocation, big_sur:       "b085df57ef199098c4af829ba0ae38debb467016d6e9c63585f1e3e818c29cfc"
  end

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.2/cctabs-0.1.2-aarch64-apple-darwin.tar.gz"
    sha256 "8ea8df65077bbf6d23511bfaf8529b6de0e21ef1b8457f5c31dd09391c977bdb"
  else
    url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.2/cctabs-0.1.2-x86_64-apple-darwin.tar.gz"
    sha256 "10cf9a6a500014ecb011fbf48950e2566845a1a42fbba9228bdf07c8a34e9688"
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
