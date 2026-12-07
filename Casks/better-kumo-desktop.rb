cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.32"
  sha256 arm:   "6cf8eaa9ff958daa6ae8e3f74fe6020982915dceeef95d1a416705d27392126e",
         intel: "1ef66a3ce7c63adfe8462d23b89b45978c8f0b2a1d2d0a7cdcbbc628c267db63"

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
