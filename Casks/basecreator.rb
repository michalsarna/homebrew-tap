cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.7.4"
  sha256 arm:   "8dffc46db82a2b66171982b65cbf5f5943d2045dc49282245fec13a62db54b49",
         intel: "99cf5d2b2c2a675c2331d6595e4a3c0e5d54ca93b84d856a1645d27197b9611f"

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
