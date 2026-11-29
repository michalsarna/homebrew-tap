cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.3"
  sha256 arm:   "a641b2291d0bff1946ddce99c6368b74aa9e10b110d48118777d6be40ea2e85d",
         intel: "5bd255552cfa0a10128de3ddbfe937d80fc6a4763b758af73400b321c72f3074"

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
