class Birchcast < Formula
  desc "Publish and manage podcasts on a Birchcast server"
  homepage "https://github.com/mattbirchler/birchcast-cli"
  version "0.1.55"

  depends_on :macos

  on_arm do
    url "https://github.com/mattbirchler/birchcast-cli/releases/download/v0.1.55/birchcast-0.1.55-arm64.zip"
    sha256 "0582a2ec0bcd7c0e0a81e9dfeef3dd0265ce33183eee2689b7d28d1300696ff5"
  end

  on_intel do
    url "https://github.com/mattbirchler/birchcast-cli/releases/download/v0.1.55/birchcast-0.1.55-x86_64.zip"
    sha256 "f37bb38ae9fa0b1901fee0eefe21fc5b482e7b928d90b80082c8c389cf8a1531"
  end

  def install
    bin.install "birchcast"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/birchcast --version").strip
  end
end
