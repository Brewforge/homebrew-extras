cask "cudatext" do
  arch arm: "aarch64", intel: "amd64"

  version "1.242.0.0"
  sha256 arm:   "b92298635a80eeb7602aa33bd19b82c1984e39f63536d2e6562af267616c0709",
         intel: "45f0ab6ab6a741bd107a6ad1e29cc29b481ca9651060e502ea853e104bc3284b"

  url "https://downloads.sourceforge.net/cudatext/release/#{version}/cudatext-macos-cocoa-#{arch}-#{version}.zip?viasf=1"
  name "CudaText"
  desc "Text editor"
  homepage "https://cudatext.github.io/index.html"

  livecheck do
    # SourceForge's `best_release.json` reports a mac build from 2025 for this
    # platform while the release feed carries current ones, and the mac artifacts
    # stop at the version that actually exists in that release directory.
    url "https://sourceforge.net/projects/cudatext/rss?path=/release"
    regex(/cudatext[._-]macos[._-]cocoa[._-]#{arch}[._-]v?(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on :macos

  app "CudaText.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/CudaText.app"]
  end

  zap trash: [
    "~/Library/Application Support/CudaText",
    "~/Library/Saved Application State/com.uvviewsoft.cudatext.savedState",
  ]
end
