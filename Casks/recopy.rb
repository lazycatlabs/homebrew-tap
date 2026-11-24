cask "recopy" do
  version "0.15.0"
  sha256 "b2acfab42c55068349e7f788f635cf30687a8965425410e0c8a7e970f6a23ece"

  url "https://github.com/lazycatlabs/recopy/releases/download/v#{version}/ReCopy-#{version}.zip"
  name "ReCopy"
  desc "Clipboard history for text, links, colours, images and files"
  homepage "https://github.com/lazycatlabs/recopy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "ReCopy.app"

  uninstall quit: "com.lazycatlabs.recopy"

  zap trash: "~/Library/Preferences/com.lazycatlabs.recopy.plist"

  caveats <<~EOS
    To paste straight into other apps it needs Accessibility permission,
    which it asks for the first time you paste.
  EOS
end
