cask "cudatext" do
  arch arm: "aarch64", intel: "amd64"

  version "1.242.1.5"
  sha256 arm:   "48ab5588f243eb97b6f56c8748904bf5f65a53c908797ad07f4e0d06c0435c66",
         intel: "52e384f7c435600844c860a3be1815b9220c3efe44bd29d4bc3944a81c83a38b"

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
