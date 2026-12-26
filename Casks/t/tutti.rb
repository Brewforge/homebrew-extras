cask "tutti" do
  version "2.4.0"
  sha256 "fe9f6857c6497281fb4bd8e7f3a27050c803bc6fdd71c8f2eb9b4031a0ba98ad"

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
