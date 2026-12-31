cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.0"
  sha256 arm:   "c2624698a0aee70350e885012a86826de95f5e0da311d8946e20e2aaeecfa472",
         intel: "61bb8f5e1066323052283a0295147b17d36f9ca7b01b4a9ef886240fd9f43980"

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
