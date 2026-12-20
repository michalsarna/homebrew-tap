cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.8"
  sha256 arm:   "7d2db584090c1c47b6ffa23291db9138fc9f5a06f0d39da400bf211311634f9d",
         intel: "642d1b0ca63029b257ae6d6c2fb1e7c42ee5a549323a99ca67cc8715b7c501ac"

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
