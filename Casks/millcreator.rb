cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.1"
  sha256 arm:   "117e96efa0a8e24e1cc4085a985f789f88827c7b5bf3cbbb6a7980ff3fb5f38a",
         intel: "3ecda53113b01de2900eb256fa97180f3835adfca0b0d1be0f66c54d45225760"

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
