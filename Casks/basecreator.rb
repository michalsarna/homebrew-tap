cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.3"
  sha256 arm:   "708e483aff7407a92cbd9375970e7569ca7c69ce851c2662e1e2b1c02335d636",
         intel: "aaff65764f652fed72efd74f1fe147ec1324857d33ae5b37f60b250b6ee6a23b"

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
