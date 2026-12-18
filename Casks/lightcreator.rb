cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.4"
  sha256 arm:   "1c4305fc19a1d3cf179fee1db94e8bf63b925d8eceef2e46ecd9abffe96eaeee",
         intel: "1528a5f8c8c01871ce77041b3b7aee89d2b2b86db0ac921256c35945116b6607"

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
