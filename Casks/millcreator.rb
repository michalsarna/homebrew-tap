cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.5"
  sha256 arm:   "c7420781a7f142fcd8e7b0ec19b47fbee798022b8efcf6affc4053944abdd210",
         intel: "a2451f183ee83ee4a8dcd1305bb7017ce995db570e9aa802f50a6594e44343dc"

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
