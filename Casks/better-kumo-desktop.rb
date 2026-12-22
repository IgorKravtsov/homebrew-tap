cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.17"
  sha256 arm:   "9acecb1aefa2ae6b28528a9089b0a76437df2f59fb1ab09ee1a5bf31f3f69d94",
         intel: "770e970db83fd0440578fb5343fd1b3b925ad8737bb58099e61fb37626f7dc3e"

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
