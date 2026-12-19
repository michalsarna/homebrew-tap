cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.8.1"
  sha256 arm:   "dcb8595267b499c9843cd7233cc69219eea4a33d49bf595b7dae52b4f70aa09f",
         intel: "46d33b0d881350bfaee1f7d158158aa8c509a1a8cb6e92e7f710785d602ffc9b"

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
