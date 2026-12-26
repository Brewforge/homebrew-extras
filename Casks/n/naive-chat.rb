cask "naive-chat" do
  arch arm: "arm64", intel: "x64"

  version "0.21.8"
  sha256 arm:   "ffed9c8acf53dd6815e393605f8614b5729cf1406ae96be544a8691d937d8684",
         intel: "5ae6ab476f97b6107cb86307ea2a2b58b5db9e34c6dcb1c959c42cbbf9052cf5"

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
