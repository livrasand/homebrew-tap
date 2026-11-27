class GitGost < Formula
  desc "Git resilient networking client (renamed to git-ups; kept for compatibility)"
  homepage "https://github.com/livrasand/git-ups"
  version "0.1.1"

  # Same binaries as the git-ups formula, kept so `brew install git-gost` still works.
  conflicts_with "git-ups", because: "both formulas install the same binaries"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/livrasand/git-ups/releases/download/v0.1.1/git-ups-darwin-arm64"
      sha256 "5b1916f6d5bf02ff01a44ed2244d5a71ec6ab02e094765f17e96b3c63e281844"
    else
      url "https://github.com/livrasand/git-ups/releases/download/v0.1.1/git-ups-darwin-amd64"
      sha256 "ef7b4e00ade2646c036b1ee940039db97b978c2a732c2859c031e8d420b50d34"
    end
  end

  def install
    bin.install Dir["git-ups-*"].first => "git-gost"
    # `git gost` y `git ups` ejecutan el mismo binario.
    bin.install_symlink bin/"git-gost" => "git-ups"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-gost --version")
  end
end
