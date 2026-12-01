cask "shinkai" do
  version "1.1.33.272"
  sha256 "fa134d8d529be0b29929454e6bf02385258d444f2b2fd5e911d494d1ae3f6cec"

  url "https://github.com/dcSpark/shinkai-local-ai-agents/releases/download/#{version.major_minor_patch}/Shinkai-Desktop-#{version}_aarch64-apple-darwin.dmg"
  name "Shinkai Desktop"
  desc "Desktop app for local AI agents"
  homepage "https://www.shinkai.com/"

  livecheck do
    url :url
    regex(/Shinkai[._-]Desktop[._-]v?(\d+(?:\.\d+)+)_aarch64-apple-darwin\.dmg/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"].map do |asset|
          asset["browser_download_url"][regex, 1]
        end
      end.flatten.compact
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Shinkai Desktop.app"

  zap trash: [
    "~/Library/Application Support/com.shinkai.desktop",
    "~/Library/Caches/com.shinkai.desktop",
    "~/Library/HTTPStorages/com.shinkai.desktop",
    "~/Library/Preferences/com.shinkai.desktop.plist",
    "~/Library/Saved Application State/com.shinkai.desktop.savedState",
    "~/Library/WebKit/com.shinkai.desktop",
  ]
end
