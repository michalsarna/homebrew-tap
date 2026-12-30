cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.9"
  sha256 arm:   "ad61cacd0109087d9c21e1398891e72432dd436d143e9c00933caafabf569d82",
         intel: "9fdc639892ebe98390baee7bf136e705b8d3f20cd5bd750d18c3aa2baef73c8b"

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
