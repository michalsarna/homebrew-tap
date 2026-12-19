cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.5"
  sha256 arm:   "7fc6d35930a3641511208284fcfad559c12adf54229a04fd3eca22ff68537030",
         intel: "55885b7cf7ee9e64cf8e4554a4b25ea929a1966b15e1a2bf0d0c66c182a3c10f"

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
