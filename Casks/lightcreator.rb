cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.8"
  sha256 arm:   "d332a52e441c562b43fd56e7c990d18a22038799a93f497816bd9020d68a9be6",
         intel: "7d45f26be082df8b61b756b78cf6f235f108cdcadfb3a411f3a0544042ea7f26"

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
