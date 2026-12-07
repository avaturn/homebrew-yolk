cask "yolk" do
  version "0.2.48"
  sha256 "685b24645f34066983685fad2452d072132176b1a344bb529e7cc831e585fd69"

  url "https://downloads.yolk.coach/production/#{version}/Yolk_#{version}_universal.dmg"
  name "Yolk"
  desc "Real-time call coaching for sales reps"
  homepage "https://yolk.coach/"

  livecheck do
    url "https://downloads.yolk.coach/production/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # Without auto_updates Homebrew treats an install that upgraded itself
  # through Tauri's updater as outdated and reinstalls over it. The Sonoma
  # floor is Core Audio process taps, which system audio capture needs.
  auto_updates true
  depends_on macos: :sonoma

  app "Yolk.app"

  # The launchctl label is the product name, not the bundle identifier:
  # tauri-plugin-autostart defaults its app name to `package_info().name`
  # and writes ~/Library/LaunchAgents/Yolk.plist with Label `Yolk`.
  uninstall launchctl: "Yolk",
            quit:      "com.yolk.yolk-desktop"

  zap trash: [
    "~/Library/Application Support/com.yolk.yolk-desktop",
    "~/Library/Caches/com.yolk.yolk-desktop",
    "~/Library/HTTPStorages/com.yolk.yolk-desktop",
    "~/Library/LaunchAgents/Yolk.plist",
    "~/Library/Logs/com.yolk.yolk-desktop",
    "~/Library/Preferences/com.yolk.yolk-desktop.plist",
    "~/Library/Saved Application State/com.yolk.yolk-desktop.savedState",
    "~/Library/WebKit/com.yolk.yolk-desktop",
  ]
end
