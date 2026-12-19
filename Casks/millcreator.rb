cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.5"
  sha256 arm:   "6f7d9ef7a160989f9f375577e2661a89e7376eb9a4b306293abf002a177ca026",
         intel: "3955e62ad0e3ab5f54f2764dbc4a97336f9e2e9639a58083341d4e6266902437"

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
