cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.7"
  sha256 arm:   "6661b349693ef454aea0e1f58606cdb3668106cdf369fb24a2e1422e7bf0c98b",
         intel: "f85c0a4c8796e0af23a3f0ac5ecfbaac7fd825e0663a596353a12073d951f5f9"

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
