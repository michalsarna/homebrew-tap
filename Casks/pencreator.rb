cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.7"
  sha256 arm:   "eb0bded3d6f26189b4da7c9af431c1e74f3f0ae4883710bdaa0b44d57c8f0285",
         intel: "3f9c6ccde064b238d3fc2054dbc8de42097b3acd2b5136526ea12ee936f923ee"

  url "https://github.com/michalsarna/PenCreator/releases/download/v#{version}/pencreator-v#{version}-macos-#{arch}.dmg"
  name "PenCreator"
  desc "Pen plotter software with pens as layers, plot preview and G-code"
  homepage "https://github.com/michalsarna/PenCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "PenCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/pencreator"

  caveats <<~EOS
    PenCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/PenCreator.app"
  EOS
end
