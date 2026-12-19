cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.6"
  sha256 arm:   "a16d86e27ee7b8c200a065b7d3efb02caaa16bfe700a61673b3957059654f4b0",
         intel: "f2a2b5f07f90fbd7dc428e5b7fe8a9259372793fc321e942538f6fa4f907c3c8"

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
