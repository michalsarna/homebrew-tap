cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.2"
  sha256 arm:   "f859c82350138acf2337d010539307a1d97f2d9ec94fa03e175426ebe1e28346",
         intel: "9d99c0c1ce60a88f6688354baebf8fe4f11d67c3f6b99e2afb65b5b138d5e0eb"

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
