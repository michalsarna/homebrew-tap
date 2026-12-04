cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.2"
  sha256 arm:   "84ea78628117434ab29c647867d6767cff19b1d2722abb076a7db59263807464",
         intel: "343ac42359ccab7c1ad381c9cbbd74aad628a900e19bcc1e123e58ae569ed9bb"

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
