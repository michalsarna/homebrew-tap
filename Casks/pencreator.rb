cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.1"
  sha256 arm:   "a18bdd9b8e6b772ef770deddadcd81d26c96db184baf7ebd0326f7f62c46047a",
         intel: "f84b9350b636e1f2e2ccfbfc4316cba490ff945c2b2b8da90cb615b883f1bb85"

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
