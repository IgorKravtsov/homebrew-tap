cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.18"
  sha256 arm:   "f029f0b2c42893654756a863325c77ef7804e4824b3887f591c808724a56acc1",
         intel: "f0fcf10e7d87e26ea5b8418c0c03eda70808a74e383a1bfcb2e5f79488aa6f09"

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
