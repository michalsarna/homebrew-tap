cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.2"
  sha256 arm:   "60e980c2c23bb8c297490c4446eeedf5833abaafbe2f987cdf1737e0b4c7f1d4",
         intel: "874d072810ef38ecf9864d235fa29a5e662524982da68fe67af182cc1b40082b"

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
