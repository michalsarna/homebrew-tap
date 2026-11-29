cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.3"
  sha256 arm:   "1e39b8643d826da3b1886718cb0b058f04887e8c7c1b44db30ab633ac8611f24",
         intel: "692fe0bb008fefcc9bdac00251a1d3fa97dfc82d6ad60ff7b30b2e64cb0d0da5"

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
