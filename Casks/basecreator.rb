cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.9"
  sha256 arm:   "5fb9cbee4978045f9ee2eb8d260aee25466fa086e48267e367ad6b4aabda9c82",
         intel: "d20f5a147dc05d0821162ce06942f8616c34f5e3ab1fbacbd1ec4383f515ee7c"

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
