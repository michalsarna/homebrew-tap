cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.1"
  sha256 arm:   "3c2f2c68c082fd36f04ce628c98642d8e8d9f2441a2d02d8e0df19021e025dc0",
         intel: "326964ea3962dd918b2362d5d2dc6d6cf76ae3f51eb9fd817282da114882f815"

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
