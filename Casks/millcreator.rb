cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.9"
  sha256 arm:   "00b7ff18217a6ef0eef7e7a101d9006dd169b2884d8a0a7b15de5b1dffdf694d",
         intel: "b2510937230176129bae7bf1b5c78e6d91653d58f3d03005506c4610101c8438"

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
