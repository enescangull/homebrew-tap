cask "padlink" do
  version "1.1.0"
  sha256 "649250bdb63108fa8ceff6059132056a4b6723ef536a873013d4df37f38da9a1"

  url "https://github.com/enescangull/padlink/releases/download/v#{version}/PadLink-macOS.zip"
  name "PadLink"
  desc "Use your iPhone as a wireless trackpad"
  homepage "https://github.com/enescangull/padlink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "PadLink.app"

  uninstall quit: "com.padlink.mac"

  zap trash: "~/Library/Preferences/com.padlink.mac.plist"
end
