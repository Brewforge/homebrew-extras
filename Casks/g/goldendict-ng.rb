cask "goldendict-ng" do
  version "26.11.3,6.12.0"
  sha256 "aea90be80105c9df1212b8223935c4a7b7c0e05d3e39ee5fad60489b5d1c3dcc"

  # 上游从 26.11.3 起只发 arm64（26.11.2 还有 x86_64），cask 也早已
  # depends_on arch: :arm64，所以不再用 arch stanza：插值 #{arch} 在 Intel 的
  # bump runner 上会变成 x86_64，lookcheck 的正则永远匹配不到（Unable to get
  # versions）。
  url "https://github.com/xiaoyifang/goldendict-ng/releases/download/v#{version.csv.first}/GoldenDict-ng-#{version.csv.first}-Qt#{version.csv.second}-macOS-arm64.dmg"
  name "GoldenDict"
  desc "Next Generation GoldenDict"
  homepage "https://xiaoyifang.github.io/goldendict-ng/"

  livecheck do
    url :url
    regex(%r{/GoldenDict-ng-(\d{2}(\.\d{1,2}){2})-Qt(6(\.\d+)+)-macOS-arm64\.dmg$}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[3]}"
      end
    end
  end

  conflicts_with cask: "goldendict"
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "GoldenDict-ng.app", target: "GoldenDict.app"
  # shim script (https://github.com/Homebrew/homebrew-cask/issues/18809)
  shimscript = "#{staged_path}/goldendict.wrapper.sh"
  binary shimscript, target: "goldendict"

  preflight_steps do
    write_file "goldendict.wrapper.sh", <<~EOS
      #!/bin/sh
      exec '{{appdir}}/GoldenDict.app/Contents/MacOS/goldendict' "$@"
    EOS
  end

  zap trash: [
    "/private/var/folders/py/n14256yd5r5ddms88x9bvsv40000gn/C/org.xiaoyifang",
    "~/Library/Preferences/org.xiaoyifang.plist",
    "~/Library/Saved Application State/org.xiaoyifang.savedState",
  ]
end
