cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.9"
  sha256 arm:   "7288435335f770f3a83719d32ccec41d4ada559c4a54094a5bd3bdba38162e4b",
         intel: "c4faa36df6799404f6f5b0b789b026ddb7e04a1f7d96d2488bce21f0e301593d"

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
