cask "tutti" do
  version "2.3.2"
  sha256 "8421e9e773bf47bc0c1cfe4dcf0b3bac023b3b57bdb6dadb66d64d3a9412cecc"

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
