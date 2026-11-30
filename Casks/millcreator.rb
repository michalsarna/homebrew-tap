cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.4"
  sha256 arm:   "c18ff4f936b99e75d4a5798e0b782a0982355622fff177bb2bcc5aaf130d46c6",
         intel: "c8a3f829c10a8c8ec92173e69f1fc739774e299c68102353ce3f1e1453c5ef8c"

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
