cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.1"
  sha256 arm:   "74908cf53d762dca4878e4c1fe951410f8af15a9980387864df4e16dbfa9a053",
         intel: "a34fa17d8535e7a0e8608e392930b20563256148ed2d1c6932690f7f4ce1f772"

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
