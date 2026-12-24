cask "notegen" do
  arch arm: "aarch64", intel: "x64"

  version "0.42.0"
  sha256 arm:   "074e943087765b531ace40fdf676046f9859b93d2939630b478d48327f5bc391",
         intel: "bd96a28f55061dba5f037773d908fec6271aacf116a7b17ba10193270ba18b45"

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
