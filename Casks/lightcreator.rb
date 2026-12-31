cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.6.0"
  sha256 arm:   "4913393e19111a7b32c6ab7e84ee9d2e5ca1f792c0059d940ae66eced375365a",
         intel: "0263715f1737e98862b19133bedcb7f648e84108c012ebf065ffc980aef744c2"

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
