cask "gridplayer" do
  arch arm: "arm64", intel: "intel64"

  version "0.7.0"
  sha256 arm:   "6a2a323a25ac2cafb8307c0e32cde6bb895966bfcb26d149065b0969bc1f05da",
         intel: "46c80ede04e02d71008637c1b0273062e065a53762ddffe7cfd926dda2405e0a"

  url "https://github.com/vzhd1701/gridplayer/releases/download/v#{version}/GridPlayer.#{version}_#{arch}.dmg"
  name "gridplayer"
  desc "Play videos side-by-side"
  homepage "https://github.com/vzhd1701/gridplayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "GridPlayer.app"

  zap trash: [
    "~/Library/Application Support/vzhd1701",
    "~/Library/Saved Application State/com.vzhd1701.gridplayer.savedState",
  ]
end
