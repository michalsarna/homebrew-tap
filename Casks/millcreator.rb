cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.6"
  sha256 arm:   "632bbc7054113cbf5e4721a81f4fa2b6771e1745a6abdcbe260864026c77e5a5",
         intel: "35a6cdcf7aa762823ffe19facd5f0445f194df17400aeb7b479b3332b2ebdb90"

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
