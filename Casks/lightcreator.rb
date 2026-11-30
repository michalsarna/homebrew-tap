cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.4"
  sha256 arm:   "9187a3e31a7c76c47c0db9922cd63e5e99d19592fa0bf71423cc4f65095bbb60",
         intel: "1cff9428242cadb3915e8f1a0da97ca48de13e57ba239d028d701352cf0e9bbf"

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
