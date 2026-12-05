cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.7"
  sha256 arm:   "4983920addcd3459b042810741cf149e041b8b2b91e5172182d40e0c8e64ccaf",
         intel: "a53174a4025c3a066a95b8a24ec440ddf70e8e84aeb09bd1c4382c5c07f11749"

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
