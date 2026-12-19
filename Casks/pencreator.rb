cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.5"
  sha256 arm:   "d64f23cb4557a590400e54d37e1f31bb96a30286a63457a981920ea3d171100c",
         intel: "1be284f632f91afd4a0c00ce2d0128d7a24a057b3f7afbdd8262110d75e61a62"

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
