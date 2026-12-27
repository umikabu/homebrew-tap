cask "tidybar" do
  version "1.0.0"
  sha256 "405a3936c545a580ae64757e166519dbe20519da8f2b3978494392cf6c2a7982"

  url "https://github.com/umikabu/TidyBar/releases/download/v#{version}/TidyBar-#{version}-arm64.dmg",
      verified: "github.com/umikabu/TidyBar/"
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
