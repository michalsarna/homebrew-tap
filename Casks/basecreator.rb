cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.0.5"
  sha256 arm:   "e470b7d0c7e968bba1ac7e7bdf0f1f9a4998fbc460abb9a4bb8554de7e29142d",
         intel: "e3b3c6849d071e2a4dd8e8ec8331c4000e2745e44ae85f6ae59b6011ffc52adb"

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
