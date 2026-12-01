cask "cudatext" do
  arch arm: "aarch64", intel: "amd64"

  version "1.240.0.6"
  sha256 arm:   "b958da0ae86b3d72fc19fbab1a40a6e8c5b3a47de9d209e8f867bde67401f8d2",
         intel: "3d723e9b8ef3e30c43d7328d808f5c77f19b0f69f70d46a37ab1e4c62b09ccbd"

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
