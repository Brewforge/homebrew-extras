cask "gai" do
  version "1.3.0"
  sha256 "a19b2dec4c8526d44114e45b2369c9cd07a060af48a3c4f93fc3e304782237dd"

  url "https://webpath.iche2.com/release/Gai-#{version}-universal.dmg"
  name "Gai"
  desc "Generative-AI Tools For Beginner"
  homepage "https://webpath.iche2.com/gaidoc/en/"

  livecheck do
    url "https://webpath.iche2.com/release/"
    regex(/Gai-(\d+(?:\.\d+)*)-universal\.dmg/i)
    strategy :page_match
  end

  depends_on :macos

  app "Gai.app"

  zap trash: "~/Library/Caches/com.iche2.gai.macos"
end
