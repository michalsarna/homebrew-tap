cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.1"
  sha256 arm:   "4c000e4d8979a6f54511d14b271dd13d4a9ce6fe98e399ef792228bb2ccecf2f",
         intel: "85457f0b3ece7a832aa988b7654837910b52a017c3b5268e15e086cbefc438f9"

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
