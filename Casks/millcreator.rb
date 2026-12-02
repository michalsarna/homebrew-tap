cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.7"
  sha256 arm:   "84adc1b1c92ccc0cf9135476b5c1b779d925d24bc8dc5e2ab1aec6be7706719d",
         intel: "d90daf4582320dbe617ac95539628d47a4b15cd872cee6757ac5fcd26f3f57fd"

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
