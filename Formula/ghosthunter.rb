class Ghosthunter < Formula
  desc "Search your own Ghost blog from the terminal and get the link"
  homepage "https://github.com/mattbirchler/ghosthunter"
  url "https://github.com/mattbirchler/ghosthunter/releases/download/v1.1.0/ghosthunter-1.1.0.zip"
  sha256 "7314090e4c9c7fcbbe6e8b9512ef384c43cb286be1c1309e4eead2ef5435cd67"
  license "MIT"

  # A universal (Apple silicon and Intel) binary that uses the Keychain and
  # pbcopy, so macOS only. No runtime dependencies: SQLite is built in.
  depends_on :macos

  def install
    bin.install "ghosthunter"
    bin.install_symlink "ghosthunter" => "ght"
  end

  test do
    assert_match "GhostHunter", shell_output("#{bin}/ghosthunter --help")
    assert_match version.to_s, shell_output("#{bin}/ght --version")
  end
end
