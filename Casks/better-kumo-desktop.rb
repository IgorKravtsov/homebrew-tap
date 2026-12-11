cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.9"
  sha256 arm:   "a5735c64e48a33ed0336b7b76db18d82bb3a08b480bb0be7aa99d48f333ba589",
         intel: "513051c737c96b055aa2826db7a280f05eb95d6831d827d50debae92742a6436"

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
