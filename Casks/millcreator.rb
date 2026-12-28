cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.5"
  sha256 arm:   "1b675052fac3fd525a9ca8d355b2fe977a937f2a3497a6c4f9548fc5256d0aa5",
         intel: "f9be39ae15126cd522ac944531a00958f0e09209662c5e9e18fe482be1f797b1"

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
