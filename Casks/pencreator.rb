cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.6"
  sha256 arm:   "fd761823c9ac45549e6334a07ea0504f3bbf198b725849242e704c166b53096d",
         intel: "7a29d45e6f7d1ba8973b480e236431288a9332dfcdd8cdb25acf9afa55ca16ec"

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
