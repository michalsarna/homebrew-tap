cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.4"
  sha256 arm:   "17eca515edfb2f51f912334e4bcc239375d56fb3c538f84175bb06a1a6124822",
         intel: "bd5a7b8522e895b774e9d6180acbf4f74e8e5d279aca62ff847e6e4d1cab4f22"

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
