cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.7.8"
  sha256 arm:   "91457629cb2bc3542752ffbd0c67883cf5acf2b590849ad6d97677dd911afc71",
         intel: "aa8fa926650141ad4fa2e219cb9fa95ae7afad1d53332bbbf9861d18b853a436"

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
