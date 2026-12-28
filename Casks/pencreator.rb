cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.5"
  sha256 arm:   "dc78b1d625d31088aed16e249eef289b70117ccb736c6597a4d3bb7c011d468f",
         intel: "1a1c6b2377f194dd91d9ddf255013dba88bdc9279b7edd1dd91df83151e1d988"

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
