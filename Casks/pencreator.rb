cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.4"
  sha256 arm:   "45fbf1c5ad22355ca8acebb681e6f6a75e49ee30a803b1db5bf48daff9a2b06e",
         intel: "0e75ea053291c71de15983ae7dbe41091523457ad2f5bcc7f3ea9a963b90874d"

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
