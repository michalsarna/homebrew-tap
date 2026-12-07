cask "basecreator" do
  arch arm: "arm64", intel: "x86_64"

  version "3.6.0"
  sha256 arm:   "b9e05a85eb91c18571208e6e31c9b5a24801f8ed02aa997ae957ff97baca03c5",
         intel: "7e8e24c5cdb71a58ec90f4f42096e2fc79ab3a72e0fbbaa19c58d3e9299f384c"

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
