cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "4.0.3"
  sha256 arm:   "db878185582aab2db4f5be8acbc90fd641d391360555d834a14a6ae6c1118a25",
         intel: "2eea409f272b33e5d7d6e6b2273d2d1721593c0aa9a6a3a51fc369fdbb5ac6db"

  url "https://github.com/michalsarna/baseCreator/releases/download/v#{version}/basecreator-v#{version}-macos-#{arch}.dmg"
  name "BaseCreator"
  desc "Drawing program that writes the project files of the Creator apps"
  homepage "https://github.com/michalsarna/baseCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "BaseCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/basecreator"

  caveats <<~EOS
    BaseCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/BaseCreator.app"
  EOS
end
