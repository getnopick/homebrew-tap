cask "nopick" do
  version "0.1.4"
  sha256 "88f85bf6d5e15fb4fd4127a3fca7cf266984af98b92169b1627b78b6f38e6d98"

  url "https://dl.getnopick.com/releases/NoPick-#{version}.dmg"
  name "NoPick"
  desc "Offline-first native macOS bilingual Pinyin input method with local AI translation"
  homepage "https://getnopick.com/"

  depends_on macos: :tahoe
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
