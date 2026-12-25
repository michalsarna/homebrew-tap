cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.2"
  sha256 arm:   "571660904f9755efa64f131a91f9b5058810c9cbc7f8f7cdd80cd3f1ee8ef0fa",
         intel: "631627735853da62d089ed7cb19a1ee951fbddce3948bd6a07797c3259c52ce9"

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
