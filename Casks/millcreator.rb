cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.0"
  sha256 arm:   "c67c660867837e9a9816ee004960cfcd03ffe44bea480a833638bf2bdcb390a0",
         intel: "2a693d030ade433a578e3a016286a0cdf38761dafd4527392181e312e5235431"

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
