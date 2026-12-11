cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.1"
  sha256 arm:   "0793d2457fe8648a3de5ff9aad375e4dbfb7b64e715131b55ae0e0efae55b263",
         intel: "cbf0b58df34d8c8c9f2bb4b55bf93369c2a73b519a84300655bdcc7ac6572f88"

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
