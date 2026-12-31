cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "4.0.8"
  sha256 arm:   "0eb9f409e794b2c4a2930779f0a70d8b9057f81268f6fd2f06be336cb9ed8276",
         intel: "7ef6e5009b55a46c07a2577c91613538a142f51beda9de4881811cca417f0b55"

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
