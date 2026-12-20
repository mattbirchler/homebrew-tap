cask "workbench" do
  version "0.18,85"
  sha256 "b8e84287b33c1d87fbe4a285dcb26d00d8bad4ba68a16323080dcabefcff85da"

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
