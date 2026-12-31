cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.6.1"
  sha256 arm:   "9096f12bd9c579f47d1b0d4861cf68dc8fcd0df22c3a3279ab1cb5696a1770cb",
         intel: "1586353157785a3a8cbab561d608a8a8a26d04c3e451b9a19c9a0a77f9a9cfb0"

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
