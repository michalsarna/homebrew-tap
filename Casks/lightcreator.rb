cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.0"
  sha256 arm:   "449653ab441f432fe67d4dfa8ea9a6e92ea6f56b7a685b81a33a3b90448b26a8",
         intel: "eb93e326f35b508e2c00ab821e9e8f2ead93c7d1958945a6da94fedd8d75fc3a"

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
