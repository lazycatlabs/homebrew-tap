cask "trackpad-rotator" do
  version "1.7.0"
  sha256 "3178c356ebf35883f6a656b425dd2ac2c147402c97e4bd94830f3923a7bc21f3"

  url "https://github.com/lazycatlabs/trackpad_rotator/releases/download/v#{version}/TrackpadRotator-#{version}.zip"
  name "Trackpad Rotator"
  desc "Remap pointer, scrolling and swipes for a rotated Magic Trackpad"
  homepage "https://github.com/lazycatlabs/trackpad_rotator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Trackpad Rotator.app"

  uninstall quit: "com.lazycatlabs.trackpadrotator"

  zap trash: [
    "~/Library/Preferences/com.lazycatlabs.trackpadrotator.plist",
    "~/Library/Preferences/lazycatlabs.trackpadrotator.plist",
    "~/Library/Preferences/local.trackpadrotator.plist",
  ]

  caveats <<~EOS
    Trackpad Rotator needs Accessibility and Input Monitoring permission,
    which it asks for on first launch.

    Upgrading from 1.3.0 or earlier: the bundle identifier changed, so grant
    both permissions again and remove the old Trackpad Rotator entries in
    System Settings → Privacy & Security. Your settings carry over.
  EOS
end
