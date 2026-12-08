cask "workbench" do
  version "0.11.4,76"
  sha256 "7b66fbcf9c4f7a4e4baf72ef9d5f1c441b07cc2fae51ddbe2cf4bee77b74c342"

  url "https://github.com/mattbirchler/workbench/releases/download/v#{version.csv.first}-#{version.csv.second}/Workbench-#{version.csv.first}-#{version.csv.second}.zip"
  name "Workbench"
  desc "Run Claude Code and Codex across all your projects"
  homepage "https://workbenchapp.dev/"

  # The same feed Sparkle reads.
  livecheck do
    url "https://workbenchapp.dev/appcast.xml"
    strategy :sparkle
  end

  # Sparkle keeps installed copies up to date, so brew leaves them alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Workbench.app"

  zap trash: [
    "~/Library/Application Support/Bench",
    "~/Library/Caches/me.birchtree.Bench",
    "~/Library/HTTPStorages/me.birchtree.Bench",
    "~/Library/HTTPStorages/me.birchtree.Bench.binarycookies",
    "~/Library/Preferences/me.birchtree.Bench.plist",
  ]
end
