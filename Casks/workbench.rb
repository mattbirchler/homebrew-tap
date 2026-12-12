cask "workbench" do
  version "0.13,80"
  sha256 "7fa5986109cfb45fd657f8130a86eabc866a9adcf5a18c8489cde7ef1320372d"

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
