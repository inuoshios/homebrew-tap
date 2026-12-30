cask "whyfy" do
  version "1.0.1"
  sha256 "7f2c8b765d21a9494fdb3809dd99ec145d1b30c2051ab5dc9bdef9e15ca3a123"

  url "https://github.com/inuoshios/whyfy/releases/download/v#{version}/Whyfy-#{version}-macos-arm64.dmg"
  name "Whyfy"
  desc "Menu bar Wi-Fi switcher that moves to stronger saved networks"
  homepage "https://github.com/inuoshios/whyfy"

  livecheck do
    url "https://github.com/inuoshios/whyfy/releases/latest"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Whyfy.app"
  binary "#{appdir}/Whyfy.app/Contents/MacOS/whyfy"

  # Builds are currently signed with a local certificate and are not notarized.
  # Remove the quarantine flag so the first launch works after a brew install.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Whyfy.app"]
  end

  uninstall quit: "com.whyfy.menubar"

  zap trash: [
    "~/.config/whyfy",
    "~/.whyfy.json",
    "~/Library/Application Support/Whyfy",
    "~/Library/Logs/Whyfy",
    "~/Library/Preferences/com.whyfy.menubar.plist",
    "~/Library/Saved Application State/com.whyfy.menubar.savedState",
  ]
end
