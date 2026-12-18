cask "tutti" do
  version "2.3.1"
  sha256 "cb6fc47a8fdb3b0c609c574d303a052c85d00cc71cac5265670a65b0696c7839"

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
end
