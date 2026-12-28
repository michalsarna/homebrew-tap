cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.6"
  sha256 arm:   "02bc5137d3e9e29cba08fc2a586e44b51213a0972776c141d12eeea9a664b029",
         intel: "d143cd231d3c18f5a611453659aca4b19ee4709a2f7336a6f73b84ebf00266ba"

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
