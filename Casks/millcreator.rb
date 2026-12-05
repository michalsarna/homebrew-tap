cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.3"
  sha256 arm:   "ede5dbaaced402b821bb7c32aabc478076f61ea6da1248002318f7cd622c8db6",
         intel: "2a7e82c2e9447400aa17fe895d46b48fd9a3b265ed17ffbf2b8d98390066fcbf"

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
