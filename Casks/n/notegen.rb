cask "notegen" do
  arch arm: "aarch64", intel: "x64"

  version "0.43.0"
  sha256 arm:   "69bf1b0972a66154e5bd018e85f323a81b76665982463e06d711a28bc8b37569",
         intel: "b2439889c2e083d3e3f34fe611e6c1153118c78e0471aea025d97fa6c7045d58"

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
