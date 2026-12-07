cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.6"
  sha256 arm:   "c4199bc9576c463639cf059130078ed77d14b884187c9320557dc8b27cd4696a",
         intel: "7d8d20eaac6a4bd6c65befbe01dce8e00b31cea135004f2ba41df4953d94cf12"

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
