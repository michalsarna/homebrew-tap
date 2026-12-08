cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "6292c1b33b1083bc634a513ca61e369569470ead9ba71e25413de067232f164c",
         intel: "f35146d60e6b076c735901a380c7cf12319de8d0087919b43f69cb218b839b7d"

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
