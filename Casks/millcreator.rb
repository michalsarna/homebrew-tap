cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.2"
  sha256 arm:   "5c7d8a192004fb14f90c3fd9e3bebde070ee2b7aed8e67412ccdfa558916c894",
         intel: "98c5f5f0be7cf15304ceb37e253ee585b9e41ac264460b5f7c5585e551931ba3"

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
