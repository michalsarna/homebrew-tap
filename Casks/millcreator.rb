cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.6"
  sha256 arm:   "4e425ddb2bfc04d22e24df1e7f4239b779b5d33fa2e6e3eeec39b6e943b756f1",
         intel: "ac4d01e3b5f1fca91635bb69e265a261e3ab73f0cb3f339b55657a997048798b"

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
