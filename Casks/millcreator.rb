cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.4"
  sha256 arm:   "c056f2fc634e6d2436dd8a715ae7046eda6d38acd1dcfc00bfb6f89615ef16c2",
         intel: "4039116a5659fd56e42fbbed3a6b0142604f19c00c2549586dbe3c7b2c287337"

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
