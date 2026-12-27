cask "aistatsbar" do
  version "1.1.0"
  sha256 "402a75584c3c32cea14cb6993053a84811355b981d2125b17dbc0b9fb65e0c23"

  url "https://github.com/umikabu/AIStatsBar/releases/download/v#{version}/AIStatsBar-#{version}-arm64.dmg"
  name "AIStatsBar"
  desc "Menu bar monitor for AI provider limits, context and costs"
  homepage "https://github.com/umikabu/AIStatsBar"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AIStatsBar.app"
  binary "#{appdir}/AIStatsBar.app/Contents/MacOS/aistatsbar-cli"

  uninstall quit: "com.umikabu.aistatsbar"

  zap trash: [
    "~/Library/Application Support/AIStatsBar",
    "~/Library/Caches/com.umikabu.aistatsbar",
    "~/Library/Preferences/com.umikabu.aistatsbar.plist",
  ]

  caveats <<~EOS
    AIStatsBar isn't notarized by Apple yet. If macOS blocks the first launch, allow it under
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
