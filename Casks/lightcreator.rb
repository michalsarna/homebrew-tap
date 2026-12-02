cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.0"
  sha256 arm:   "2d2cd416dc6174a18745edf13e16c17245984c52dc29461342d4bfa07cec4134",
         intel: "ba2513cb0e3028dbf03481c636224d718c8db92164bed95ae854e43667db2276"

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
