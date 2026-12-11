cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.1"
  sha256 arm:   "511dd5e1716186312d27c6c6f578a01dc4e93fe52cf8c01202c388d696736d90",
         intel: "1db581f5463af2237c5384f65f2484f3bab2425aea5db86973107c3971913bec"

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
