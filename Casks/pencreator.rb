cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.3"
  sha256 arm:   "fad3186934fbff38f84625c5e16803ea6b624ae681625a769c2715ecc013b81e",
         intel: "30b9116a469381b29ac3e4b0a528e175f2ce4c2df001bf8268bd8dc92ed4f48e"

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
