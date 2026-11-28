cask "next-ai-drawio" do
  arch arm: "-arm64"

  version "0.5.2"
  sha256 arm:   "a17b14a9f789f7b08875a5e4007a74a814559acaf7f3c66d28df2896f4e5a3a6",
         intel: "cedf7244a10a3e24946f0baef01992581086c740b5e0c4abb0a5704e9bf92993"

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
