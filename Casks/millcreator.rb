cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.8"
  sha256 arm:   "048e114fa190a21eb84e8e04cc628b1ad525d6a8e5183ad79406bf19e27afa8b",
         intel: "f4901664428df1d5c62898170661627f1abdd88cf629708058dfbaafede09b6e"

  url "https://github.com/michalsarna/MillCreator/releases/download/v#{version}/millcreator-v#{version}-macos-#{arch}.dmg"
  name "MillCreator"
  desc "CNC milling software with toolpaths, 3D view and G-code"
  homepage "https://github.com/michalsarna/MillCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "MillCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/millcreator"

  caveats <<~EOS
    MillCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/MillCreator.app"
  EOS
end
