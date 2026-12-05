cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.4"
  sha256 arm:   "cc656c03f5b564a7aa333ebb837c6837b11b86ed1aa3ae74e54182dbe983b560",
         intel: "64b085fb918f056d5cd95ddb64cdafc70919c30a9cb8b287dc70d478da0702f2"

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
