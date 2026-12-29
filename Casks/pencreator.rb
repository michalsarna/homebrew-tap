cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.8"
  sha256 arm:   "08f87e8786f20aeb9d75e10fe4983749256f31f669053f74cc8ba4d2f504a5fc",
         intel: "923df71b35ea795563427af4a7124ddce35a455f86a9a4f8a5b655e3e6a56382"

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
