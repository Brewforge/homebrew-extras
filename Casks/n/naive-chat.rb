cask "naive-chat" do
  arch arm: "arm64", intel: "x64"

  version "0.21.7"
  sha256 arm:   "9819fbed7ccc249adeb3bed9c3c0a1c6e571c8c98e99b3b379d6a9432ba29170",
         intel: "c694a4dc8964424064734ab018042a55ba64752d83f8f2a7ed1947b19f26a6bd"

  url "https://naivechat.com/mac/#{arch}/naive-chat-#{version}-#{arch}.dmg"
  name "NaiveChat"
  desc "Hotkey-first AI chat app"
  homepage "https://naivechat.com/"

  livecheck do
    url "https://naivechat.com/"
    regex(/naive-chat[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg/i)
    strategy :page_match
  end

  depends_on macos: :ventura

  app "NaiveChat.app"

  uninstall quit: "com.jins.naivechat"

  zap trash: [
    "~/Library/Application Support/NaiveChat",
    "~/Library/Caches/com.jins.naivechat",
    "~/Library/Preferences/com.jins.naivechat.plist",
    "~/Library/Saved Application State/com.jins.naivechat.savedState",
    "~/Library/WebKit/com.jins.naivechat",
  ]
end
