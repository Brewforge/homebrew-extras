cask "tutti" do
  version "2.5.0"
  sha256 "2f2c6db8370459c7fcc45f4f7d610b3126dccd340e684f9c8c90bf2f921cd6f3"

  url "https://github.com/BarryBarrywu/tutti/releases/download/v#{version}/Tutti-#{version}.zip"
  name "Tutti"
  desc "Menu bar audio control center for multiple output devices"
  homepage "https://tutti.barrybarrywu.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tutti.app"

  uninstall quit: "com.recents.tutti"
end
