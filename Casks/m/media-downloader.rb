cask "media-downloader" do
  arch arm: "arm64", intel: "x86_64"

  version "5.6.9"
  sha256 arm:   "d646867c65f5ea4bcc07eb1e34f198f240146adaec15a67ed0ce6c7cc261ccdd",
         intel: "277394bd30dbe645941578b953769ad0b09720a5b0cbdb64bf158fb4737bccc7"

  url "https://github.com/mhogomchungu/media-downloader/releases/download/#{version}/MediaDownloaderQt6-#{arch}-#{version}.dmg"
  name "Media Downloader"
  desc "Qt-based GUI to CLI-based tools that deal with downloading online media"
  homepage "https://github.com/mhogomchungu/media-downloader"

  livecheck do
    url :url
    strategy :github_latest
  end

  # 5.6.9 的 dmg 里 Mach-O 的 `LC_BUILD_VERSION` minos 是 14.0（Info.plist
  # 没有 LSMinimumSystemVersion，audit 是从二进制里读的），所以下限是 sequoia。
  depends_on macos: :sequoia

  app "MediaDownloader.app"

  zap trash: [
    "~/Library/Application Support/media-downloader",
    "~/Library/Preferences/org.MediaDownloader.gui.plist",
  ]
end
