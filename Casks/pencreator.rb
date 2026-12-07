cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.6"
  sha256 arm:   "b794ffc111d4f9a29bbeae51eb532cf613d0d95b364f029f60efdbe4035f3e27",
         intel: "fd271690f27325325f2d1995963d49aeecc186e14c52e48da228f0b7e36cff51"

  url "https://github.com/michalsarna/PenCreator/releases/download/v#{version}/pencreator-v#{version}-macos-#{arch}.dmg"
  name "PenCreator"
  desc "Pen plotter software with pens as layers, plot preview and G-code"
  homepage "https://github.com/michalsarna/PenCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "PenCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/pencreator"

  caveats <<~EOS
    PenCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/PenCreator.app"
  EOS
end
