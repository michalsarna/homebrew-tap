cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.1"
  sha256 arm:   "d364f3206fca007e440556ffd098a18d9b267103ed2010cec848da746a06a087",
         intel: "4ef21ec11eec9aeb8ecab9aea97b4754d3af619e20b6cf28bdb70bf6dcc1eafd"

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
