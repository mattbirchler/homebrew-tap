cask "days-since" do
  version "1.0,12"
  sha256 "e30280ebc805ec8fa5bd8d84f7a2a8d864bb10e59f0fa196a61e7c2da694ed54"

  url "https://github.com/mattbirchler/DaysSince-releases/releases/download/mac-v#{version.csv.first}-#{version.csv.second}/DaysSince-#{version.csv.first}-#{version.csv.second}.zip"
  name "Days Since"
  desc "Count the days since you last did something"
  homepage "https://github.com/mattbirchler/DaysSince-releases"

  # The same feed Sparkle reads.
  livecheck do
    url "https://raw.githubusercontent.com/mattbirchler/DaysSince-releases/main/appcast.xml"
    strategy :sparkle
  end

  # Sparkle keeps installed copies up to date, so brew leaves them alone.
  auto_updates true
  depends_on macos: :tahoe

  app "Days Since.app"
  # The command line tool for scripts and agents. It is a script inside the app that follows
  # this link back to the app, so it keeps working across Sparkle updates.
  binary "#{appdir}/Days Since.app/Contents/Resources/dayssince"

  zap trash: [
    "~/Library/Application Scripts/group.me.birchtree.DaysSince",
    "~/Library/Application Scripts/me.birchtree.DaysSince",
    "~/Library/Application Scripts/me.birchtree.DaysSince.Widgets",
    "~/Library/Containers/me.birchtree.DaysSince",
    "~/Library/Containers/me.birchtree.DaysSince.Widgets",
    "~/Library/Group Containers/group.me.birchtree.DaysSince",
  ]
end
