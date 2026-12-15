cask "nopick" do
  version "0.1.0"
  sha256 "9c5bd6e328c80658fd752cf7e6f8e4c54fd9a8eadc759adb7228e90edffd251c"

  url "https://dl.getnopick.com/releases/NoPick-#{version}.dmg",
      verified: "dl.getnopick.com/releases/"
  name "NoPick"
  desc "Offline-first native macOS bilingual Pinyin input method with local AI translation"
  homepage "https://getnopick.com/"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "NoPick.app"

  caveats <<~EOS
    Open NoPick from Applications (or run `open -a NoPick`) once to finish
    installing and enabling the NoPick input method in macOS System Settings.
  EOS

  zap trash: [
    "~/Library/Application Support/NoPick",
    "~/Library/Input Methods/NoPickInput.app",
    "~/Library/LaunchAgents/com.getnopick.updater.plist",
    "~/Library/Preferences/com.getnopick.NoPick.plist",
    "~/Library/Preferences/com.getnopick.inputmethod.NoPick.plist",
  ]
end
