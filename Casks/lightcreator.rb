cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.3"
  sha256 arm:   "cf5cb0409efc2d6298cf7e83b0673057970133ce0a9c3dbaa65e5afc1884dcb2",
         intel: "001fb1214eefc497595c0b66ae8a4b3448e56a1f02a4bb2f90d4c7466e1d416e"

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
