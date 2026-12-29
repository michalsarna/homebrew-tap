cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.8"
  sha256 arm:   "3513060e90933751f70ad7a5421dd66c42fdd295d2f99b437692cb2ab49d272d",
         intel: "29d80cec0e4c34f7d6f63be20ae71b516a03b8b33742c4fb6c870927f51bbc47"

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
