cask "ecopaste" do
  arch arm: "arm64", intel: "x64"

  version "2.4.1"
  sha256 arm:   "7daffeef3a891ffcffe8833d298409f2e683789b4bb32601120e6c4de0b89ec4",
         intel: "751a42aa8a42093cfde8d85ed1a37ce0cdf7726e856831c944e45d1dde19b8af"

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
