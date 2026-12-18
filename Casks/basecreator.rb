cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.7.9"
  sha256 arm:   "44328080de01b60efded2070725c7afad525dec723caddb7944f9b849a0c5598",
         intel: "a6f0f4642cf81ed1f2d140f1dcf8ead37b5764fe7a7cfabc6424fd9fdc945c35"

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
