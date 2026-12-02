cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.0"
  sha256 arm:   "80fd8e07a997abbe5136e857f21d7e75d9b2a0c69c6b55ac81e48b77deefaa20",
         intel: "046687ab68a16344140a3d212788a4e6a7ca63aa4860b75d28cacd8c69ba9e6e"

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
