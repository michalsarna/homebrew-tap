cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.3"
  sha256 arm:   "40770fe82b6094549d7efe052e918d65ce278224a56e537dcfe5a3f1f44c6963",
         intel: "f8c8e33cb09c843038cb122f667fdfeb381895ad46b58e4b84fe2987e503ecbb"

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
