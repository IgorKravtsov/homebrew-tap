cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.13"
  sha256 arm:   "8c48108d9c52f9c6a6763ed9deeec26ab7ee67756c7fc8db442d57d21fd5bf68",
         intel: "5f0f5b3b2d7a0065a2dd8cf9d9db17965ca83820033e03d3b936be7c13d8f2a8"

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
