cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.4"
  sha256 arm:   "5d0468e6265df9ac6d3b343fab546fe07b08f3d2aac1deb859579b8377788adc",
         intel: "3c4ec829cb2e25cce5c5eb9a6294f284a66b5330fdc082e5a104b47e45c48efa"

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
