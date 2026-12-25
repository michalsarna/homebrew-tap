cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.9.7"
  sha256 arm:   "a1f239579218c42b8f455413d63fcd00ed88ad48734fa4ef090608bda7987a8c",
         intel: "1e469fe04ea2c1d39fd6edc1ce746aa7f4f7b1d1ffbd473142c0e0858353a8f8"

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
