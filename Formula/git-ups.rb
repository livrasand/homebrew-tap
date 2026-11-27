class GitUps < Formula
  desc "Git resilient networking client"
  homepage "https://github.com/livrasand/git-ups"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/livrasand/git-ups/releases/download/v0.2.0/git-ups-darwin-arm64"
      sha256 "0476396d7ff18f4c09efeca34a0181dfa39134ed78c86e380eb6c8a8711d6a20"
    else
      url "https://github.com/livrasand/git-ups/releases/download/v0.2.0/git-ups-darwin-amd64"
      sha256 "50a96df87d1cd40d71cc6e64d603962b6c9dd999782de2f74351ae555333289a"
    end
  end

  def install
    bin.install Dir["git-ups-*"].first => "git-gost"
    # comandos `git gost` y `git ups`
    bin.install_symlink bin/"git-gost" => "git-ups"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-gost --version")
  end
end
