cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "ae0769be6791667a1bcf0408fae6f219d5ee2740f55e99b41e83da3261bdf8cd",
         intel: "dfaf36f642cd2f10054f3fa29586c825713923a09f348deaa1e2e1e849c2f381"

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
