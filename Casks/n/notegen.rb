cask "notegen" do
  arch arm: "aarch64", intel: "x64"

  version "0.40.1"
  sha256 arm:   "2c33c4706b7c9a6bede998fc254748bb4ae57e2e430643f827538bb98b69df8e",
         intel: "afb827844e92258739e95fc7014756189048d76f064ac70011910dbd6911c51e"

  url "https://github.com/codexu/note-gen/releases/download/note-gen-v#{version}/NoteGen_#{version}_#{arch}.dmg"
  name "NoteGen"
  desc "Application Bridging the Gap Between Recording and Writing with LLM"
  homepage "https://notegen.top/en/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "NoteGen.app"

  zap trash: [
    "~/Library/Application Support/com.codexu.NoteGen",
    "~/Library/Caches/com.codexu.NoteGen",
    "~/Library/WebKit/com.codexu.NoteGen",
  ]
end
