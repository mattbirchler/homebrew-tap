class Birchcast < Formula
  desc "Publish and manage podcasts on a Birchcast server"
  homepage "https://github.com/mattbirchler/birchcast-cli"
  version "0.1.25"

  depends_on :macos

  on_arm do
    url "https://github.com/mattbirchler/birchcast-cli/releases/download/v0.1.25/birchcast-0.1.25-arm64.zip"
    sha256 "53e9115f97b3fac33c5fe57f911f831dabbf47fe880628f3886d945ec183895e"
  end

  on_intel do
    url "https://github.com/mattbirchler/birchcast-cli/releases/download/v0.1.25/birchcast-0.1.25-x86_64.zip"
    sha256 "02cb782e445994e5b5a7fc02eaac5a669d2ba96f20d363a077e58c8f9ec7ae21"
  end

  def install
    bin.install "birchcast"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/birchcast --version").strip
  end
end
