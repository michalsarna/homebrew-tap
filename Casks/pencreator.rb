cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.3"
  sha256 arm:   "8c6e1b1af967925f0e51b2c48b38b730a656efdf2e3c07c0febc4501722b1f78",
         intel: "e6af8ed3f854f6461a864e818f8c4661f08a2041e4d1d2f92b7c30b7de2501b2"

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
