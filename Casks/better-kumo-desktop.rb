cask "better-kumo-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "386877712d0aa6cf175241a1fac0d58a41ead8e38428b18734a448bd1334fc85",
         intel: "48f714ab9ca982ec57ee6d1c0be756a7ffb3099b8cb21f0b7cb5c1faa2a66437"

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
