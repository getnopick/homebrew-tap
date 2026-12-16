cask "nopick" do
  version "0.1.3"
  sha256 "9ba22d91cd770ea1421e8111a12e257046d997c66d16caf68e693f28399d1c2d"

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
