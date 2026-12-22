cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.1"
  sha256 arm:   "bde4e15b141c25f6e1e5e51c349b3d9686fbbe8fd2701e62e57ba6440fa09b3d",
         intel: "5c4f36e58d81a4f02d6ad5bfd8c505911af0e84b4affaafabb3e42b89161338a"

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
