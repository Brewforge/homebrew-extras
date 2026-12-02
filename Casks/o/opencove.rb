cask "opencove" do
  version "0.5.3"
  sha256 "a9eeeb9f8ab4556bd13d79cf310fe15ccc0b325abbf5d9b835bd2e6f3a9aed92"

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
  depends_on macos: :monterey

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
