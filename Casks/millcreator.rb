cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.0"
  sha256 arm:   "17885f5ccbce8457cf9b82da74407d8ec7b3b3c12f863fa4e78eaca53d2a0086",
         intel: "d37ba5bdb9459dcc28088fd0bb5f12b8a76f271fba93b3196161346a313d8983"

  url "https://github.com/michalsarna/MillCreator/releases/download/v#{version}/millcreator-v#{version}-macos-#{arch}.dmg"
  name "MillCreator"
  desc "CNC milling software with toolpaths, 3D view and G-code"
  homepage "https://github.com/michalsarna/MillCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "MillCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/millcreator"

  caveats <<~EOS
    MillCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/MillCreator.app"
  EOS
end
