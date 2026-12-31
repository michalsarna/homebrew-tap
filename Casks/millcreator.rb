cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.0"
  sha256 arm:   "ae5277b397ebcdc07ce0f0ac5c75e2a68a9187d6b4d9f1582dc3654758ec0176",
         intel: "e0a6b2c297d305b57713422382d980f70d88d72e8033b4b6587e3e71b34f3202"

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
