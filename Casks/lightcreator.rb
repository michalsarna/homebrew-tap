cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.9"
  sha256 arm:   "b301b96998905c91a40da26ce072eb02fa7466b771e7c98836ee806538a32129",
         intel: "dd38464982cf1e63e883607bbd768717fbe188748c1f5fefbf9617c7c5793c09"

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
