cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.9"
  sha256 arm:   "f1eca22ce0fa63f9aad1028ed3b5c4930f3cf45ddd0793162dd90174e2ef7c50",
         intel: "3ffcb160bc8ccc1340e9585a0559a43cdaa82ee506d01067c6241041a15eb77d"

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
