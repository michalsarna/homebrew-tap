cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.5"
  sha256 arm:   "021faec6bbc616e4fce7a603c4e7f0c81b11902f36b88b20e34df7c5600d3ee0",
         intel: "5bd3503f32cdc4efc2ff795d3d547e211b66ffb18b5aeba561cbd86c4be40a75"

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
