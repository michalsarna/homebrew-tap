cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.9"
  sha256 arm:   "f95012819adbabf63119425b3072ed8bed3b011767af89d3935f77b0bd487930",
         intel: "57edfe3661b17922cc40f89ce69a0ac84fcf737aa703656663b33a8ba3d06b54"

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
