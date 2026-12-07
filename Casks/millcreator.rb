cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.7"
  sha256 arm:   "4a20207cd919c70c5642338120b0403c9ce6e86fab3418ab126fa05764715109",
         intel: "e4bdabdcf797aae8dcaf4fc8efef2df0aea0a45cbba8200edda0e4a13ff200ec"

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
