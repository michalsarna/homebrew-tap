cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.0"
  sha256 arm:   "fb2a52de5907a79846b3ad9c3da00f92ebf81cc175d58136b0cd99f58162722f",
         intel: "5a2576bd8725b1b8dec1925eb8ccd1e6298dace5a64b9ee60108cb6a21e1dd24"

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
