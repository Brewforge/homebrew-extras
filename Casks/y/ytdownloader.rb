cask "ytdownloader" do
  arch arm: "arm64", intel: "x64"

  version "4.3.0"
  sha256 arm:   "7fe6ff624a87785a32d54325a985d362d48dff85642812bb14f4af2ed287e31b",
         intel: "b28bf603631e7bc75ddfdfc3ed433756790ec545b4e6e659005db477c8b2f440"

  url "https://github.com/aandrew-me/ytDownloader/releases/download/v#{version}/YTDownloader_Mac_#{arch}.dmg"
  name "YTDownloader"
  desc "Desktop App for downloading Videos and Audios from hundreds of sites"
  homepage "https://ytdn.netlify.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "YTDownloader.app"

  zap trash: [
    "~/.ytDownloader",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.github.aandrewme.ytdn.sfl*",
    "~/Library/Application Support/ytdownloader",
    "~/Library/Preferences/io.github.aandrewme.ytdn.plist",
  ]
end
