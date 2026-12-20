cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.7"
  sha256 arm:   "64441bbcf966b4fdfc46baaa19e22e284a1115dacf735331211d8d0cf802096c",
         intel: "44f1d6b39b95a353eb33dd917515cc7e72308cc2c67aef44f4afddd0249dced8"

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
