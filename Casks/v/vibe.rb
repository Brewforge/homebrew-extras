cask "vibe" do
  arch arm: "aarch64", intel: "x64"

  version "3.4.0"
  sha256 arm:   "30b999997c4a0fc430f474d9119d3f8dd10e79f4e04f7b7265d514a84c092f30",
         intel: "f2765e24fea9166ee552196bff58d5b357242e76d4451682db772de99e325791"

  url "https://github.com/thewh1teagle/vibe/releases/download/v#{version}/vibe_#{version}_#{arch}.dmg"
  name "vibe"
  desc "Transcribe on your own"
  homepage "https://github.com/thewh1teagle/vibe/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "vibe.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/vibe.app"]
  end

  zap trash: [
    "~/Library/Application Support/github.com.thewh1teagle.vibe",
    "~/Library/Caches/thewh1teagle.vibe.plist",
    "~/Library/Preferences/github.com.thewh1teagle.vibe.plist",
    "~/Library/WebKit/github.com.thewh1teagle.vibe",
    "~/Library/WebKit/thewh1teagle.vibe.plist",
  ]
end
