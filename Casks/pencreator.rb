cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.5"
  sha256 arm:   "cb027aad843447c7068ff2f09aee10bddb6d1f2528f2ab513ba9408304c96a7e",
         intel: "fb15e43f108e1471ec063c0f09a7d7de1d4623851c069c34d4e848dd58a14ffe"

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
