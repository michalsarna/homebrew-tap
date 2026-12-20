cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.8.8"
  sha256 arm:   "4489497849000cf4183cbcc54e38a2ae8396009008c6aac1f3bf177ab4411e57",
         intel: "d3f5a92397483706156e2a63b7204579ca75f191b63dd19664eb570a11902696"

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
