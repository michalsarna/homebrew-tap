cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.1"
  sha256 arm:   "b9b199a310df9702f7f7cfaa1fcd8afcb7523492c714116f620a68768572d73b",
         intel: "167f69e4811710212d84be2725b11afbdb72c45762a27501f92389276b8be14c"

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
