cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.9.2"
  sha256 arm:   "f2b327c2b7fed81c1aebe19e1acbce9282ef10cc36343807fcc2643963783be5",
         intel: "c620748847b77ade188a17e37d1f9cb3bc3e1ae80ce835d7d97d8485be0b2434"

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
