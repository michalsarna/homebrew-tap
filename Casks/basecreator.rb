cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.9.9"
  sha256 arm:   "0e6e8e11646341577ef31b4ccde3fcbd5d7f106c58d4768f91b9226a2757ca80",
         intel: "fa9a19b6508ff419092c7826277722b283ca21b280c12f09cc36195ba8c259fe"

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
