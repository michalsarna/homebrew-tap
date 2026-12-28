cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.5"
  sha256 arm:   "94a467615eb8b5a89ae3caaf373ea49456390e0c0e350422e0fafc0cec5749f2",
         intel: "22a58ab84d923d972250dd9c6334a2ff07d3cee2634dc5730a3a5d46ee9c78cd"

  url "https://github.com/michalsarna/LightCreator/releases/download/v#{version}/lightcreator-v#{version}-macos-#{arch}.dmg"
  name "LightCreator"
  desc "Laser engraver and cutter design and control software"
  homepage "https://github.com/michalsarna/LightCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "LightCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/lightcreator"

  caveats <<~EOS
    LightCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/LightCreator.app"
  EOS
end
