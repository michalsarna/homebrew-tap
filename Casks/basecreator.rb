cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.6.3"
  sha256 arm:   "af04651ff04767b42443526f745b9dae7a824e78782ba1bea41566f60ec5594f",
         intel: "5c344c5b45cf50a245281a0f99894755a1e3186b4bae720d5c9a4f4b039bbbbc"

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
