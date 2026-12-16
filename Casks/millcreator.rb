cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.3"
  sha256 arm:   "885da3ada69dd55dc3e0830607bfcb6a012a16c2eb4f0d339898b5fb9e47ab70",
         intel: "9d3cf434d97d7da19ad9d29b937d1f85fa2cbc89cd46db1ee864525c66b32402"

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
