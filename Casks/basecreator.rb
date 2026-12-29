cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "4.0.5"
  sha256 arm:   "cba511e054d9a0f1008d7453850f03134c18fb7a1e0b6559e692709a1fc07e49",
         intel: "fd921523491524a7ccc7660b9135ca53087c4bf276c967ffbf0ec5464642dd7b"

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
