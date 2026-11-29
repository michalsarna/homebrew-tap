cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.0.6"
  sha256 arm:   "abe1f923993d2489ca8b1b70de3db023b38163698a0150e4d776523d174c81eb",
         intel: "31ac6a865772f9c8ceec18a46c8bf8f37824d1dc75b9a782a57def454f704c6e"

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
