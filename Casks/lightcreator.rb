cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.5"
  sha256 arm:   "1aeef59f8ff8f68c55490b88770efe50c1dd26d23149113c4ba5f4e4a58fd7fa",
         intel: "e0b9f27c8ebdd2908bedd822f1144557f4cecf999990e61cb83b1d8e4717fef2"

  url "https://github.com/michalsarna/LightCreator/releases/download/v#{version}/lightcreator-v#{version}-macos-#{arch}.dmg"
  name "LightCreator"
  desc "Laser engraver and cutter design and control software"
  homepage "https://github.com/michalsarna/LightCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "LightCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/lightcreator"

  caveats <<~EOS
    LightCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/LightCreator.app"
  EOS
end
