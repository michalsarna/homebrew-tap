cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.3"
  sha256 arm:   "5fc9c794ab13db5e69cd7f459011b476e56173bac1c1a3b4e9c9474b53209d6e",
         intel: "7a8cdb6f0f027f8bbced63d3fbb91b4ffcd77758d5800002c96da75f6f60d11e"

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
