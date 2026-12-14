cask "hermes-one" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "18eebbfcc9f08186906728c22a2589737e5312cc2d054b8b9607d1dc63ce3e06",
         intel: "41866c4444897a47bf3a3ae513673b352c03b75b1e19d78b4ce4f328f2657e24"

  url "https://github.com/fathah/hermes-desktop/releases/download/v#{version}/hermes-desktop-#{version}-#{arch}.dmg"
  name "Hermes Agent"
  desc "Desktop Companion for Hermes Agent"
  homepage "https://hermesone.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Hermes One.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/Hermes One.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.nousresearch.hermes.sfl*",
    "~/Library/Preferences/com.nousresearch.hermes.plist",
  ]
end
