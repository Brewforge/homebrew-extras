cask "opencove" do
  version "0.7.0"
  sha256 "e2f32485aacb63b54656271ca4a7c517bb92039cb6086460b6e7d10685a570dd"

  url "https://github.com/DeadWaveWave/opencove/releases/download/v#{version}/OpenCove-#{version}-mac-arm64.dmg"
  name "OpenCove"
  desc "Infinite canvas workspace for agents, tasks, knowledge, and research"
  homepage "https://github.com/DeadWaveWave/opencove"

  livecheck do
    # Every nightly of this cask is a GitHub pre-release and the artifact is
    # replaced in place, so pin a stable release and follow the stable tag.
    url "https://github.com/DeadWaveWave/opencove"
    strategy :github_latest
  end

  depends_on arch: :arm64
  # The app declares Monterey as its minimum; `brew style` removes a minimum
  # that is older than Homebrew's own, and the audit rejects a missing one.
  depends_on macos: :ventura

  app "OpenCove.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/OpenCove.app"]
  end

  zap trash: [
    "~/Library/Application Support/opencove",
    "~/Library/Caches/opencove",
    "~/Library/Logs/opencove",
    "~/Library/Preferences/dev.deadwave.opencove.plist",
  ]
end
