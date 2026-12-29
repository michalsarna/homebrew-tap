cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.7"
  sha256 arm:   "e4973666780b9b9ee684e70c9142042ea6bcc3bde5dc4981f245767cddd0f8f7",
         intel: "fd76bd308ba4e6c13096eac53a4309ca08c5e4389bd24bc1b93f362336f7d107"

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
