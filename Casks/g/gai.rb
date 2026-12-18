cask "gai" do
  version "1.3.0"
  sha256 "260947548af0e63d7feb587be8363a2a585c550430aa826d5413dc50c4ee936b"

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
