cask "cudatext" do
  arch arm: "aarch64", intel: "amd64"

  version "1.242.3.1"
  sha256 arm:   "f1d7894c8484a5882145de340656faa8a8338afed8d2572c213dacd601f27f42",
         intel: "e08e87078c233004cd0bceee4079db75155511cc38d6d197d9ed59bb7373496e"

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
