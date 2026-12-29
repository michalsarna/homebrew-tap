cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.7"
  sha256 arm:   "429ce6d5ca3bc3d52ffbd5cb021f9aee6ca4e123674bcad011f23e143c234eb8",
         intel: "b347a053b94b9ce67216492abe4f89c67e118b201aa2086d0da4a996286650e3"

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
