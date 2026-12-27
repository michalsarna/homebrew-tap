cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.3"
  sha256 arm:   "143c4bcc89f2466ca7f3f6c150c5ba479a5c623c84ad8f88073f877799f6cacf",
         intel: "542b98e29434907b799f4bb58e58e9333edf73696cc9079ea1a50a7830605630"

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
