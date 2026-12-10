cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.0"
  sha256 arm:   "c04d13a909f57c618d44b60ea0f315ed2f1422cfda2380dd75c93b52ed9dfa42",
         intel: "4ee7b7ee0981e879ccbf6a4e6682ef2511c432880017f844420fbc20906ca42f"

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
