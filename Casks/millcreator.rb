cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "bc137741e0ee74245ce64d1c1e6136095b01f3607338fc4f57b97d519d4fe98e",
         intel: "1cbed98d3cf03bad07450834bfa6e30a713c77bb3eaf49d1f5ac987c7f491acd"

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
