cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.5"
  sha256 arm:   "826e2af7bcce81d9c70d1a729f4c1290637a55c4296e9233182a9e358492d029",
         intel: "75334c74f8aeb88c14508f230456b2f793c752ec9f624785e4f48f730cfa478f"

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
