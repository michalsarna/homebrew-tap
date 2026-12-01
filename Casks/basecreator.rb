cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.1.1"
  sha256 arm:   "39850f3666262f9f060c66baef370a185e1ca58703db282788ba676b4f6f799b",
         intel: "d17a9a8050bc87132a88bcab34ffc890ec21b821d65a5bbb8f2c81a18edd7203"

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
