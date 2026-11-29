cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.3"
  sha256 arm:   "c3ca0d0b0be18e8dd481badf3c4e09197cd221a87a2cbe13698ab99eefd8d9bf",
         intel: "d747b36c562265203c08d7f6d46c595f425d5b7980629156d146ee134ccfef8a"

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
