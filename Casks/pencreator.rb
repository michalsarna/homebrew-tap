cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.0"
  sha256 arm:   "a9e6fa26d39e3bdd160ac61a5873a18c77c7d35f3623d16f2573d4a03fa4a58b",
         intel: "065540c6094eb8ef61d28a535d7a10f7231f7cad4ed3007e35f8f5bf32a01a9d"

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
