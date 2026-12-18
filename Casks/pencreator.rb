cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.4"
  sha256 arm:   "399013d585bcd95da1ec1ab5283b994f409c808247b2aba08b56457ffeb0cac9",
         intel: "d7dcbbe2e38f77ea3f321f557cbdf25d0bc933ee2ec3c3dcf5fd47ed8e216b1d"

  url "https://github.com/michalsarna/PenCreator/releases/download/v#{version}/pencreator-v#{version}-macos-#{arch}.dmg"
  name "PenCreator"
  desc "Pen plotter software with pens as layers, plot preview and G-code"
  homepage "https://github.com/michalsarna/PenCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "PenCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/pencreator"

  caveats <<~EOS
    PenCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/PenCreator.app"
  EOS
end
