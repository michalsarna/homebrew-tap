cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.8.4"
  sha256 arm:   "b08c772141850cd5bebc10fbf6f31cece84bc976d44e71d0b4a0b21b599d414d",
         intel: "70234d0034361fb295fa939c232effdd6fea26f635ad84b562312f35a9c6da92"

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
