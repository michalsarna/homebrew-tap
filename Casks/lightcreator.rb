cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.6"
  sha256 arm:   "b14fb85889f0c906f2aeffeae69b8f8fe8ea1f5ddae1eab38e65fce3f4267b5d",
         intel: "c50857ad9ad59c9aa4ee9c60c4f12113c8dad546189ab1f58572445c7215980c"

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
