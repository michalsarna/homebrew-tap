cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.9"
  sha256 arm:   "a26be1d2b59e57d25ea680c00207c0aef9fc89eddbdebab3c3df9a6bfff95daf",
         intel: "45d25a4b5c8ba90267b381a9ee6122875016282b3d88f795a414b6f36f82c1df"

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
