cask "tutti" do
  version "2.5.1"
  sha256 "a5398d8b3a21eebbbfa90d1e69fea7859727aefb42f19506b84a4bb3e2dd8bd9"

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
