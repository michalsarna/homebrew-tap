cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "4.0.4"
  sha256 arm:   "f238ed8a3184260538010b32c477f2657d6592dcaa4ecc2055595982f28bb12f",
         intel: "ebb17fbf2e24436800e303cc6c292f079c7327365097569d697e772fa1d8ede6"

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
