cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.9"
  sha256 arm:   "7e33d51f5c922b869c77a1aa47c947c10a3d5dfdc3684b2b5f9baae0a7be1619",
         intel: "09f1a6bb4d32a45b126aa182de4c02b35b724eff38cd6c55a4d8b436575ec527"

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
