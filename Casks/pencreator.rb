cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.6"
  sha256 arm:   "b1c7079386fd1412ca613cd888ee0e031669698d5de6eca7d5f241bf1c21e8ca",
         intel: "d905b33c8e62ba31f8d26e9b7cc58fc767a019f6435bef3c20bb631e7052c0af"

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
