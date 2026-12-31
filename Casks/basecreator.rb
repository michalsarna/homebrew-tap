cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "4.1.0"
  sha256 arm:   "0d67a04f7f0caeaf31c87a31ce24810605c10d1364fe633ea057fe6b232bb79c",
         intel: "8f9547d274a9fdf1aabb9735f826744f03f9f48e1948c437f15cb77068ef17ec"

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
