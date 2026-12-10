cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.7.0"
  sha256 arm:   "6ea01946f5280e885c9d81324c090481f7e4a6bff20ad58b01dca1d0bf1f0f7c",
         intel: "0eb9a194ec12f64269673da9dafda359bfed6d1b369daf61fc91fbf337dec56d"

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
