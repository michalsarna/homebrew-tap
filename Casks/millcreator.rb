cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.5"
  sha256 arm:   "d5134aa1d54878d8a2a14bff4f91691be22a111054fcb4e92117c8c7c705b8ea",
         intel: "cecf7fd285513c496800ea43377766ab0df3de103be7dc230dcd1effcc7ee688"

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
