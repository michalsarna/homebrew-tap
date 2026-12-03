cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.4"
  sha256 arm:   "39372680cc4e9adacf33c511a64411791f2a55a55381469dab0de67bc13968e4",
         intel: "cd07a25dbd0f8c5c2bc4b4b9d0211072c9913009a43cf6a509a0115f5f145100"

  url "https://github.com/michalsarna/baseCreator/releases/download/v#{version}/basecreator-v#{version}-macos-#{arch}.dmg"
  name "BaseCreator"
  desc "Drawing program that writes the project files of the Creator apps"
  homepage "https://github.com/michalsarna/baseCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "BaseCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/basecreator"

  caveats <<~EOS
    BaseCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/BaseCreator.app"
  EOS
end
