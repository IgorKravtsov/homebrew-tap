cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.8"
  sha256 arm:   "0753642034b84db8cc4e1634ca0b8fae7293aabce2817565d2611652149e8e29",
         intel: "6ed658f00859eda3f866dfd4a67b699ea35eb28902031be71aa8b5c256e9ccd0"

  url "https://github.com/IgorKravtsov/better-kumo-app/releases/download/v#{version}/Better-Kumo-Desktop-macOS-#{arch}-#{version}.zip"
  name "Better Kumo Desktop"
  desc "Native Kumospace desktop client"
  homepage "https://github.com/IgorKravtsov/better-kumo-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  # Finder shows the file's name; the zip keeps Kumo.app for Kumos up to 0.3.6 to update from.
  app "Kumo.app", target: "Better Kumo Desktop.app"
  # The app's Contents/MacOS/kumo-mcp is not linked onto the PATH: the better-kumo cask already links
  # one, and Homebrew refuses a second; Kumo's Settings sets agents up with the full path.

  uninstall quit: "com.igorkravtsov.kumo"

  zap trash: "~/Library/Application Support/Kumo"

  caveats <<~EOS
    Better Kumo Desktop is not notarized by Apple. The first time, open it from Applications, then allow it in
    System Settings → Privacy & Security → Open Anyway (or right-click it → Open).
  EOS
end
