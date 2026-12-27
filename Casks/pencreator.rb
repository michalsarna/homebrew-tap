cask "pencreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.3"
  sha256 arm:   "004a69238a552787e129350c6836443ac9b0eb05895ebaa7cdbf6575ab766a3f",
         intel: "d70afaf527eeb91808172d0675750ac7fc267f85a6e8f98078d704f0acd9163b"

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
