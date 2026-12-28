cask "next-ai-drawio" do
  arch arm: "-arm64"

  version "0.5.3"
  sha256 arm:   "821301c12c99b51ef064cffa88c04e98f989416df70be5981e38b40e1defc28e",
         intel: "23dbaba851523f63f3b3f130615f5d7490f4e9e50682ccf7952e9df7f21b01ed"

  url "https://github.com/DayuanJiang/next-ai-draw-io/releases/download/v#{version}/Next-AI-Draw.io-#{version}#{arch}.dmg"
  name "Next AI Draw.io"
  desc "AI-Powered Diagram Creation Tool - Chat, Draw, Visualize"
  homepage "https://next-ai-drawio.jiang.jp/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Next AI Draw.io.app"

  zap trash: [
    "~/Library/Application Support/next-ai-draw-io",
    "~/Library/Preferences/com.nextaidrawio.app.plist",
  ]
end
