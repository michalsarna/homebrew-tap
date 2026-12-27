cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.4"
  sha256 arm:   "ef80471d3ec648fc7206493fd7c687ff217b1067278df534ae4f80fd9bbd4df9",
         intel: "4685cff3ae407c956c3ee434abf634222b606251ce102eda69fd3769e40593a7"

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
