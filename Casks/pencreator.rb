cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.2"
  sha256 arm:   "08c74f2d31240b6a2604e333a88a1d343acab55d0a33320c317e6b4c9791dc93",
         intel: "9081a58ebd9d1cb0e3bd818f80389f4156bea8d1190112c06469887396628188"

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
