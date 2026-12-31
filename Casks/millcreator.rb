cask "millcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.1"
  sha256 arm:   "f13edfff3ab120238337dfa3de8aba27602fb7d2dcf056c40a8179bbb3d2d2d2",
         intel: "fbca21acb6b4f9e34800c714d243938e02026ab9caf8f3e0b0f63866de20957e"

  url "https://github.com/michalsarna/MillCreator/releases/download/v#{version}/millcreator-v#{version}-macos-#{arch}.dmg"
  name "MillCreator"
  desc "CNC milling software with toolpaths, 3D view and G-code"
  homepage "https://github.com/michalsarna/MillCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "MillCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/millcreator"

  caveats <<~EOS
    MillCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/MillCreator.app"
  EOS
end
