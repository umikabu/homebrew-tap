cask "tidybar" do
  version "1.0.1"
  sha256 "f222e2af341888abf1252d9b24c819f8a4a58d3c4bd8cb3364158805478b342d"

  url "https://github.com/umikabu/TidyBar/releases/download/v#{version}/TidyBar-#{version}-arm64.dmg"
  name "TidyBar"
  desc "Menu bar manager that hides icons and opens them in one click"
  homepage "https://umikabu.github.io/TidyBar/"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "TidyBar.app"

  uninstall quit: "com.umikabu.TidyBar"

  zap trash: "~/Library/Preferences/com.umikabu.TidyBar.plist"

  caveats <<~EOS
    TidyBar isn't notarized by Apple yet. If macOS blocks the first launch, allow it under
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
