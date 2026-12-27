cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.4"
  sha256 arm:   "10292c64b2d9b10d59312c4eae13e07687b7670007783c673da63a2d489478e5",
         intel: "3b0032de748d09b3d24fb9253687ec82f8667becfb956ade5c513f8ff5454c13"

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
