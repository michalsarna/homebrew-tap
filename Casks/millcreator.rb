cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.4"
  sha256 arm:   "0588f23782f97792b634c3ee123b1aa0699e1f388b6939a1c3374e933b94f552",
         intel: "57c3a6e74dc1e346bf50ec3235b66b40b99df2f0e946bd3529b2c0fce11b482b"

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
