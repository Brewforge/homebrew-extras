cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "47b590e1dc818a8b59ff81d0c2ec7b3fbce5c124b9090b2669402495f9a480f0",
         intel: "1b1479009bab249c351f849c347ae27dff0daa5bc9d2feb5407aa964a10549af"

  # 2.0.0 是 Go/NSGo/AppKit 重写，资产名也从 `EcoPaste_<ver>_<arch>.dmg` 改成
  # `ecopaste-<ver>-macos-<arch>.dmg`（arch 从 aarch64 改成 arm64），仓库同时
  # 从 EcoPasteHub 改名为 ayangweb。
  url "https://github.com/ayangweb/EcoPaste/releases/download/v#{version}/ecopaste-#{version}-macos-#{arch}.dmg"
  name "EcoPaste"
  desc "Open source clipboard management tools"
  homepage "https://github.com/ayangweb/EcoPaste"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "EcoPaste.app"

  uninstall quit: "com.ayangweb.eco-paste"

  zap trash: [
    "~/Library/Application Support/com.ayangweb.eco-paste",
    # 1.x（Tauri 版）用的是驼峰 bundle id，升级上来的人可能还有残留。
    "~/Library/Application Support/com.ayangweb.EcoPaste",
    "~/Library/Caches/com.ayangweb.eco-paste",
    "~/Library/Caches/com.ayangweb.EcoPaste",
    "~/Library/Logs/com.ayangweb.eco-paste",
    "~/Library/Logs/com.ayangweb.EcoPaste",
    "~/Library/Preferences/com.ayangweb.eco-paste.plist",
    "~/Library/Preferences/com.ayangweb.EcoPaste.plist",
    "~/Library/WebKit/com.ayangweb.EcoPaste",
  ]

  # 2.0.0 是 ad-hoc 签名、未公证（flags=0x2(adhoc)，无 TeamIdentifier，无 stapled
  # ticket），而 `brew install` 会给装好的 app 打上 com.apple.quarantine，所以首次
  # 启动会被 Gatekeeper 拦。上游签名后这段可删。
  caveats do
    <<~EOS
      EcoPaste 2.0.0 只有 ad-hoc 签名、未公证，macOS 会在首次启动时拦截。
      可以在 Finder 里右键 App 选「打开」，或用「系统设置 → 隐私与安全性 → 仍要打开」放行。
    EOS
  end
end
