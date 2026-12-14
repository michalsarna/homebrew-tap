cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.2"
  sha256 arm:   "2c3bc0747fce899c2ea6eaf2ad3d8efe8180f3d71421692ca4737260095d1036",
         intel: "3689a25e6d5d9bb5d16ee64724410f1225e52afe884d389f27f9a072d31f236d"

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
