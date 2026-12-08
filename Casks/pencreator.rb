cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.9"
  sha256 arm:   "d23ac13b9803058acab8f96a37db58670b75390c2e76cf7d0186024b5c8da3c4",
         intel: "dde868597e5e2b4ae3a54e15b0ebaf89e3676a9d0b7d7f5f2cd9b8a518215165"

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
