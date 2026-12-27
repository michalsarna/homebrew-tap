cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "4.0.1"
  sha256 arm:   "9120a4dd1c98fcc17ebd40fd0105071e5f00b0d6bc674acc26f9b9aba3a9634d",
         intel: "40e928307b66a9d599f70b03e2e5fb8ce71d8e637277fcde5f9459c7d935740b"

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
