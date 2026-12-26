cask "gai" do
  version "1.3.1"
  sha256 "9ae07cfefc26212e69f38fc4f52cb655891bad2face8f3d243295ecdda700a7a"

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
