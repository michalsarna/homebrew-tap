cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.8"
  sha256 arm:   "d70be1bd82afee2b2dae21bdf1dc3c4d9727ec4c7d50a5dcf05ec0b21d1d1810",
         intel: "23bd84bd35e77f4d615e351f5de1b9c926e5d8fce81ec6b603f1fbda3679a209"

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
