cask "notegen" do
  arch arm: "aarch64", intel: "x64"

  version "0.41.0"
  sha256 arm:   "89371da2387c69332c336413b80980662174708e4f7526856b257f3592591be6",
         intel: "50c051086164e5c0be89f53d942b276202ac75658775c881bf187a06027d0908"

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
