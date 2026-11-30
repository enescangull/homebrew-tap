cask "padlink" do
  version "1.0.0"
  sha256 "4e7ad54e2afeb909a1946861f1e000c99d4fde612775650938ad78dd86a937d3"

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
