cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.7"
  sha256 arm:   "7083e0bb9bf5f6396c8569d42fb14872b76af2ed87247ba924d18b293b8e2411",
         intel: "d4d3c5b23a43be8ed0ec8977609cf74afb580b325a2ce018b21a931586a0b826"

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
