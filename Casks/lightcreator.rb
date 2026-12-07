cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.7"
  sha256 arm:   "cfd8d68084be3a8da4e41a054744419d495a91967743197f25d70f51649f773a",
         intel: "b90afcd1bc6206d618231c251a93a5168c135d5b21b2ce2ea22c26a2a7d9e0c4"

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
