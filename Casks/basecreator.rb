cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.9.4"
  sha256 arm:   "6d99353d1fa6efc6734c40c84a6dd086a415c670aa4b70c3992cd8a328820d7e",
         intel: "83e054d22afcef9ce3759febeb9bf77d7be1a29db67c60aea5d9da5962279a9b"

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
