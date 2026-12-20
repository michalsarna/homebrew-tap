cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.8"
  sha256 arm:   "e104ca81643a02894035d927137e2db4168c4e232f6a6505d00765e5d0c6e4dc",
         intel: "a7952d1fb498d86d3f3155e611dcce15538feb6d9051b04fc3f25c4725c4c81c"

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
