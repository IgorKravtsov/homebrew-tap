cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "edc9d26ec30704990b1113f3a1409f52801ebe295c419d854d9a7f00e98510a5",
         intel: "25d8284ecc64afed20f6d0375c4c4824b8a3d5636709f847b4ed746917f17082"

  url "https://github.com/IgorKravtsov/better-kumo-app/releases/download/v#{version}/Better-Kumo-Desktop-macOS-#{arch}-#{version}.zip"
  name "Better Kumo Desktop"
  desc "Native Kumospace desktop client"
  homepage "https://github.com/IgorKravtsov/better-kumo-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Kumo.app"
  # Kumo.app/Contents/MacOS/kumo-mcp is not linked onto the PATH: the better-kumo cask already links
  # one, and Homebrew refuses a second; Kumo's Settings sets agents up with the full path.

  uninstall quit: "com.igorkravtsov.kumo"

  zap trash: "~/Library/Application Support/Kumo"

  caveats <<~EOS
    Better Kumo Desktop is not notarized by Apple. The first time, open it from Applications, then allow it in
    System Settings → Privacy & Security → Open Anyway (or right-click it → Open).
  EOS
end
