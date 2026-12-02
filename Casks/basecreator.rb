cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.1"
  sha256 arm:   "285466b04f29f0149c35ff16b793a6d1441d1a447168d8d32770dd901da5c978",
         intel: "724edb3caa25233c367336364a0168681a3e9a9dc9772da6a14b0e40d32e1044"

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
