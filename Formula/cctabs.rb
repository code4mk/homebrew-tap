class Cctabs < Formula
  desc "Use a different Claude Code account in every terminal tab"
  homepage "https://github.com/code4mk/claude-code-tabs"
  license "MIT"

  # Bottles install without Command Line Tools. Homebrew also uses them on
  # every macOS newer than the one they are named after.
  bottle do
    root_url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e47a7149e2e519fb027be18ffbe102239e314e8c4ba220a02af515f67d3e275f"
    sha256 cellar: :any_skip_relocation, big_sur:       "7421f06343a32ac586633c39956bb0d07aef9227dd428cbcd91e320f41cf37f7"
  end

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.1/cctabs-0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "b22ddf347a48b27a4452c8e57eb4f3283c89612377ab038cac281b46cee91131"
  else
    url "https://github.com/code4mk/claude-code-tabs/releases/download/v0.1.1/cctabs-0.1.1-x86_64-apple-darwin.tar.gz"
    sha256 "fc15167b248e1fa15dedcc6f4533493d3b0247ff791425ca041c0582a2789d87"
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
